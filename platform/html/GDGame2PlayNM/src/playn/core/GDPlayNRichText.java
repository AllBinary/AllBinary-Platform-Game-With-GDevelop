package playn.core;

import com.google.gwt.canvas.dom.client.Context2d;
import java.util.ArrayList;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.microemu.device.playn.PlaynCanvasDisplayGraphics;
import playn.html.HtmlCanvas;

/** Paint BBText on the current PlayN canvas, using the same font for measurement and drawing. */
public final class GDPlayNRichText extends GDRichText.Renderer {
    // GWT's WeakHashMap keeps strong references. Bound the number of retained layouts.
    private final ArrayList<Layout> cache = new ArrayList<>();

    private static String color(final int rgb) {
        return "#" + Integer.toHexString(0x1000000 | (rgb & 0xffffff)).substring(1);
    }

    private static String color(final String value) {
        if (value.startsWith("#")) {
            if (value.length() == 4) {
                final int red = Integer.parseInt(value.substring(1, 2), 16);
                final int green = Integer.parseInt(value.substring(2, 3), 16);
                final int blue = Integer.parseInt(value.substring(3), 16);
                return GDPlayNRichText.color((red * 17 << 16) | (green * 17 << 8) | blue * 17);
            }
            if (value.length() != 7) { throw new IllegalArgumentException(value); }
            return GDPlayNRichText.color(GDRichText.rgb(value));
        }
        if (value.indexOf(';') > 0) { return GDPlayNRichText.color(GDRichText.rgb(value)); }
        if (value.isEmpty()) { throw new IllegalArgumentException(value); }
        for (int i = 0; i < value.length(); i++) {
            if (!Character.isLetter(value.charAt(i))) { throw new IllegalArgumentException(value); }
        }
        return value;
    }

    private static String family(final String name) {
        if ("times".equalsIgnoreCase(name) || "times new roman".equalsIgnoreCase(name)) {
            return "\"Times New Roman\", serif";
        }
        if ("courier".equalsIgnoreCase(name)) { return "\"Courier New\", monospace"; }
        if ("serif".equalsIgnoreCase(name) || "monospace".equalsIgnoreCase(name)
                || "sans-serif".equalsIgnoreCase(name)) { return name; }
        return "\"" + name.replace("\"", "").replace("\\", "") + "\", sans-serif";
    }

    private static final class Style {
        private String tag = "";
        private String family;
        private String fill;
        private int size;
        private boolean bold;
        private boolean italic;
        private boolean underline;
        private boolean strike;
        private int spacing;
        private String outline;
        private int stroke;
        private String shadow;
        private double shadowX;
        private double shadowY;
        private final String font;

        private Style(final GDRichText base) {
            this.family = GDPlayNRichText.family(base.family);
            this.size = Math.max(1, base.size);
            this.fill = GDPlayNRichText.color(base.color);
            this.outline = GDPlayNRichText.color(base.outline);
            this.stroke = Math.max(0, base.outlineWidth);
            this.shadow = base.shadow ? GDPlayNRichText.color(base.shadowColor) : "transparent";
            this.shadowX = base.distance * Math.cos(Math.toRadians(base.direction));
            this.shadowY = base.distance * Math.sin(Math.toRadians(base.direction));
            this.font = this.css();
        }

        private Style(final Style parent, final String token) {
            this.family = parent.family;
            this.size = parent.size;
            this.fill = parent.fill;
            this.bold = parent.bold;
            this.italic = parent.italic;
            this.underline = parent.underline;
            this.strike = parent.strike;
            this.spacing = parent.spacing;
            this.outline = parent.outline;
            this.stroke = parent.stroke;
            this.shadow = parent.shadow;
            this.shadowX = parent.shadowX;
            this.shadowY = parent.shadowY;
            final int separator = token.indexOf('=');
            this.tag = (separator < 0 ? token : token.substring(0, separator)).toLowerCase();
            final String value = separator < 0 ? "" : token.substring(separator + 1).trim();
            switch (this.tag) {
                case "b": this.bold = true; break;
                case "i": this.italic = true; break;
                case "u": this.underline = true; break;
                case "s": this.strike = true; break;
                case "size": this.size = Math.max(1, Math.min(512, Integer.parseInt(value))); break;
                case "font":
                    if (value.isEmpty()) { throw new IllegalArgumentException(token); }
                    this.family = GDPlayNRichText.family(value);
                    break;
                case "color": this.fill = GDPlayNRichText.color(value); break;
                case "spacing": this.spacing = Integer.parseInt(value); break;
                case "outline":
                    this.outline = GDPlayNRichText.color(value);
                    this.stroke = Math.max(1, this.size / 18);
                    break;
                case "shadow":
                    this.shadow = GDPlayNRichText.color(value);
                    this.shadowX = 2;
                    this.shadowY = 2;
                    break;
                default: throw new IllegalArgumentException(token);
            }
            this.font = this.css();
        }

