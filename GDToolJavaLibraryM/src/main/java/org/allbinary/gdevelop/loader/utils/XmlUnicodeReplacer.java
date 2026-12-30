package org.allbinary.gdevelop.loader.utils;

import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.ByteBuffer;
import java.io.BufferedWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import org.allbinary.gdevelop.loader.GDPaths;

/**
 * Detects and replaces U+0015 in XML files.
 *
 * Usage:
 * java XmlUnicodeReplacer <inputXmlPath> [outputXmlPath] [charsetName]
 *
 * If outputXmlPath is omitted, replacement is done in place.
 * If charsetName is omitted, UTF-8 is used.
 */
public class XmlUnicodeReplacer {

    private static final int ASCII_MAX = 0x7F;
    private static final String REPLACEMENT = "foundUNICODEchar";
    private static final String EMPTY = "";
    private static final String INPUT_FILE_NOT_FOUND_PREFIX = "Input file not found: ";
    private static final String OUTPUT_WRITTEN_PREFIX = "Output written to: ";
    private static final String TARGET_UNICODE_RANGE = "Target Unicode range: non-ASCII characters (U+0080 and above)";
    private static final String FOUND_NON_ASCII_PREFIX = "Found non-ASCII occurrences: ";
    private static final String FIRST_PREFIX = "First ";
    private static final String FIRST_SUFFIX = " occurrence(s):";
    private static final String POSITION_PREFIX = "  ";
    private static final String REPLACED_PREFIX = "Replaced all non-ASCII characters with: ";
    private static final String NO_NON_ASCII = "No non-ASCII characters were found. File content unchanged.";
    private static final String UNICODE_FORMAT = "U+%04X";
    private static final String POSITION_LINE_PREFIX = "line ";
    private static final String POSITION_COLUMN_PREFIX = ", column ";
    private static final String POSITION_INDEX_PREFIX = ", index ";
    private static final String POSITION_UNICODE_PREFIX = ", ";
    private static final String USAGE = "Usage: java XmlUnicodeReplacer <inputXmlPath> [outputXmlPath] [charsetName]";
    private static final String EXAMPLES = "Examples:";
    private static final String EXAMPLE_1 = "  java XmlUnicodeReplacer g:/mnt/bc/mydev/GDGamesP/game.xml";
    private static final String EXAMPLE_2 = "  java XmlUnicodeReplacer g:/mnt/bc/mydev/GDGamesP/game.xml g:/mnt/bc/mydev/GDGamesP/game.cleaned.xml";
    private static final String EXAMPLE_3 = "  java XmlUnicodeReplacer g:/mnt/bc/mydev/GDGamesP/game.xml g:/mnt/bc/mydev/GDGamesP/game.cleaned.xml UTF-8";

    private XmlUnicodeReplacer() {
    }

    public static void main(String[] args) throws IOException {
        GDPaths.init();
        //args = new String[1];
        //args[0] = "G:\\mnt\\bc\\mydev\\AllBinary-Platform-Integration\\graphics\\layer\\TiledJSONJavaLibraryM\\src\\main\\java\\org\\mapeditor\\util\\TileCutter.java";
        
        if (args.length < 1 || args.length > 3) {
            XmlUnicodeReplacer.printUsageAndExit();
            return;
        }

        String path = args[0];
        final Path inputPath = Paths.get(path);
        final Path outputPath = (args.length >= 2) ? Paths.get(args[1]) : inputPath;
        final Charset charset = (args.length == 3) ? Charset.forName(args[2]) : StandardCharsets.UTF_8;

        if (!Files.exists(inputPath)) {
            final StringBuilder messageBuilder = new StringBuilder();
            messageBuilder.append(XmlUnicodeReplacer.INPUT_FILE_NOT_FOUND_PREFIX);
            messageBuilder.append(inputPath);
            System.err.println(messageBuilder.toString());
            System.exit(2);
            return;
        }

        final String content = charset.newDecoder().decode(ByteBuffer.wrap(Files.readAllBytes(inputPath))).toString();
        final String replaced = XmlUnicodeReplacer.sanitize(content);
        
        try (final BufferedWriter writer = Files.newBufferedWriter(outputPath, charset)) {
            writer.write(replaced);
        }

        final StringBuilder messageBuilder = new StringBuilder();
        messageBuilder.append(XmlUnicodeReplacer.OUTPUT_WRITTEN_PREFIX);
        messageBuilder.append(outputPath.toAbsolutePath());
        System.out.println(messageBuilder.toString());
        
    }

