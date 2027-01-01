// Generated Code Do Not Modify

using System;
using System.Linq;
using BasicStroke = java.awt.BasicStroke;
using Color = java.awt.Color;
using Font = java.awt.Font;
using Graphics2D = java.awt.Graphics2D;
using RenderingHints = java.awt.RenderingHints;
using Shape = java.awt.Shape;
using FontRenderContext = java.awt.font.FontRenderContext;
using LineBreakMeasurer = java.awt.font.LineBreakMeasurer;
using TextAttribute = java.awt.font.TextAttribute;
using TextLayout = java.awt.font.TextLayout;
using AffineTransform = java.awt.geom.AffineTransform;
using BufferedImage = java.awt.image.BufferedImage;
using DataBufferInt = java.awt.image.DataBufferInt;
using AttributedString = java.text.AttributedString;
using java.util;
using Locale = java.util.Locale;
using Objects = java.util.Objects;
using Graphics = javax.microedition.lcdui.Graphics;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDRichText = org.allbinary.game.layer.GDRichText;

namespace org.allbinary.game.init;

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
public class GDSwtRichText : GDRichText.Renderer
{
    private static readonly FontRenderContext CONTEXT = new FontRenderContext(new AffineTransform(), true, true);
    private readonly WeakHashMap<GDRichText, Frame> cache = new WeakHashMap<GDRichText, Frame>();
    public class Span
    {
        public int begin = 0;
        public int end = 0;
        public int style;
        public int size;
        public int colorField;
        public int outline;
        public int shadow;
        public float spacing;
        public string family;
        public Span(GDRichText @base)
        {
            this.size = @base.size;
            this.colorField = @base.color;
            this.outline = (@base.outlineWidth > 0 ? @base.outline : -1);
            this.shadow = (@base.shadow ? @base.shadowColor : -1);
            this.family = @base.family;
        }

        public Span(Span source)
        {
            this.style = source.style;
            this.size = source.size;
            this.family = source.family;
            this.colorField = source.colorField;
            this.spacing = source.spacing;
            this.outline = source.outline;
            this.shadow = source.shadow;
        }

