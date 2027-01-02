// Generated Code Do Not Modify
// package org.allbinary.game.init

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
class GDSwtRichText : GDRichText_Renderer
{
    WeakHashMap@ cache_GDSwtRichText;

    // Java field initializers run after the super constructor
    void jfields_GDSwtRichText()
    {
    @this.cache_GDSwtRichText = WeakHashMap().jinit_WeakHashMap();
    }

    GDSwtRichText@ jinit_GDSwtRichText()
    {
        this.jinit_GDRichText_Renderer();
        this.jfields_GDSwtRichText();
        return this;
    }
    

    bool paint(GDRichText@ style, Graphics@ graphics, GDGameLayer@ layer, int x, int y)
    {
        string content = layer.Text();
        auto jo4 = style.family; auto jo5 = Integer::valueOf(style.size); auto jo6 = Integer::valueOf(style.color); auto jo7 = Integer::valueOf(style.wrap); auto jo8 = Boolean::valueOf(style.shadow); auto jo9 = Integer::valueOf(style.shadowColor); auto jo10 = Integer::valueOf(style.outline); auto jo11 = Integer::valueOf(style.outlineWidth); auto jo12 = Integer::valueOf(style.distance); int signature = Objects::hash(jo4, style.align, jo5, jo6, jo7, jo8, jo9, jo10, jo11, jo12, Double::valueOf(style.direction));
        GDSwtRichText_Frame@ frame = cast<GDSwtRichText_Frame>(this.cache_GDSwtRichText.get(style));
        if (frame is null || frame.signature_Frame != signature || !(frame.source_Frame == content)) {
            @frame = GDSwtRichText_Frame().jinit_GDSwtRichText_Frame(style, content, signature);
            this.cache_GDSwtRichText.put(style, frame);
            layer.setTextGeometry(frame.width_Frame, frame.height_Frame);
        }
        int alpha = Math::min(255, Math::max(0, int(jdoubleToInt(layer.gdObject.opacity))));
        if (alpha > 0) {
            int[]@ pixels;
            if (alpha == 255) {
                @pixels = frame.pixels_Frame;
            } else {
                @pixels = array<int>(int(frame.pixels_Frame.length()));
                for (int i = 0; i < int(pixels.length()); i++) {
                    int rgba = frame.pixels_Frame[i];
                    pixels[i] = ((((rgba >> 24) * alpha) / 255) << 24) | (rgba & int(0xffffff));
                }
            }
            graphics.drawRGB(pixels, 0, frame.width_Frame, x, y, frame.width_Frame, frame.height_Frame, true);
        }
        return true;
    }
}

namespace GDSwtRichText
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_CONTEXT = FontRenderContext().jinit_FontRenderContext(AffineTransform().jinit_AffineTransform(), true, true);
    }

    FontRenderContext@ jcell_CONTEXT;
    FontRenderContext@ get_CONTEXT() property { jclinit(); return jcell_CONTEXT; }
    void set_CONTEXT(FontRenderContext@ value) property { jclinit(); @jcell_CONTEXT = value; }
    

    string parse(string source, GDRichText@ base, ArrayList@ spans)
    {
        ArrayList@ stack = ArrayList().jinit_ArrayList();
        StringBuilder@ plain = StringBuilder().jinit_StringBuilder();
        GDSwtRichText_Span@ current = GDSwtRichText_Span().jinit_GDSwtRichText_Span(base);
        for (int i = 0; i < int(source.length()); i++) {
            uint16 ch = String::charAt(source, i);
            if (base.markup && ch == uint16('[')) {
                int end = String::indexOf(source, uint16(']'), i + 1);
                if (end > i) {
                    string tag = String::substring(source, i + 1, end);
                    bool close = String::startsWith(tag, "/") && !stack.isEmpty();
                    GDSwtRichText_Span@ next = (close ? GDSwtRichText_Span().jinit_GDSwtRichText_Span(cast<GDSwtRichText_Span>(stack.get(stack.size() - 1))) : GDSwtRichText_Span().jinit_GDSwtRichText_Span(current));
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
                        @current = next;
                        current.begin = plain.length();
                        i = end;
                        continue;
                    }
                }
            }
            if (ch != uint16('\r')) {
                plain.append(ch);
            }
        }
        current.end = plain.length();
        if (current.end > current.begin) {
            spans.add(current);
        }
        return plain.toString();
    }
}

class GDSwtRichText_Span : JObjectBase
{
    int begin;
    int end;
    int style;
    int size;
    int color;
    int outline;
    int shadow;
    float spacing;
    string family;
        

        GDSwtRichText_Span@ jinit_GDSwtRichText_Span(GDRichText@ base)
        {
            this.size = base.size;
            this.color = base.color;
            this.outline = (base.outlineWidth > 0 ? base.outline : -1);
            this.shadow = (base.shadow ? base.shadowColor : -1);
            this.family = base.family;
            return this;
        }
        