        private String css() {
            return (this.italic ? "italic " : "") + (this.bold ? "bold " : "") + this.size + "px " + this.family;
        }

        private void apply(final Context2d context) {
            context.setFont(this.font);
            context.setFillStyle(this.fill);
            context.setShadowColor(this.shadow);
            context.setShadowOffsetX(this.shadowX);
            context.setShadowOffsetY(this.shadowY);
            if (this.stroke > 0) {
                context.setStrokeStyle(this.outline);
                context.setLineWidth(2.0 * this.stroke);
            }
        }
    }

    private static final class Piece {
        private final Style style;
        private final String text;
        private final double width;

        private Piece(final Context2d context, final Style style, final String text) {
            this.style = style;
            this.text = text;
            context.setFont(style.font);
            this.width = context.measureText(text).getWidth();
        }

        private void paint(final HtmlCanvas canvas, final Context2d context, final double x, final double baseline) {
            if (this.style.stroke > 0) { context.strokeText(this.text, x, baseline); }
            // PlayN's drawText marks the canvas dirty for a texture upload.
            canvas.drawText(this.text, (float) x, (float) baseline);
            final double weight = Math.max(1, this.style.size / 16.0);
            if (this.style.underline) { context.fillRect(x, baseline + weight, this.width, weight); }
            if (this.style.strike) { context.fillRect(x, baseline - this.style.size * 0.32, this.width, weight); }
        }
    }

    private static final class Line {
        private final ArrayList<Piece> parts = new ArrayList<>();
        private int size;
        private double width;

        private void add(final Piece piece) {
            this.width += this.gap(piece) + piece.width;
            this.size = Math.max(this.size, piece.style.size);
            this.parts.add(piece);
        }

        private double gap(final Piece piece) {
            return !this.parts.isEmpty() && this.parts.get(this.parts.size() - 1).style == piece.style
                    ? piece.style.spacing : 0;
        }

        private void paint(final HtmlCanvas canvas, final Context2d context, final double left, final double baseline) {
            double x = left;
            if (this.parts.isEmpty()) { return; }
            Style previous = this.parts.get(0).style;
            for (int i = 0; i < this.parts.size(); i++) {
                final Piece piece = this.parts.get(i);
                if (i == 0 || previous != piece.style) { piece.style.apply(context); }
                else { x += piece.style.spacing; }
                piece.paint(canvas, context, x, baseline);
                previous = piece.style;
                x += piece.width;
            }
        }
    }

    private static final class Layout {
        private final GDRichText style;
        private String key = "";
        private String source = "";
        private final ArrayList<Piece> tokens = new ArrayList<>();
        private final ArrayList<Line> lines = new ArrayList<>();
        private int wrap = -1;
        private int width;
        private int height;
        private int count;

        private Layout(final GDRichText style) {
            this.style = style;
        }

        private static int next(final String text, final int i) {
            final char first = text.charAt(i);
            if (first >= 0xd800 && first <= 0xdbff && i + 1 < text.length()) {
                final char second = text.charAt(i + 1);
                if (second >= 0xdc00 && second <= 0xdfff) { return i + 2; }
            }
            return i + 1;
        }

        private void append(final Context2d context, final String text, final Style current) {
            for (int i = 0; i < text.length();) {
                final char ch = text.charAt(i);
                int end = i + 1;
                if (ch != ' ' && ch != '\n') {
                    while (end < text.length() && text.charAt(end) != ' ' && text.charAt(end) != '\n') { end++; }
                }
                this.tokens.add(new Piece(context, current, text.substring(i, end)));
                i = end;
            }
        }

        private void parse(final Context2d context, final String text) {
            this.tokens.clear();
            this.count = 0;
            final ArrayList<Style> stack = new ArrayList<>();
            stack.add(new Style(this.style));
            int start = 0;
            if (this.style.markup) {
                for (int i = 0; i < text.length(); i++) {
                    if (text.charAt(i) != '[') { continue; }
                    final int close = text.indexOf(']', i + 1);
                    if (close < 0) { break; }
                    final String tag = text.substring(i + 1, close);
                    final Style current = stack.get(stack.size() - 1);
                    if (tag.startsWith("/")) {
                        if (stack.size() == 1 || !current.tag.equalsIgnoreCase(tag.substring(1))) { continue; }
                        stack.remove(stack.size() - 1);
                    } else {
                        try {
                            stack.add(new Style(current, tag));
                            this.count++;
                        } catch (final IllegalArgumentException unsupported) {
                            continue;
                        }
                    }
                    this.append(context, text.substring(start, i), current);
                    i = close;
                    start = close + 1;
                }
            }
            this.append(context, text.substring(start), stack.get(stack.size() - 1));
        }

