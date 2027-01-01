// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/awt/BasicStroke.dart';
import 'package:allbinary/java/awt/Color.dart';
import 'package:allbinary/java/awt/Font.dart';
import 'package:allbinary/java/awt/Graphics2D.dart';
import 'package:allbinary/java/awt/RenderingHints.dart';
import 'package:allbinary/java/awt/Shape.dart';
import 'package:allbinary/java/awt/font/FontRenderContext.dart';
import 'package:allbinary/java/awt/font/LineBreakMeasurer.dart';
import 'package:allbinary/java/awt/font/TextAttribute.dart';
import 'package:allbinary/java/awt/font/TextLayout.dart';
import 'package:allbinary/java/awt/geom/AffineTransform.dart';
import 'package:allbinary/java/awt/image/BufferedImage.dart';
import 'package:allbinary/java/awt/image/DataBufferInt.dart';
import 'package:allbinary/java/text/AttributedString.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Locale.dart';
import 'package:allbinary/java/util/Objects.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
class GDSwtRichText extends Renderer {
    static final FontRenderContext CONTEXT = FontRenderContext(AffineTransform(), true, true);
    late WeakHashMap cache;

    // Java field initializers run after the base constructor
    void initFieldsGDSwtRichText() {
    this.cache = WeakHashMap();
    }

    GDSwtRichText() {
        this.initFieldsGDSwtRichText();
    }
    

    static dynamic parse(String source, dynamic base, ArrayList spans) {
        final ArrayList stack = ArrayList();
        final StringBuilder plain = StringBuilder();
        Span current = Span.with1_1(base);
        for (int i = 0; i < source.length; i++) {
            final int ch = source.codeUnitAt(i);
            if (base.markup && ch == 91) {
                final int end = JString.indexOf(source, 93, jint(i + 1));
                if (end > i) {
                    final String tag = source.substring(jint(i + 1), end);
                    final bool close = tag.startsWith("/") && !stack.isEmpty();
                    final Span next = (close ? Span.with1_2(stack.get(stack.size() - 1)) : Span.with1_2(current));
                    if (close || next.apply(tag)) {
                        current.end = plain.length();
                        if (current.end > current.begin) {
                            spans.add(current);
                        }
                        if (close) {
                            stack.removeIndex(stack.size() - 1);
                        } else {
                            stack.add(current);
                        }
                        current = next;
                        current.begin = plain.length();
                        i = end;
                        continue;
                    }
                }
            }
            if (ch != 13) {
                plain.appendChar(ch);
            }
        }
        current.end = plain.length();
        if (current.end > current.begin) {
            spans.add(current);
        }
        return plain.toString();
    }
    

    @override
    bool paint(dynamic style, dynamic graphics, dynamic layer, int x, int y) {
        final String content = layer.Text_Method();
        final int signature = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction);
        dynamic frame = this.cache.get(style);
        if (frame == null || frame.signature != signature || !(frame.source == content)) {
            frame = Frame(style, content, signature);
            this.cache.put(style, frame);
            layer.setTextGeometry(frame.width, frame.height);
        }
        final int alpha = JMath.minInt(255, JMath.maxInt(0, JMath.toInt32(layer.gdObject.opacity)));
        if (alpha > 0) {
            late List<int> pixels;
            if (alpha == 255) {
                pixels = frame.pixels;
            } else {
                pixels = jTagJavaArray('INT', List<int>.filled(frame.pixels.length, 0));
                for (int i = 0; i < pixels.length; i++) {
                    final int rgba = frame.pixels[i];
                    pixels[i] = jint(((((((rgba) & 0xFFFFFFFF) >> 24) * alpha) ~/ 255) << 24) | (rgba & 0xffffff));
                }
            }
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true);
        }
        return true;
    }
}

class Span {
    int begin = 0;
    int end = 0;
    int style = 0;
    int size = 0;
    int color_jfield = 0;
    int outline = 0;
    int shadow = 0;
    double spacing = 0.0;
    late String family;