        GDSwtRichText_Span@ jinit_GDSwtRichText_Span(GDSwtRichText_Span@ source)
        {
            this.style = source.style;
            this.size = source.size;
            this.family = source.family;
            this.color = source.color;
            this.spacing = source.spacing;
            this.outline = source.outline;
            this.shadow = source.shadow;
            return this;
        }
        

        bool apply(string tag)
        {
            int equal = String::indexOf(tag, uint16('='));
            string token = (equal < 0 ? tag : String::substring(tag, 0, equal));
            string value = String::substring(tag, equal + 1);
            try {
                { string jswitch1 = token; int jcase1 = -1;
                switch (int(jswitch1.length())) {
                case 1: if (jswitch1 == "b") { jcase1 = 0; } else if (jswitch1 == "i") { jcase1 = 1; } break;
                case 5: if (jswitch1 == "color") { jcase1 = 2; } break;
                case 7: if (jswitch1 == "outline") { jcase1 = 3; } else if (jswitch1 == "spacing") { jcase1 = 7; } break;
                case 6: if (jswitch1 == "shadow") { jcase1 = 4; } break;
                case 4: if (jswitch1 == "font") { jcase1 = 5; } else if (jswitch1 == "size") { jcase1 = 6; } break; }
                switch (jcase1) {
                case 0:
                        this.style |= Font::BOLD;
                        break;
                case 1:
                        this.style |= Font::ITALIC;
                        break;
                case 2:
                        this.color = GDSwtRichText_Span::color(value);
                        break;
                case 3:
                        this.outline = GDSwtRichText_Span::color(value);
                        break;
                case 4:
                        this.shadow = GDSwtRichText_Span::color(value);
                        break;
                case 5:
                        this.family = (String::equalsIgnoreCase("times", value) ? "Serif" : value);
                        break;
                case 6:
                        this.size = Math::min(512, Math::max(1, Integer::parseInt(value)));
                        break;
                case 7:
                        this.spacing = Float::parseFloat(value) / Math::max(1, this.size);
                        break;
                default:
                        return false;
                } }
                return true;
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<IllegalArgumentException>(jex0) !is null) {
                    IllegalArgumentException@ invalid = cast<IllegalArgumentException>(jex0);
                return false;
                }
                else { jthrow(jex0); }
            }
            return false;
        }
        

        void attribute(AttributedString@ text)
        {
            Font@ font = Font().jinit_Font(this.family, this.style, this.size);
            text.addAttribute(TextAttribute::FAMILY, jbox(font.getFamily()), this.begin, this.end);
            text.addAttribute(TextAttribute::SIZE, Float::valueOf(float(this.size)), this.begin, this.end);
            auto jo1 = Color().jinit_Color(this.color); text.addAttribute(TextAttribute::FOREGROUND, jo1, this.begin, this.end);
            if (font.isBold()) {
                text.addAttribute(TextAttribute::WEIGHT, TextAttribute::WEIGHT_BOLD, this.begin, this.end);
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute::POSTURE, TextAttribute::POSTURE_OBLIQUE, this.begin, this.end);
            }
            if (this.spacing != 0.0f) {
                text.addAttribute(TextAttribute::TRACKING, Float::valueOf(this.spacing), this.begin, this.end);
            }
        }
}

namespace GDSwtRichText_Span
{
        

        int color(string value)
        {
            { string jswitch0 = String::toLowerCase(value, Locale::ROOT); int jcase0 = -1;
            switch (int(jswitch0.length())) {
            case 3: if (jswitch0 == "red") { jcase0 = 0; } break;
            case 4: if (jswitch0 == "blue") { jcase0 = 1; } break;
            case 5: if (jswitch0 == "green") { jcase0 = 2; } else if (jswitch0 == "white") { jcase0 = 4; } else if (jswitch0 == "black") { jcase0 = 5; } break;
            case 6: if (jswitch0 == "yellow") { jcase0 = 3; } break; }
            switch (jcase0) {
            case 0:
                    return int(0xff0000);
            case 1:
                    return int(0x0000ff);
            case 2:
                    return int(0x008000);
            case 3:
                    return int(0xffff00);
            case 4:
                    return int(0xffffff);
            case 5:
                    return 0;
            default:
                    return GDRichText::rgb(value);
            } }
            return 0;
        }
}

class GDSwtRichText_Line : JObjectBase
{
    TextLayout@ layout;
    int start;
    int baseline;
        

        GDSwtRichText_Line@ jinit_GDSwtRichText_Line(TextLayout@ layout, int start, int baseline)
        {
            @this.layout = layout;
            this.start = start;
            this.baseline = baseline;
            return this;
        }
}

class GDSwtRichText_Frame : JObjectBase
{
    string source_Frame;
    int signature_Frame;
    int width_Frame;
    int height_Frame;
    int[]@ pixels_Frame;
        

