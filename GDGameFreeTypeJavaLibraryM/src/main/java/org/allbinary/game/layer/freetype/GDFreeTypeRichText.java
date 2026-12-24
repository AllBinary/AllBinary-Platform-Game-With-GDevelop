/*
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */
package org.allbinary.game.layer.freetype;

import java.util.ArrayList;
import java.util.WeakHashMap;

import javax.microedition.lcdui.Graphics;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.graphics.font.freetype.FreeTypeFont;
import org.allbinary.graphics.font.freetype.FreeTypeFontFactory;
import org.allbinary.graphics.font.freetype.FreeTypeImage;
import org.allbinary.graphics.font.freetype.FreeTypeImagePainter;
import org.allbinary.graphics.font.freetype.FreeTypeText;
import org.allbinary.graphics.font.freetype.FreeTypeTextStyle;

/**
 * Draws BBText and styled labels with the font files of FreeTypeFontFactory. It
 * has the tags of the desktop renderer: b, i, color, outline, shadow, font,
 * size and spacing. It works on every platform that FreeTypeImagePainter does.
 */
public class GDFreeTypeRichText extends GDRichText.Renderer {

    private static final int MAX_WRAP = 4096;

    /** Register the fonts first. */
    public static void install() {
        if (!FreeTypeFontFactory.getInstance().isAvailable()) {
            throw new RuntimeException("Register a font with FreeTypeFontFactory before GDFreeTypeRichText.install");
        }
        GDRichText.install(new GDFreeTypeRichText());
    }

    /** Text that was already drawn into an image. */
    private static final class Frame {
        final String key;
        final FreeTypeImage image;

        Frame(final String key, final FreeTypeImage image) {
            this.key = key;
            this.image = image;
        }
    }

    private final WeakHashMap<GDRichText, Frame> frames = new WeakHashMap<GDRichText, Frame>();

    private static int getColor(final String value) {
        final String name = value.toLowerCase();
        if (name.equals("red")) {
            return 0xFF0000;
        } else if (name.equals("blue")) {
            return 0x0000FF;
        } else if (name.equals("green")) {
            return 0x008000;
        } else if (name.equals("yellow")) {
            return 0xFFFF00;
        } else if (name.equals("white")) {
            return 0xFFFFFF;
        } else if (name.equals("black")) {
            return 0;
        }
        return GDRichText.rgb(value);
    }

    private static FreeTypeTextStyle createStyle(final GDRichText text) {
        final FreeTypeTextStyle style =
            new FreeTypeTextStyle(text.family, FreeTypeFont.STYLE_PLAIN, text.size, text.color);
        style.outlineColor = text.outline;
        style.outlineWidth = text.outlineWidth;
        style.shadow = text.shadow;
        style.shadowColor = text.shadowColor;
        final double angle = Math.toRadians(text.direction);
        style.shadowX = (int) Math.round((double) text.distance * Math.cos(angle));
        style.shadowY = (int) Math.round((double) text.distance * Math.sin(angle));
        return style;
    }

    /** Returns false for text in brackets that is not a tag. */
    private static boolean apply(final String tag, final FreeTypeTextStyle style, final GDRichText text) {
        final int equal = tag.indexOf('=');
        final String name = equal < 0 ? tag : tag.substring(0, equal);
        final String value = tag.substring(equal + 1);
        try {
            if (name.equals("b")) {
                style.style |= FreeTypeFont.STYLE_BOLD;
            } else if (name.equals("i")) {
                style.style |= FreeTypeFont.STYLE_ITALIC;
            } else if (name.equals("color")) {
                style.color = GDFreeTypeRichText.getColor(value);
            } else if (name.equals("outline")) {
                style.outlineColor = GDFreeTypeRichText.getColor(value);
                style.outlineWidth = Math.max(1, text.outlineWidth);
            } else if (name.equals("shadow")) {
                style.shadowColor = GDFreeTypeRichText.getColor(value);
                style.shadow = true;
                style.shadowX = 1;
                style.shadowY = 1;
            } else if (name.equals("font")) {
                style.family = value;
            } else if (name.equals("size")) {
                style.size = Math.min(512, Math.max(1, Integer.parseInt(value)));
            } else if (name.equals("spacing")) {
                style.spacing = Math.round(Float.parseFloat(value));
            } else {
                return false;
            }
            return true;
        } catch (IllegalArgumentException e) {
            // A tag with a bad value is shown as text.
            return false;
        }
    }

