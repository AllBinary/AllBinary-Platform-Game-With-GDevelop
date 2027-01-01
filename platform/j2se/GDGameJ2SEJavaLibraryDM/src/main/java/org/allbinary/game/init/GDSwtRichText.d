// Generated Code Do Not Modify
module org_allbinary_game_init_GDSwtRichText;

import jall;
static import java_awt_BasicStroke;
static import java_awt_Color;
static import java_awt_Font;
static import java_awt_Graphics2D;
static import java_awt_RenderingHints;
static import java_awt_Shape;
static import java_awt_font_FontRenderContext;
static import java_awt_font_LineBreakMeasurer;
static import java_awt_font_TextAttribute;
static import java_awt_font_TextLayout;
static import java_awt_geom_AffineTransform;
static import java_awt_image_BufferedImage;
static import java_awt_image_DataBufferInt;
static import java_text_AttributedString;
static import java_util_ArrayList;
static import java_util_Locale;
static import java_util_Objects;
static import java_util_WeakHashMap;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_GDRichText;

//Lay out styled labels into transparent pixels for the existing game graphics surface.
final class GDSwtRichText : org_allbinary_game_layer_GDRichText.GDRichText.Renderer
{
    alias BasicStroke = java_awt_BasicStroke.BasicStroke;
    alias Color = java_awt_Color.Color;
    alias Font = java_awt_Font.Font;
    alias Graphics2D = java_awt_Graphics2D.Graphics2D;
    alias RenderingHints = java_awt_RenderingHints.RenderingHints;
    alias Shape = java_awt_Shape.Shape;
    alias FontRenderContext = java_awt_font_FontRenderContext.FontRenderContext;
    alias LineBreakMeasurer = java_awt_font_LineBreakMeasurer.LineBreakMeasurer;
    alias TextAttribute = java_awt_font_TextAttribute.TextAttribute;
    alias TextLayout = java_awt_font_TextLayout.TextLayout;
    alias AffineTransform = java_awt_geom_AffineTransform.AffineTransform;
    alias BufferedImage = java_awt_image_BufferedImage.BufferedImage;
    alias DataBufferInt = java_awt_image_DataBufferInt.DataBufferInt;
    alias AttributedString = java_text_AttributedString.AttributedString;
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Locale = java_util_Locale.Locale;
    alias Objects = java_util_Objects.Objects;
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    private WeakHashMap cache; alias cache_jfield = cache;
    private static __gshared FontRenderContext jcell_CONTEXT;
    private static ref FontRenderContext CONTEXT() { jclinit(); return jcell_CONTEXT; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_CONTEXT = new FontRenderContext(new AffineTransform(), true, true);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSwtRichText()
{
    this.cache = new WeakHashMap();
}

this()
{
    this.jfields_GDSwtRichText();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDRichText.GDRichText.Renderer, "paint") && __traits(getOverloads, org_allbinary_game_layer_GDRichText.GDRichText.Renderer, "paint").length > 0) alias paint = org_allbinary_game_layer_GDRichText.GDRichText.Renderer.paint;
    