        GDSwtRichText_Frame@ jinit_GDSwtRichText_Frame(GDRichText@ style, string source, int signature)
        {
            this.source_Frame = source;
            this.signature_Frame = signature;
            ArrayList@ spans = ArrayList().jinit_ArrayList();
            string plain = GDSwtRichText::parse(source, style, spans);
            style.drawnStyles = spans.size();
            AttributedString@ text = AttributedString().jinit_AttributedString((plain.isEmpty() ? " " : plain));
            { Iterator@ jeach0 = spans.iterator(); while (jeach0.hasNext()) {
                GDSwtRichText_Span@ span = cast<GDSwtRichText_Span>(jeach0.next());
                span.attribute(text);
            } }
            if (plain.isEmpty()) {
                text.addAttribute(TextAttribute::FONT, Font().jinit_Font(style.family, Font::PLAIN, style.size));
            }
            ArrayList@ lines = ArrayList().jinit_ArrayList();
            LineBreakMeasurer@ measure = LineBreakMeasurer().jinit_LineBreakMeasurer(text.getIterator(), GDSwtRichText::CONTEXT);
            int top = 2;
            int widest = 1;
            int widthLimit = (style.wrap > 0 ? Math::min(style.wrap, 4096) : 4096);
            while (measure.getPosition() < int(plain.length()) && top < 4096) {
                int first = measure.getPosition();
                if (String::charAt(plain, first) == uint16('\n')) {
                    measure.setPosition(first + 1);
                    top += style.size;
                    continue;
                }
                int next = String::indexOf(plain, uint16('\n'), first);
                TextLayout@ layout = measure.nextLayout(widthLimit, (next < 0 ? int(plain.length()) : next), false);
                top += int(jdoubleToInt(Math::ceil(layout.getAscent())));
                lines.add(GDSwtRichText_Line().jinit_GDSwtRichText_Line(layout, first, top));
                widest = Math::max(widest, int(jdoubleToInt(Math::ceil(layout.getAdvance()))));
                top += int(jdoubleToInt(Math::ceil(layout.getDescent() + layout.getLeading())));
                if (next == measure.getPosition()) {
                    measure.setPosition(next + 1);
                }
            }
            style.drawnLines = lines.size();
            this.width_Frame = Math::min(4104, ((style.wrap > 0 ? widthLimit : widest)) + 8);
            this.height_Frame = Math::min(4104, top + 6);
            BufferedImage@ image = BufferedImage().jinit_BufferedImage(this.width_Frame, this.height_Frame, BufferedImage::TYPE_INT_ARGB);
            Graphics2D@ g = image.createGraphics();
            {
                Throwable@ jfinally1;
                try {
                g.setRenderingHint(RenderingHints::KEY_ANTIALIASING, RenderingHints::VALUE_ANTIALIAS_ON);
                g.setRenderingHint(RenderingHints::KEY_TEXT_ANTIALIASING, RenderingHints::VALUE_TEXT_ANTIALIAS_ON);
                { Iterator@ jeach1 = lines.iterator(); while (jeach1.hasNext()) {
                    GDSwtRichText_Line@ line = cast<GDSwtRichText_Line>(jeach1.next());
                    TextLayout@ layout = line.layout;
                    float spare = this.width_Frame - 8 - layout.getAdvance();
                    float x = 2 + ((("center" == style.align) ? spare / 2.0f : (("right" == style.align) ? spare : 0)));
                    AffineTransform@ position = AffineTransform::getTranslateInstance(x, line.baseline);
                    { Iterator@ jeach2 = spans.iterator(); while (jeach2.hasNext()) {
                        GDSwtRichText_Span@ span = cast<GDSwtRichText_Span>(jeach2.next());
                        if (span.shadow < 0 && span.outline < 0) {
                            continue;
                        }
                        int start = Math::max(0, span.begin - line.start);
                        auto jo2 = layout.getCharacterCount(); int end = Math::min(jo2, span.end - line.start);
                        if (start >= end) {
                            continue;
                        }
                        Shape@ glyphs = layout.getOutline(position);
                        Shape@ selection = position.createTransformedShape(layout.getLogicalHighlightShape(start, end));
                        g.setClip(selection);
                        if (span.shadow >= 0) {
                            int distance = (style.markup ? 2 : style.distance);
                            double angle = (style.markup ? Math::PI / 4.0 : Math::toRadians(style.direction));
                            auto jo3 = double(distance) * Math::cos(angle); AffineTransform@ shadow = AffineTransform::getTranslateInstance(jo3, double(distance) * Math::sin(angle));
                            g.setColor(Color().jinit_Color(span.shadow));
                            g.fill(shadow.createTransformedShape(glyphs));
                        }
                        if (span.outline >= 0) {
                            g.setColor(Color().jinit_Color(span.outline));
                            g.setStroke(BasicStroke().jinit_BasicStroke(Math::max(1, style.outlineWidth) * 2.0f));
                            g.draw(glyphs);
                        }
                        g.setClip(null);
                    } }
                    layout.draw(g, x, line.baseline);
                } }
                } catch {
                    @jfinally1 = jcatch();
                }
                g.dispose();
                if (jfinally1 !is null) { jthrow(jfinally1); }
            }
            @this.pixels_Frame = (cast<DataBufferInt>(image.getRaster().getDataBuffer())).getData();
            return this;
        }
}