    // Java field initializers run after the base constructor
    void initFieldsSpan() {
        this.begin = 0;
        this.end = 0;
        
        
        
        
        
        
        
    }
        

        factory Span(dynamic p0) {
            if (jMatchesJavaReference<GDRichText>(p0)) {
                return Span.with1_1(p0);
            }
            if (jMatchesJavaReference<Span>(p0)) {
                return Span.with1_2(p0);
            }
            return Span.with1_1(p0);
        }

        Span.with1_1(dynamic base) {
            this.initFieldsSpan();
            this.size = base.size;
            this.color_jfield = base.color;
            this.outline = (base.outlineWidth > 0 ? base.outline : -1);
            this.shadow = (base.shadow ? base.shadowColor : -1);
            this.family = base.family;
        }
        

        Span.with1_2(dynamic source) {
            this.initFieldsSpan();
            this.style = source.style;
            this.size = source.size;
            this.family = source.family;
            this.color_jfield = source.color_jfield;
            this.spacing = source.spacing;
            this.outline = source.outline;
            this.shadow = source.shadow;
        }
        

        static int color(String value) {
            switch (value.toLowerCase()) {
                case "red":
                    return 0xff0000;
                case "blue":
                    return 0x0000ff;
                case "green":
                    return 0x008000;
                case "yellow":
                    return 0xffff00;
                case "white":
                    return 0xffffff;
                case "black":
                    return 0;
                default:
                    return GDRichText.rgb(value);
            }
        }
        

        bool apply(String tag) {
            final int equal = JString.indexOf(tag, 61);
            final String token = (equal < 0 ? tag : tag.substring(0, equal));
            final String value = tag.substring(jint(equal + 1));
            try {
                switch (token) {
                    case "b":
                        this.style |= Font.BOLD;
                        break;
                    case "i":
                        this.style |= Font.ITALIC;
                        break;
                    case "color":
                        this.color_jfield = Span.color(value);
                        break;
                    case "outline":
                        this.outline = Span.color(value);
                        break;
                    case "shadow":
                        this.shadow = Span.color(value);
                        break;
                    case "font":
                        this.family = (("times".toLowerCase() == value.toLowerCase()) ? "Serif" : value);
                        break;
                    case "size":
                        this.size = JMath.minInt(512, JMath.maxInt(1, Integer.parseInt(value)));
                        break;
                    case "spacing":
                        this.spacing = jfloat(Float.parseFloat(value) / jfloat(((1 > this.size ? 1 : this.size)).toDouble()));
                        break;
                    default:
                        return false;
                }
                return true;
            } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
                if (jIsException(jcaught, 'IllegalArgumentException')) {
                    final dynamic invalid = jcaught;
                return false;
                } else {
                    rethrow;
                }
            }
        }
        

        void attribute(AttributedString text) {
            final Font font = Font(this.family, this.style, this.size);
            text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end);
            text.addAttribute(TextAttribute.SIZE, jfloat((this.size).toDouble()), this.begin, this.end);
            text.addAttribute(TextAttribute.FOREGROUND, Color(this.color_jfield), this.begin, this.end);
            if (font.isBold()) {
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end);
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end);
            }
            if (this.spacing != 0.0) {
                text.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end);
            }
        }
}

class Line {
    dynamic layout;
    int start = 0;
    int baseline = 0;

    // Java field initializers run after the base constructor
    void initFieldsLine() {
        
        
        
    }
        

        Line(dynamic layout, int start, int baseline) {
            this.initFieldsLine();
            this.layout = layout;
            this.start = start;
            this.baseline = baseline;
        }
}

class Frame {
    late String source;
    int signature = 0;
    int width = 0;
    int height = 0;
    dynamic pixels;

    // Java field initializers run after the base constructor
    void initFieldsFrame() {
        
        
        
        
        
    }
        