    static string parse(string source, GDRichText base, ArrayList spans)
    {
        ArrayList stack = new ArrayList();
        StringBuilder plain = new StringBuilder();
        GDSwtRichText.Span current = new GDSwtRichText.Span(base);
        for (int i = 0; i < jlength(source); i++) {
            wchar ch = jstring_charAt(source, i);
            if (base.markup && ch == cast(wchar) '[') {
                int end = jstring_indexOf(source, cast(wchar) ']', i + 1);
                if (end > i) {
                    string tag = jstring_substring(source, i + 1, end);
                    bool close = jstring_startsWith(tag, "/") && !stack.isEmpty();
                    GDSwtRichText.Span next = (close ? new GDSwtRichText.Span(jcast!(GDSwtRichText.Span)(stack.get(stack.size() - 1))) : new GDSwtRichText.Span(current));
                    if (close || next.apply(tag)) {
                        current.end = plain.length();
                        if (current.end > current.begin) {
                            spans.add(current);
                        }
                        if (close) {
                            stack.remove(stack.size() - 1);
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
            if (ch != cast(wchar) '\r') {
                plain.append(ch);
            }
        }
        current.end = plain.length();
        if (current.end > current.begin) {
            spans.add(current);
        }
        return jstr(plain);
    }
    

    override bool paint(GDRichText style, Graphics graphics, GDGameLayer layer, int x, int y)
    {
        string content = layer.Text();
        int signature = Objects.hash(style.family, style.align_, Integer.valueOf(style.size), Integer.valueOf(style.color_jfield), Integer.valueOf(style.wrap), Boolean.valueOf(style.shadow), Integer.valueOf(style.shadowColor), Integer.valueOf(style.outline), Integer.valueOf(style.outlineWidth), Integer.valueOf(style.distance), Double.valueOf(style.direction));
        GDSwtRichText.Frame frame = jcast!(GDSwtRichText.Frame)(this.cache.get(style));
        if (frame is null || frame.signature != signature || !frame.source.equals(jbox(content))) {
            frame = new GDSwtRichText.Frame(style, content, signature);
            this.cache.put(style, frame);
            layer.setTextGeometry(frame.width_jfield, frame.height_jfield);
        }
        int alpha = Math.min(255, Math.max(0, jprim!(int)(layer.gdObject.opacity)));
        if (alpha > 0) {
            int[] pixels;
            if (alpha == 255) {
                pixels = frame.pixels;
            } else {
                pixels = jnewArray!(int[])(cast(int) frame.pixels.length);
                for (int i = 0; i < cast(int) pixels.length; i++) {
                    int rgba = frame.pixels[i];
                    pixels[i] = ((((rgba >>> 24) * alpha) / 255) << 24) | (rgba & 0xffffff);
                }
            }
            graphics.drawRGB(pixels, 0, frame.width_jfield, x, y, frame.width_jfield, frame.height_jfield, true);
        }
        return true;
    }

    static final class Span : JObjectBase
    {
        int begin; alias begin_jfield = begin;
        int end; alias end_jfield = end;
        int style; alias style_jfield = style;
        int size; alias size_jfield = size;
        int color_jfield;
        int outline; alias outline_jfield = outline;
        int shadow; alias shadow_jfield = shadow;
        float spacing = 0; alias spacing_jfield = spacing;
        string family; alias family_jfield = family;
        

        this(GDRichText base)
        {
            this.size = base.size;
            this.color_jfield = base.color_jfield;
            this.outline = (base.outlineWidth > 0 ? base.outline : -1);
            this.shadow = (base.shadow ? base.shadowColor : -1);
            this.family = base.family;
        }
        

        this(GDSwtRichText.Span source)
        {
            this.style = source.style;
            this.size = source.size;
            this.family = source.family;
            this.color_jfield = source.color_jfield;
            this.spacing = source.spacing;
            this.outline = source.outline;
            this.shadow = source.shadow;
        }
        

        static int color(string value)
        {
            switch (jstring_toLowerCase(value, Locale.ROOT)) {
            case "red": {
                    return 0xff0000;
            }
            case "blue": {
                    return 0x0000ff;
            }
            case "green": {
                    return 0x008000;
            }
            case "yellow": {
                    return 0xffff00;
            }
            case "white": {
                    return 0xffffff;
            }
            case "black": {
                    return 0;
            }
            default: {
                    return GDRichText.rgb(value);
            }
            }
            return 0;
        }
        

        bool apply(string tag)
        {
            int equal = jstring_indexOf(tag, cast(wchar) '=');
            string token = (equal < 0 ? tag : jstring_substring(tag, 0, equal));
            string value = jstring_substring(tag, equal + 1);
            try {
                switch (token) {
                case "b": {
                        jop!"|"(this.style, Font.BOLD);
                        break;
                }
                case "i": {
                        jop!"|"(this.style, Font.ITALIC);
                        break;
                }
                case "color": {
                        this.color_jfield = GDSwtRichText.Span.color(value);
                        break;
                }
                case "outline": {
                        this.outline = GDSwtRichText.Span.color(value);
                        break;
                }
                case "shadow": {
                        this.shadow = GDSwtRichText.Span.color(value);
                        break;
                }
                case "font": {
                        this.family = (jstring_equalsIgnoreCase("times", value) ? "Serif" : value);
                        break;
                }
                case "size": {
                        this.size = Math.min(512, Math.max(1, Integer.parseInt(value)));
                        break;
                }
                case "spacing": {
                        this.spacing = jdiv(Float.parseFloat(value), Math.max(1, this.size));
                        break;
                }
                default: {
                        return false;
                }
                }
                return true;
            } catch (JIllegalArgumentException invalid) {
                return false;
            }
            return false;
        }
        

        void attribute(AttributedString text)
        {
            Font font = new Font(this.family, this.style, this.size);
            text.addAttribute(TextAttribute.FAMILY, jboxAny(font.getFamily()), this.begin, this.end);
            text.addAttribute(TextAttribute.SIZE, Float.valueOf(cast(float) (this.size)), this.begin, this.end);
            text.addAttribute(TextAttribute.FOREGROUND, new Color(this.color_jfield), this.begin, this.end);
            if (font.isBold()) {
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end);
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end);
            }
            if (this.spacing != 0.0f) {
                text.addAttribute(TextAttribute.TRACKING, Float.valueOf(this.spacing), this.begin, this.end);
            }
        }
    }

    static final class Line : JObjectBase
    {
        TextLayout layout; alias layout_jfield = layout;
        int start; alias start_jfield = start;
        int baseline; alias baseline_jfield = baseline;
        

        this(TextLayout layout, int start, int baseline)
        {
            this.layout_jfield = layout;
            this.start = start;
            this.baseline = baseline;
        }
    }

    static final class Frame : JObjectBase
    {
        private string source; alias source_jfield = source;
        private int signature; alias signature_jfield = signature;
        private int width; alias width_jfield = width;
        private int height; alias height_jfield = height;
        private int[] pixels; alias pixels_jfield = pixels;
        

        this(GDRichText style, string source, int signature)
        {
            this.source = source;
            this.signature = signature;
            ArrayList spans = new ArrayList();
            string plain = GDSwtRichText.parse(source, style, spans);
            style.drawnStyles = spans.size();
            AttributedString text = new AttributedString((jstring_isEmpty(plain) ? " " : plain));
            foreach (GDSwtRichText.Span span; jiterableOf!(GDSwtRichText.Span)(spans)) {
                span.attribute(text);
            }
            if (jstring_isEmpty(plain)) {
                text.addAttribute(TextAttribute.FONT, new Font(style.family, Font.PLAIN, style.size));
            }
            ArrayList lines = new ArrayList();
            LineBreakMeasurer measure = new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT);
            int top = 2;
            int widest = 1;
            int widthLimit = (style.wrap > 0 ? Math.min(style.wrap, 4096) : 4096);
            while (measure.getPosition() < jlength(plain) && top < 4096) {
                int first = measure.getPosition();
                if (jstring_charAt(plain, first) == cast(wchar) '\n') {
                    measure.setPosition(first + 1);
                    top += style.size;
                    continue;
                }
                int next = jstring_indexOf(plain, cast(wchar) '\n', first);
                TextLayout layout = measure.nextLayout(widthLimit, (next < 0 ? jlength(plain) : next), false);
                top += jdoubleToInt(Math.ceil(layout.getAscent()));
                lines.add(new GDSwtRichText.Line(layout, first, top));
                widest = Math.max(widest, jdoubleToInt(Math.ceil(layout.getAdvance())));
                top += jdoubleToInt(Math.ceil(layout.getDescent() + layout.getLeading()));
                if (next == measure.getPosition()) {
                    measure.setPosition(next + 1);
                }
            }
            style.drawnLines = lines.size();
            this.width_jfield = Math.min(4104, ((style.wrap > 0 ? widthLimit : widest)) + 8);
            this.height_jfield = Math.min(4104, top + 6);
            BufferedImage image = new BufferedImage(this.width_jfield, this.height_jfield, BufferedImage.TYPE_INT_ARGB);
            Graphics2D g = image.createGraphics();
            { bool jthrown0; void jfinally0() {
                g.dispose();
            }
            try {
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
                foreach (GDSwtRichText.Line line; jiterableOf!(GDSwtRichText.Line)(lines)) {
                    TextLayout layout = line.layout_jfield;
                    float spare = this.width_jfield - 8 - layout.getAdvance();
                    float x = 2 + ((jstring_equals("center", style.align_) ? spare / 2.0f : (jstring_equals("right", style.align_) ? spare : 0)));
                    AffineTransform position = AffineTransform.getTranslateInstance(x, line.baseline);
                    foreach (GDSwtRichText.Span span; jiterableOf!(GDSwtRichText.Span)(spans)) {
                        if (span.shadow < 0 && span.outline < 0) {
                            continue;
                        }
                        int start = Math.max(0, span.begin - line.start);
                        int end = Math.min(layout.getCharacterCount(), span.end - line.start);
                        if (start >= end) {
                            continue;
                        }
                        Shape glyphs = layout.getOutline(position);
                        Shape selection = position.createTransformedShape(layout.getLogicalHighlightShape(start, end));
                        g.setClip(selection);
                        if (span.shadow >= 0) {
                            int distance = (style.markup ? 2 : style.distance);
                            double angle = (style.markup ? Math.PI / 4.0 : Math.toRadians(style.direction));
                            AffineTransform shadow = AffineTransform.getTranslateInstance(cast(double) (distance) * Math.cos(angle), cast(double) (distance) * Math.sin(angle));
                            g.setColor(new Color(span.shadow));
                            g.fill(shadow.createTransformedShape(glyphs));
                        }
                        if (span.outline >= 0) {
                            g.setColor(new Color(span.outline));
                            g.setStroke(new BasicStroke(Math.max(1, style.outlineWidth) * 2.0f));
                            g.draw(glyphs);
                        }
                        g.setClip(null);
                    }
                    layout.draw(g, x, line.baseline);
                }
            } catch (Throwable jthrowable0) { jthrown0 = true; jfinally0(); throw jthrowable0; } finally { if (!jthrown0) { jfinally0(); } } }
            this.pixels = (jcast!(DataBufferInt)(image.getRaster().getDataBuffer())).getData();
        }
    }
}