        private void finish(final Line line) {
            if (line.size == 0) { line.size = Math.max(1, this.style.size); }
            this.lines.add(line);
            this.height += (int) Math.ceil(line.size * 1.2);
            this.width = Math.max(this.width, (int) Math.ceil(line.width));
        }

        private void reflow(final Context2d context) {
            this.lines.clear();
            this.width = 1;
            this.height = 0;
            final int limit = this.wrap > 0 ? this.wrap : Integer.MAX_VALUE;
            Line line = new Line();
            for (final Piece token : this.tokens) {
                if ("\n".equals(token.text)) {
                    this.finish(line);
                    line = new Line();
                    continue;
                }
                final boolean space = " ".equals(token.text);
                if (space && line.parts.isEmpty()) { continue; }
                if (token.style.spacing != 0 || token.width > limit) {
                    final ArrayList<Piece> letters = new ArrayList<>();
                    double total = 0;
                    for (int i = 0; i < token.text.length();) {
                        final int end = Layout.next(token.text, i);
                        final Piece letter = new Piece(context, token.style, token.text.substring(i, end));
                        if (!letters.isEmpty()) { total += token.style.spacing; }
                        total += letter.width;
                        letters.add(letter);
                        i = end;
                    }
                    if (!line.parts.isEmpty() && line.width + line.gap(token) + total > limit) {
                        this.finish(line);
                        line = new Line();
                        if (space) { continue; }
                    }
                    for (final Piece letter : letters) {
                        if (!line.parts.isEmpty() && line.width + line.gap(letter) + letter.width > limit) {
                            this.finish(line);
                            line = new Line();
                        }
                        line.add(letter);
                    }
                } else {
                    if (!line.parts.isEmpty() && line.width + line.gap(token) + token.width > limit) {
                        this.finish(line);
                        line = new Line();
                        if (space) { continue; }
                    }
                    line.add(token);
                }
            }
            this.finish(line);
            if (this.wrap > 0) { this.width = this.wrap; }
        }

        private void render(final HtmlCanvas canvas, final GDRichText style, final GDGameLayer layer, final int x, final int y) {
            final Context2d context = canvas.gc();
            final String data = style.family + "|" + style.size + "|" + style.color + "|" + style.markup + "|"
                    + style.outline + "|" + style.outlineWidth + "|" + style.shadow + "|" + style.shadowColor
                    + "|" + style.distance + "|" + style.direction;
            context.save();
            try {
                context.setTextAlign("left");
                context.setTextBaseline("alphabetic");
                context.setLineJoin("round");
                context.setShadowBlur(0);
                final String text = layer.Text();
                if (!data.equals(this.key) || !text.equals(this.source)) {
                    this.key = data;
                    this.source = text;
                    this.parse(context, text.replace("\r\n", "\n").replace('\r', '\n').replace("\t", "    "));
                    this.wrap = -1;
                }
                if (this.wrap != style.wrap) {
                    this.wrap = style.wrap;
                    this.reflow(context);
                    style.drawnStyles = this.count;
                    style.drawnLines = this.lines.size();
                    layer.setTextGeometry(this.width, this.height);
                }
                // GDGameLayer has already applied the object's opacity around this draw.
                if (layer.gdObject.opacity <= 0) { return; }
                if (layer.gdObject.Angle() != 0) {
                    final double centerX = x + this.width * 0.5;
                    final double centerY = y + this.height * 0.5;
                    context.translate(centerX, centerY);
                    context.rotate(Math.toRadians(layer.gdObject.Angle()));
                    context.translate(-centerX, -centerY);
                }
                int top = y;
                for (final Line line : this.lines) {
                    final double remaining = this.width - line.width;
                    final double offset = "center".equalsIgnoreCase(style.align) ? remaining / 2.0
                            : "right".equalsIgnoreCase(style.align) ? remaining : 0;
                    line.paint(canvas, context, x + offset, top + line.size);
                    top += (int) Math.ceil(line.size * 1.2);
                }
            } finally {
                context.restore();
            }
        }
    }

    @Override
    public boolean paint(final GDRichText style, final Graphics graphics, final GDGameLayer layer,
            final int x, final int y) {
        if (!(graphics instanceof PlaynCanvasDisplayGraphics)) { return false; }
        final CoreCanvas target = ((PlaynCanvasDisplayGraphics) graphics).getCanvas();
        if (!(target instanceof HtmlCanvas)) { return false; }
        final HtmlCanvas canvas = (HtmlCanvas) target;
        for (final Layout layout : this.cache) {
            if (layout.style == style) {
                layout.render(canvas, style, layer, x, y);
                return true;
            }
        }
        if (this.cache.size() >= 32) { this.cache.remove(0); }
        final Layout layout = new Layout(style);
        this.cache.add(layout);
        layout.render(canvas, style, layer, x, y);
        return true;
    }
}