        internal static int color(string value)
        {
            switch (value.ToLower()) {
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

        public virtual bool apply(string tag)
        {
            int equal = tag.indexOf('=');
            string token = (equal < 0 ? tag : tag.Substring(0, (equal) - (0)));
            string value = tag.Substring(equal + 1);
            try {
                switch (token) {
                    case "b":
                        this.style |= Font.BOLD;
                        break;
                    case "i":
                        this.style |= Font.ITALIC;
                        break;
                    case "color":
                        this.colorField = Span.color(value);
                        break;
                    case "outline":
                        this.outline = Span.color(value);
                        break;
                    case "shadow":
                        this.shadow = Span.color(value);
                        break;
                    case "font":
                        this.family = (string.Equals("times", value, StringComparison.OrdinalIgnoreCase) ? "Serif" : value);
                        break;
                    case "size":
                        this.size = Math.Min(512, Math.Max(1, JavaOps.parseInt(value)));
                        break;
                    case "spacing":
                        this.spacing = JavaOps.div(JavaOps.parseFloat(value), Math.Max(1, this.size));
                        break;
                    default:
                        return false;
                }
                return true;
            } catch (SystemException invalid) when (invalid.isIllegalArgument()) {
                return false;
            }
        }

        public virtual void attribute(AttributedString text)
        {
            Font font = new Font(this.family, this.style, this.size);
            text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end);
            text.addAttribute(TextAttribute.SIZE, ((float) this.size), this.begin, this.end);
            text.addAttribute(TextAttribute.FOREGROUND, new Color(this.colorField), this.begin, this.end);
            if (font.isBold()) {
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end);
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end);
            }
            if (this.spacing != 0f) {
                text.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end);
            }
        }

    }
    public class Line
    {
        public readonly TextLayout layout;
        public readonly int start;
        public readonly int baseline;
        public Line(TextLayout layout, int start, int baseline)
        {
            this.layout = layout;
            this.start = start;
            this.baseline = baseline;
        }

    }
    private static string parse(string source, GDRichText @base, ArrayList<Span> spans)
    {
        ArrayList<Span> stack = new ArrayList<Span>();
        System.Text.StringBuilder plain = new System.Text.StringBuilder();
        Span current = new Span(@base);
        for (int i = 0; i < source.Length; i++) {
            char ch = source[i];
            if (@base.markup && ch == '[') {
                int end = source.indexOf(']', i + 1);
                if (end > i) {
                    string tag = source.Substring(i + 1, (end) - (i + 1));
                    bool close = tag.startsWith("/") && !stack.isEmpty();
                    Span next = (close ? new Span(stack.get(stack.size() - 1)) : new Span(current));
                    if (close || next.apply(tag)) {
                        current.end = plain.Length;
                        if (current.end > current.begin) {
                            spans.add(current);
                        }
                        if (close) {
                            stack.remove(stack.size() - 1);
                        } else {
                            stack.add(current);
                        }
                        current = next;
                        current.begin = plain.Length;
                        i = end;
                        continue;
                    }
                }
            }
            if (ch != '\r') {
                plain.append(ch);
            }
        }
        current.end = plain.Length;
        if (current.end > current.begin) {
            spans.add(current);
        }
        return plain.ToString();
    }

    public class Frame
    {
        internal readonly string source;
        internal readonly int signature;
        internal readonly int width;
        internal readonly int height;
        internal readonly int[] pixels;
        public Frame(GDRichText style, string source, int signature)
        {
            this.source = source;
            this.signature = signature;
            ArrayList<Span> spans = new ArrayList<Span>();
            string plain = GDSwtRichText.parse(source, style, spans);
            style.drawnStyles = spans.size();
            AttributedString text = new AttributedString(((plain.Length == 0) ? " " : plain));
            foreach (Span span_swtLocal0 in spans) {
                span_swtLocal0.attribute(text);
            }
            if ((plain.Length == 0)) {
                text.addAttribute(TextAttribute.FONT, new Font(style.family, Font.PLAIN, style.size));
            }
            ArrayList<Line> lines = new ArrayList<Line>();
            LineBreakMeasurer measure = new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT);
            int top = 2;
            int widest = 1;
            int widthLimit = (style.wrap > 0 ? Math.Min(style.wrap, 4096) : 4096);
            while (measure.getPosition() < plain.Length && top < 4096) {
                int first = measure.getPosition();
                if (plain[first] == '\n') {
                    measure.setPosition(first + 1);
                    top += style.size;
                    continue;
                }
                int next = plain.indexOf('\n', first);
                TextLayout layout_swtLocal2 = measure.nextLayout(widthLimit, (next < 0 ? plain.Length : next), false);
                top += ((int) Math.Ceiling(layout_swtLocal2.getAscent()));
                lines.add(new Line(layout_swtLocal2, first, top));
                widest = Math.Max(widest, ((int) Math.Ceiling(layout_swtLocal2.getAdvance())));
                top += ((int) Math.Ceiling(JavaOps.plus(layout_swtLocal2.getDescent(), layout_swtLocal2.getLeading())));
                if (next == measure.getPosition()) {
                    measure.setPosition(next + 1);
                }
            }
            style.drawnLines = lines.size();
            this.width = Math.Min(4104, ((style.wrap > 0 ? widthLimit : widest)) + 8);
            this.height = Math.Min(4104, top + 6);
            BufferedImage image = new BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB);
            Graphics2D g = image.createGraphics();
            try {
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
                foreach (Line line in lines) {
                    TextLayout layout_swtLocal3 = line.layout;
                    float spare = this.width - 8 - layout_swtLocal3.getAdvance();
                    float x = 2 + (("center".Equals(style.align) ? spare / 2f : ("right".Equals(style.align) ? spare : 0)));
                    AffineTransform position = AffineTransform.getTranslateInstance(x, line.baseline);
                    foreach (Span span_swtLocal1 in spans) {
                        if (span_swtLocal1.shadow < 0 && span_swtLocal1.outline < 0) {
                            continue;
                        }
                        int start = Math.Max(0, span_swtLocal1.begin - line.start);
                        int end = Math.Min(layout_swtLocal3.getCharacterCount(), span_swtLocal1.end - line.start);
                        if (start >= end) {
                            continue;
                        }
                        Shape glyphs = layout_swtLocal3.getOutline(position);
                        Shape selection = position.createTransformedShape(layout_swtLocal3.getLogicalHighlightShape(start, end));
                        g.setClip(selection);
                        if (span_swtLocal1.shadow >= 0) {
                            int distance = (style.markup ? 2 : style.distance);
                            double angle = (style.markup ? Math.PI / 4 : ((style.direction) * 0.017453292519943295));
                            AffineTransform shadow = AffineTransform.getTranslateInstance(distance * Math.Cos(angle), distance * Math.Sin(angle));
                            g.setColor(new Color(span_swtLocal1.shadow));
                            g.fill(shadow.createTransformedShape(glyphs));
                        }
                        if (span_swtLocal1.outline >= 0) {
                            g.setColor(new Color(span_swtLocal1.outline));
                            g.setStroke(new BasicStroke(Math.Max(1, style.outlineWidth) * 2f));
                            g.draw(glyphs);
                        }
                        g.setClip(null);
                    }
                    layout_swtLocal3.draw(g, x, line.baseline);
                }
            } finally {
                g.dispose();
            }
            this.pixels = (((DataBufferInt) image.getRaster().getDataBuffer())).getData();
        }

    }
    public override bool paint(GDRichText style, Graphics graphics, GDGameLayer layer, int x, int y)
    {
        string content = layer.Text();
        int signature = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction);
        Frame frame = this.cache.get(style);
        if (frame == null || frame.signature != signature || !frame.source.Equals(content)) {
            frame = new Frame(style, content, signature);
            this.cache.put(style, frame);
            layer.setTextGeometry(frame.width, frame.height);
        }
        int alpha = Math.Min(255, Math.Max(0, ((int) layer.gdObject.opacity)));
        if (alpha > 0) {
            int[] pixels = null;
            if (alpha == 255) {
                pixels = frame.pixels;
            } else {
                pixels = new int[frame.pixels.Length];
                for (int i = 0; i < pixels.Length; i++) {
                    int rgba = frame.pixels[i];
                    pixels[i] = ((((rgba >>> 24) * alpha) / 255) << 24) | (rgba & 0xffffff);
                }
            }
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true);
        }
        return true;
    }

}