    /** Preserve displayed text, but leave resource identifiers and Java symbols on the normal sanitation path. */
    public static String preserveTextLiterals(final String xml) {
        final StringBuilder result=new StringBuilder();
        int previous=0;
        int cursor=0;
        while (true) {
            final int start=xml.indexOf("<parameters>",cursor);
            if (start<0) { break; }
            final int content=start+"<parameters>".length();
            final int end=xml.indexOf('<',content);
            if (end<0) { break; }
            cursor=end;
            if (!xml.startsWith("</parameters>",end)) { continue; }
            int first=content;
            while (first<end && xml.charAt(first)<128) { first++; }
            if (first==end) { continue; }
            final int typeStart=xml.lastIndexOf("<value>",start);
            final int typeEnd=xml.lastIndexOf("</value>",start);
            final String type=typeStart<0 || typeEnd<=typeStart || typeEnd-typeStart>128 ? ""
                    : xml.substring(typeStart+"<value>".length(),typeEnd);
            if (!"TextObject::String".equals(type) && !"TextContainerCapability::TextContainerBehavior::SetValue".equals(type)
                    && !"BBText::SetBBText".equals(type) && !"BitmapText::BitmapTextObject::SetText".equals(type)
                    && !"SetStringVariable".equals(type) && !"SetStringObjectVariable".equals(type) && !"ModVarGlobalTxt".equals(type)
                    && !xml.substring(content,end).contains("Choose::RandomString(")) { continue; }
            boolean literal=false;
            boolean escaped=false;
            for (int index=content;index<end;index++) {
                final int code=xml.codePointAt(index);
                final boolean encoded=xml.startsWith("&quot;",index);
                if (!escaped && (code=='"' || encoded)) { literal=!literal; }
                if (encoded) { index+="&quot;".length()-1; }
                if (literal && code>=128 && (code<0xd800 || code>=0xe000 && code<=0xfffd || code>=0x10000)) {
                    result.append(xml,previous,index).append("&#").append(code).append(';');
                    index+=Character.charCount(code)-1;
                    previous=index+1;
                }
                escaped=code=='\\' && !escaped;
            }
        }
        return XmlUnicodeReplacer.preserveInitialLabels(previous==0 ? xml : result.append(xml,previous,xml.length()).toString());
    }

    // GDevelop writes the same initial label in string and content/text, outside event parameters.
    private static String preserveInitialLabels(final String xml) {
        final StringBuilder result = new StringBuilder();
        int previous = 0;
        int cursor = 0;
        while (cursor < xml.length()) {
            final int type = xml.indexOf("<type>TextObject::Text</type>", cursor);
            if (type < 0) { break; }
            cursor = type + 1;
            final int start = xml.lastIndexOf("<objects>", type);
            final int end = xml.indexOf("</objects>", type);
            if (start < previous || end < 0 || xml.lastIndexOf("</objects>", type) > start) { continue; }
            cursor = end;
            int tag = start;
            while (tag < end) {
                final int value = xml.indexOf('>', tag) + 1;
                if (value == 0 || value >= end) { break; }
                final int next = xml.indexOf('<', value);
                if (next < 0) { break; }
                if (xml.startsWith("<string>", tag) || xml.startsWith("<text>", tag)) {
                    for (int index = value; index < next; index++) {
                        final int code = xml.codePointAt(index);
                        if (code >= 128 && (code < 0xd800 || code >= 0xe000 && code <= 0xfffd || code >= 0x10000)) {
                            result.append(xml, previous, index).append("&#").append(code).append(';');
                            index += Character.charCount(code) - 1;
                            previous = index + 1;
                        }
                    }
                }
                tag = next;
            }
        }
        return previous == 0 ? xml : result.append(xml, previous, xml.length()).toString();
    }

