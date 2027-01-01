/* Generated Code Do Not Modify */
package org.allbinary.game.init;

import java.awt.BasicStroke;
import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.Shape;
import java.awt.font.FontRenderContext;
import java.awt.font.LineBreakMeasurer;
import java.awt.font.TextAttribute;
import java.awt.font.TextLayout;
import java.awt.geom.AffineTransform;
import java.awt.image.BufferedImage;
import java.awt.image.DataBufferInt;
import java.text.AttributedString;
import java.util.ArrayList;
import java.util.Locale;
import java.util.Objects;
import java.util.WeakHashMap;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;

/** Lay out styled labels into transparent pixels for the existing game graphics surface. */
@groovy.transform.CompileStatic
public final class GDSwtRichText extends GDRichText.Renderer {
    private static final FontRenderContext CONTEXT = new FontRenderContext(new AffineTransform(), true, true);

    private final WeakHashMap<GDRichText, Frame> cache = new WeakHashMap<>();

    private static final class Span {
        @groovy.transform.PackageScope int begin;

        @groovy.transform.PackageScope int end;

        @groovy.transform.PackageScope int style;

        @groovy.transform.PackageScope int size;

        @groovy.transform.PackageScope int color;

        @groovy.transform.PackageScope int outline;

        @groovy.transform.PackageScope int shadow;

        @groovy.transform.PackageScope float spacing;

        @groovy.transform.PackageScope String family;

        Span(final GDRichText base) {
            this.@size = base.@size;
            this.@color = base.@color;
            this.@outline = base.@outlineWidth > 0 ? base.@outline : -1;
            this.@shadow = base.@shadow ? base.@shadowColor : -1;
            this.@family = base.@family;
        }

        Span(final Span source) {
            this.@style = source.@style;
            this.@size = source.@size;
            this.@family = source.@family;
            this.@color = source.@color;
            this.@spacing = source.@spacing;
            this.@outline = source.@outline;
            this.@shadow = source.@shadow;
        }

        private static int color(final String value) {
            switch (value.toLowerCase(Locale.ROOT)) {
                case 'red':
                    return 0xff0000;
                case 'blue':
                    return 0x0000ff;
                case 'green':
                    return 0x008000;
                case 'yellow':
                    return 0xffff00;
                case 'white':
                    return 0xffffff;
                case 'black':
                    return 0;
                default:
                    return GDRichText.rgb(value);
            }
        }

        @groovy.transform.PackageScope boolean apply(final String tag) {
            final int equal = tag.indexOf(((int) ('=' as char)));
            final String token = equal < 0 ? tag : tag.substring(0, equal);
            final String value = tag.substring(equal + 1);
            try {
                switch (token) {
                    case 'b':
                        this.@style |= Font.BOLD;
                        break;
                    case 'i':
                        this.@style |= Font.ITALIC;
                        break;
                    case 'color':
                        this.@color = Span.color(value);
                        break;
                    case 'outline':
                        this.@outline = Span.color(value);
                        break;
                    case 'shadow':
                        this.@shadow = Span.color(value);
                        break;
                    case 'font':
                        this.@family = 'times'.equalsIgnoreCase(value) ? 'Serif' : value;
                        break;
                    case 'size':
                        this.@size = Math.min(512, Math.max(1, Integer.parseInt(value)));
                        break;
                    case 'spacing':
                        this.@spacing = ((float) (Float.parseFloat(value) / Math.max(1, this.size)));
                        break;
                    default:
                        return false;
                }
                return true;
            } catch (final IllegalArgumentException invalid) {
                return false;
            }
        }