    /** Returns the number of styles that the text uses. */
    private static int parse(final String source, final GDRichText text, final FreeTypeText result) {
        final ArrayList<FreeTypeTextStyle> stack = new ArrayList<FreeTypeTextStyle>();
        FreeTypeTextStyle style = GDFreeTypeRichText.createStyle(text);
        int styles = 0;
        int start = 0;
        int index = text.markup ? source.indexOf('[') : -1;
        while (index >= 0) {
            final int end = source.indexOf(']', index + 1);
            int next = index + 1;
            if (end > index) {
                final String tag = source.substring(index + 1, end);
                final boolean close = tag.startsWith("/") && !stack.isEmpty();
                final FreeTypeTextStyle nextStyle = close ? stack.get(stack.size() - 1) : style.copy();
                if (close || GDFreeTypeRichText.apply(tag, nextStyle, text)) {
                    if (index > start) {
                        result.add(source.substring(start, index), style);
                        styles++;
                    }
                    if (close) {
                        stack.remove(stack.size() - 1);
                    } else {
                        stack.add(style);
                    }
                    style = nextStyle;
                    start = end + 1;
                    next = start;
                }
            }
            index = source.indexOf('[', next);
        }
        if (start < source.length()) {
            result.add(source.substring(start), style);
            styles++;
        }
        return styles;
    }

    private static int getAlign(final String align) {
        if (align.equals("center")) {
            return FreeTypeText.ALIGN_CENTER;
        } else if (align.equals("right")) {
            return FreeTypeText.ALIGN_RIGHT;
        }
        return FreeTypeText.ALIGN_LEFT;
    }

    private static String createKey(final GDRichText text, final String content) {
        return new StringBuilder().append(text.family).append('|').append(text.align).append('|').append(text.size)
            .append('|').append(text.wrap).append('|').append(text.color).append('|').append(text.outline)
            .append('|').append(text.outlineWidth).append('|').append(text.shadow).append('|')
            .append(text.shadowColor).append('|').append(text.distance).append('|').append(text.direction)
            .append('|').append(text.markup).append('|').append(content).toString();
    }

    /** Draws the text into an image without painting it. */
    public static FreeTypeImage draw(final GDRichText text, final String content) {
        final FreeTypeText result = new FreeTypeText();
        text.drawnStyles = GDFreeTypeRichText.parse(content, text, result);
        final FreeTypeImage image = result.draw(Math.min(text.wrap, GDFreeTypeRichText.MAX_WRAP),
            GDFreeTypeRichText.getAlign(text.align));
        text.drawnLines = image.lines;
        return image;
    }

    @Override
    public boolean paint(final GDRichText style, final Graphics graphics, final GDGameLayer layer, final int x,
        final int y) {
        final String content = layer.Text();
        final String key = GDFreeTypeRichText.createKey(style, content);
        Frame frame = this.frames.get(style);
        if (frame == null || !frame.key.equals(key)) {
            final FreeTypeImage image = GDFreeTypeRichText.draw(style, content);
            frame = new Frame(key, image);
            this.frames.put(style, frame);
            layer.setTextGeometry(image.width - image.margin * 2, image.height - image.margin * 2);
        }
        final int alpha = Math.min(255, Math.max(0, (int) layer.gdObject.opacity));
        FreeTypeImagePainter.getInstance().paint(graphics, frame.image, x, y, alpha);
        return true;
    }
}