    public static String sanitize(final String content) {

        final List<String> positions = XmlUnicodeReplacer.findNonAsciiPositions(content, 20);
        final int totalCount = XmlUnicodeReplacer.countNonAsciiOccurrences(content);

        System.out.println(XmlUnicodeReplacer.TARGET_UNICODE_RANGE);
        final StringBuilder foundCountBuilder = new StringBuilder();
        foundCountBuilder.append(XmlUnicodeReplacer.FOUND_NON_ASCII_PREFIX);
        foundCountBuilder.append(totalCount);
        System.out.println(foundCountBuilder.toString());

        if (!positions.isEmpty()) {
            final StringBuilder firstBuilder = new StringBuilder();
            firstBuilder.append(XmlUnicodeReplacer.FIRST_PREFIX);
            firstBuilder.append(positions.size());
            firstBuilder.append(XmlUnicodeReplacer.FIRST_SUFFIX);
            System.out.println(firstBuilder.toString());
            for (String position : positions) {
                final StringBuilder positionBuilder = new StringBuilder();
                positionBuilder.append(XmlUnicodeReplacer.POSITION_PREFIX);
                positionBuilder.append(position);
                System.out.println(positionBuilder.toString());
            }
        }

        final String replaced = XmlUnicodeReplacer.replaceNonAscii(content);

        if (totalCount > 0) {
            final StringBuilder replacedBuilder = new StringBuilder();
            replacedBuilder.append(XmlUnicodeReplacer.REPLACED_PREFIX);
            replacedBuilder.append(XmlUnicodeReplacer.REPLACEMENT);
            System.out.println(replacedBuilder.toString());
            //throw new RuntimeException();
        } else {
            System.out.println(XmlUnicodeReplacer.NO_NON_ASCII);
        }
        
        return replaced;
    }

    private static int countNonAsciiOccurrences(final String content) {
        int count = 0;
        for (int i = 0; i < content.length(); i++) {
            if (content.charAt(i) > XmlUnicodeReplacer.ASCII_MAX) {
                count++;
            }
        }
        return count;
    }

    private static String replaceNonAscii(final String content) {
        final StringBuilder stringBuilder = new StringBuilder(content.length());
        for (int i = 0; i < content.length(); i++) {
            final char current = content.charAt(i);
            if (current > XmlUnicodeReplacer.ASCII_MAX) {
                stringBuilder.append(XmlUnicodeReplacer.REPLACEMENT);
            } else {
                stringBuilder.append(current);
            }
        }
        return stringBuilder.toString();
    }

    private static List<String> findNonAsciiPositions(final String content, final int limit) {
        final List<String> positions = new ArrayList<>();
        int line = 1;
        int column = 1;

        for (int i = 0; i < content.length(); i++) {
            final char current = content.charAt(i);
            if (current > XmlUnicodeReplacer.ASCII_MAX) {
                final String unicode = String.format(XmlUnicodeReplacer.UNICODE_FORMAT, (int) current);
                final StringBuilder positionBuilder = new StringBuilder();
                positionBuilder.append(XmlUnicodeReplacer.POSITION_LINE_PREFIX);
                positionBuilder.append(line);
                positionBuilder.append(XmlUnicodeReplacer.POSITION_COLUMN_PREFIX);
                positionBuilder.append(column);
                positionBuilder.append(XmlUnicodeReplacer.POSITION_INDEX_PREFIX);
                positionBuilder.append(i);
                positionBuilder.append(XmlUnicodeReplacer.POSITION_UNICODE_PREFIX);
                positionBuilder.append(unicode);
                positions.add(positionBuilder.toString());
                if (positions.size() >= limit) {
                    break;
                }
            }

            if (current == '\n') {
                line++;
                column = 1;
            } else {
                column++;
            }
        }

        return positions;
    }

    private static void printUsageAndExit() {
        System.err.println(XmlUnicodeReplacer.USAGE);
        System.err.println(XmlUnicodeReplacer.EXAMPLES);
        System.err.println(XmlUnicodeReplacer.EXAMPLE_1);
        System.err.println(XmlUnicodeReplacer.EXAMPLE_2);
        System.err.println(XmlUnicodeReplacer.EXAMPLE_3);
        System.exit(1);
    }
}