        @groovy.transform.PackageScope void attribute(final AttributedString text) {
            final Font font = new Font(this.family, this.style, this.size);
            text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end);
            text.addAttribute(TextAttribute.SIZE, ((float) this.size), this.begin, this.end);
            text.addAttribute(TextAttribute.FOREGROUND, new Color(this.color), this.begin, this.end);
            if (font.isBold()) {
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end);
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end);
            }
            if (this.spacing != 0) {
                text.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end);
            }
        }

    }

    private static final class Line {
        @groovy.transform.PackageScope final TextLayout layout;

        @groovy.transform.PackageScope final int start;

        @groovy.transform.PackageScope final int baseline;

        Line(final TextLayout layout, final int start, final int baseline) {
            this.@layout = layout;
            this.@start = start;
            this.@baseline = baseline;
        }

    }

    private static String parse(final String source, final GDRichText base, final ArrayList<Span> spans) {
        final ArrayList<Span> stack = new ArrayList<>();
        final StringBuilder plain = new StringBuilder();
        Span current = new Span(base);
        for (int i = 0; i < source.length(); i++) {
            final char ch = source.charAt(i);
            if (base.@markup && ch == ('[' as char)) {
                final int end = source.indexOf(((int) (']' as char)), i + 1);
                if (end > i) {
                    final String tag = source.substring(i + 1, end);
                    final boolean close = tag.startsWith('/') && !stack.isEmpty();
                    final Span next = close ? new Span(stack.get(stack.size() - 1)) : new Span(current);
                    if (close || next.apply(tag)) {
                        current.@end = plain.length();
                        if (current.@end > current.@begin) {
                            spans.add(current);
                        }
                        if (close) {
                            stack.remove(stack.size() - 1);
                        } else {
                            stack.add(current);
                        }
                        current = next;
                        current.@begin = plain.length();
                        i = end;
                        continue;
                    }
                }
            }
            if (ch != ('\r' as char)) {
                plain.append(ch);
            }
        }
        current.@end = plain.length();
        if (current.@end > current.@begin) {
            spans.add(current);
        }
        return plain.toString();
    }

    private static final class Frame {
        private final String source;

        private final int signature;

        private final int width;

        private final int height;

        private final int[] pixels;

        Frame(final GDRichText style, final String source, final int signature) {
            this.@source = source;
            this.@signature = signature;
            final ArrayList<Span> spans = new ArrayList<>();
            final String plain = GDSwtRichText.parse(source, style, spans);
            style.@drawnStyles = spans.size();
            final AttributedString text = new AttributedString(plain.isEmpty() ? ' ' : plain);
            for (final Span span : spans) {
                span.attribute(text);
            }
            if (plain.isEmpty()) {
                text.addAttribute(TextAttribute.FONT, new Font(style.@family, Font.PLAIN, style.@size));
            }
            final ArrayList<Line> lines = new ArrayList<>();
            final LineBreakMeasurer measure = new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT);
            int top = 2;
            int widest = 1;
            final int widthLimit = style.@wrap > 0 ? Math.min(style.@wrap, 4096) : 4096;
            while (measure.getPosition() < plain.length() && top < 4096) {
                final int first = measure.getPosition();
                if (plain.charAt(first) == ('\n' as char)) {
                    measure.setPosition(first + 1);
                    top += style.@size;
                    continue;
                }
                final int next = plain.indexOf(((int) ('\n' as char)), first);
                final TextLayout layout = measure.nextLayout(widthLimit, next < 0 ? plain.length() : next, false);
                top += ((int) Math.ceil(layout.getAscent()));
                lines.add(new Line(layout, first, top));
                widest = Math.max(widest, ((int) Math.ceil(layout.getAdvance())));
                top += ((int) Math.ceil(layout.getDescent() + layout.getLeading()));
                if (next == measure.getPosition()) {
                    measure.setPosition(next + 1);
                }
            }
            style.@drawnLines = lines.size();
            this.@width = Math.min(4104, (style.@wrap > 0 ? widthLimit : widest) + 8);
            this.@height = Math.min(4104, top + 6);
            final BufferedImage image = new BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB);
            final Graphics2D g = image.createGraphics();
            try {
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
                for (final Line line : lines) {
                    final TextLayout layout = line.@layout;
                    final float spare = this.width - 8 - layout.getAdvance();
                    final float x = ((float) (2 + ('center'.equals(style.@align) ? ((float) (spare / 2)) : 'right'.equals(style.@align) ? spare : 0)));
                    final AffineTransform position = AffineTransform.getTranslateInstance(x, line.@baseline);
                    for (final Span span : spans) {
                        if (span.@shadow < 0 && span.@outline < 0) {
                            continue;
                        }
                        final int start = Math.max(0, span.@begin - line.@start);
                        final int end = Math.min(layout.getCharacterCount(), span.@end - line.@start);
                        if (start >= end) {
                            continue;
                        }
                        final Shape glyphs = layout.getOutline(position);
                        final Shape selection = position.createTransformedShape(layout.getLogicalHighlightShape(start, end));
                        g.setClip(selection);
                        if (span.@shadow >= 0) {
                            final int distance = style.@markup ? 2 : style.@distance;
                            final double angle = style.@markup ? Math.PI / 4 : Math.toRadians(style.@direction);
                            final AffineTransform shadow = AffineTransform.getTranslateInstance(distance * Math.cos(angle), distance * Math.sin(angle));
                            g.setColor(new Color(span.@shadow));
                            g.fill(shadow.createTransformedShape(glyphs));
                        }
                        if (span.@outline >= 0) {
                            g.setColor(new Color(span.@outline));
                            g.setStroke(new BasicStroke(((float) (Math.max(1, style.@outlineWidth) * 2f))));
                            g.draw(glyphs);
                        }
                        g.setClip(null);
                    }
                    layout.draw(g, x, line.@baseline);
                }
            } finally {
                g.dispose();
            }
            this.@pixels = (((DataBufferInt) image.getRaster().getDataBuffer())).getData();
        }

    }

    @Override
    public boolean paint(final GDRichText style, final Graphics graphics, final GDGameLayer layer, final int x, final int y) {
        final String content = layer.Text();
        final int signature = Objects.hash(style.@family, style.@align, style.@size, style.@color, style.@wrap, style.@shadow, style.@shadowColor, style.@outline, style.@outlineWidth, style.@distance, style.@direction);
        Frame frame = this.cache.get(style);
        if (frame == null || frame.@signature != signature || !frame.@source.equals(content)) {
            frame = new Frame(style, content, signature);
            this.cache.put(style, frame);
            layer.setTextGeometry(frame.@width, frame.@height);
        }
        final int alpha = Math.min(255, Math.max(0, ((int) layer.@gdObject.@opacity)));
        if (alpha > 0) {
            final int[] pixels;
            if (alpha == 255) {
                pixels = frame.@pixels;
            } else {
                pixels = new int[frame.@pixels.length];
                for (int i = 0; i < pixels.length; i++) {
                    final int rgba = frame.@pixels[i];
                    pixels[i] = ((Math.divideExact(((rgba >>> 24) * alpha), 255)) << 24) | (rgba & 0xffffff);
                }
            }
            graphics.drawRGB(pixels, 0, frame.@width, x, y, frame.@width, frame.@height, true);
        }
        return true;
    }

}