        Frame(dynamic style, String source, int signature) {
            this.initFieldsFrame();
            this.source = source;
            this.signature = signature;
            final ArrayList spans = ArrayList();
            final String plain = GDSwtRichText.parse(source, style, spans);
            style.drawnStyles = spans.size();
            final AttributedString text = AttributedString((plain.isEmpty ? " " : plain));
            for (Span span in jiterate<Span>(spans)) {
                span.attribute(text);
            }
            if (plain.isEmpty) {
                text.addAttribute(TextAttribute.FONT, Font(style.family, Font.PLAIN, style.size));
            }
            final ArrayList lines = ArrayList();
            final LineBreakMeasurer measure = LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT);
            int top = 2;
            int widest = 1;
            final int widthLimit = (style.wrap > 0 ? JMath.minInt(style.wrap, 4096) : 4096);
            while (measure.getPosition() < plain.length && top < 4096) {
                final int first = measure.getPosition();
                if (plain.codeUnitAt(first) == 10) {
                    measure.setPosition(jint(first + 1));
                    top = jint(top + (style.size as int));
                    continue;
                }
                final int next = JString.indexOf(plain, 10, first);
                final TextLayout layout = measure.nextLayout(jfloat((widthLimit).toDouble()), (next < 0 ? plain.length : next), false);
                top = jint(top + JMath.toInt32(JMath.ceil(layout.getAscent())));
                lines.add(Line(layout, first, top));
                widest = JMath.maxInt(widest, JMath.toInt32(JMath.ceil(layout.getAdvance())));
                top = jint(top + JMath.toInt32(JMath.ceil(jfloat(layout.getDescent() + layout.getLeading()))));
                if (next == measure.getPosition()) {
                    measure.setPosition(jint(next + 1));
                }
            }
            style.drawnLines = lines.size();
            this.width = JMath.minInt(4104, jint(((style.wrap > 0 ? widthLimit : widest)) + 8));
            this.height = JMath.minInt(4104, jint(top + 6));
            final BufferedImage image = BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB);
            final Graphics2D g = image.createGraphics();
            try {
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
                for (Line line in jiterate<Line>(lines)) {
                    final TextLayout layout = line.layout;
                    final double spare = jfloat(jfloat((jint(this.width - 8)).toDouble()) - layout.getAdvance());
                    final double x = jfloat(2.0 + ((("center" == style.align) ? spare / 2.0 : (("right" == style.align) ? spare : 0.0))));
                    final AffineTransform position = AffineTransform.getTranslateInstance(x, (line.baseline).toDouble());
                    for (Span span in jiterate<Span>(spans)) {
                        if (span.shadow < 0 && span.outline < 0) {
                            continue;
                        }
                        final int start = JMath.maxInt(0, jint(span.begin - (line.start as int)));
                        final int end = JMath.minInt(layout.getCharacterCount(), jint(span.end - (line.start as int)));
                        if (start >= end) {
                            continue;
                        }
                        final Shape glyphs = layout.getOutline(position);
                        final Shape selection = position.createTransformedShape(layout.getLogicalHighlightShape(start, end));
                        g.setClip(selection);
                        if (span.shadow >= 0) {
                            final int distance = (style.markup ? 2 : style.distance);
                            final double angle = (style.markup ? JMath.PI / 4.0 : JMath.toRadians(style.direction));
                            final AffineTransform shadow = AffineTransform.getTranslateInstance((distance).toDouble() * JMath.cos(angle), (distance).toDouble() * JMath.sin(angle));
                            g.setColor(Color(span.shadow));
                            g.fill(shadow.createTransformedShape(glyphs));
                        }
                        if (span.outline >= 0) {
                            g.setColor(Color(span.outline));
                            g.setStroke(BasicStroke(jfloat((JMath.maxInt(1, style.outlineWidth)).toDouble()) * 2.0));
                            g.draw(glyphs);
                        }
                        g.setClip(null);
                    }
                    layout.draw(g, x, jfloat((line.baseline).toDouble()));
                }
            } finally {
                g.dispose();
            }
            this.pixels = (jJavaCast<DataBufferInt>(image.getRaster().getDataBuffer())).getData();
        }
}

