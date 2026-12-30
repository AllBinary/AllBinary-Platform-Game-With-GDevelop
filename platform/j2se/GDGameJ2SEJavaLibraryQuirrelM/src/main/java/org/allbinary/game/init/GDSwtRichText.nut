// Generated Code Do Not Modify
// package org.allbinary.game.init
#allow-switch-statement

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
::GDSwtRichText <- class(::GDRichText_Renderer) {
    static jclassname = "GDSwtRichText";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDSwtRichText"];
    cache = null;

    function initFields_GDSwtRichText() {
        this.cache = ::WeakHashMap().jinit_WeakHashMap_0();
    }

    function jinit_GDSwtRichText_0() {
        if (::GDSwtRichText.jclinitstate[0] != 3) ::jclinit(::GDSwtRichText);
        ::GDRichText_Renderer.jinit_GDRichText_Renderer_0.call(this);
        this.initFields_GDSwtRichText();
        return this;
    }
    function staticGet_CONTEXT() {
        if (::GDSwtRichText.jclinitstate[0] != 3) {
            ::jclinit(::GDSwtRichText);
            if (!("GDSwtRichText.CONTEXT" in ::jstatic)) {
                ::jstatic["GDSwtRichText.CONTEXT"] <- null;
                ::jstatic["GDSwtRichText.CONTEXT"] <- ::FontRenderContext().jinit_FontRenderContext_3(::AffineTransform().jinit_AffineTransform_0(), true, true);
            }
        }
        return ::jstatic["GDSwtRichText.CONTEXT"];
    }
    function staticSet_CONTEXT(value) {
        if (::GDSwtRichText.jclinitstate[0] != 3) ::jclinit(::GDSwtRichText);
        ::jstatic["GDSwtRichText.CONTEXT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDSwtRichText, ["CONTEXT"]);
    }
    

    function parse_3(source, base_, spans) {
        if (::GDSwtRichText.jclinitstate[0] != 3) ::jclinit(::GDSwtRichText);
        local stack = ::ArrayList().jinit_ArrayList_0();
        local plain = ::StringBuilder().jinit_StringBuilder_0();
        local current = ::GDSwtRichText_Span().jinit_GDSwtRichText_Span_1(base_);
        for (local i = 0; (i < ::jcall(source, "length_0")); i++) {
            local ch = ::jcall(source, "charAt_1", i);
            if ((base_.markup && (ch == '['))) {
                local end = ::jcall(source, "indexOf_2", ']', ::jint(i + 1));
                if ((end > i)) {
                    local tag = ::jcall(source, "substring_2", ::jint(i + 1), end);
                    local close = (::jcall(tag, "startsWith_1", "/") && !::jcall(stack, "isEmpty_0"));
                    local next = (close ? ::GDSwtRichText_Span().jinit_GDSwtRichText_Span_1(stack.get_1(::jint(stack.size_0() - 1))) : ::GDSwtRichText_Span().jinit_GDSwtRichText_Span_1(current));
                    if ((close || next.apply_1(tag))) {
                        current.end = ::jcall(plain, "length_0");
                        if ((current.end > current.begin)) {
                            spans.add_1(current);
                        }
                        if (close) {
                            stack.remove_1(::jint(stack.size_0() - 1));
                        } else {
                            stack.add_1(current);
                        }
                        current = next;
                        current.begin = ::jcall(plain, "length_0");
                        i = end;
                        continue;
                    }
                }
            }
            if ((ch != '\r')) {
                plain.append_1(::jcharstr((ch).tochar()));
            }
        }
        current.end = ::jcall(plain, "length_0");
        if ((current.end > current.begin)) {
            spans.add_1(current);
        }
        return ::jcall(plain, "toString_0");
    }
    

    function paint_5(style, graphics, layer, x, y) {
        local content = layer.Text_0();
        local signature = ::Objects.hash_11(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction);
        local frame = this.cache.get_1(style);
        if ((((frame == null) || (frame.signature != signature)) || !::jcall(frame.source, "equals_1", content))) {
            frame = ::GDSwtRichText_Frame().jinit_GDSwtRichText_Frame_3(style, content, signature);
            this.cache.put_2(style, frame);
            layer.setTextGeometry_2(frame.width, frame.height);
        }
        local alpha = ::Math.min_2(255, ::Math.max_2(0, ::jd2i(layer.gdObject.opacity)));
        if ((alpha > 0)) {
            local pixels = null;
            if ((alpha == 255)) {
                pixels = frame.pixels;
            } else {
                pixels = ::jnewarray(frame.pixels.len(), 0);
                for (local i = 0; (i < pixels.len()); i++) {
                    local rgba = frame.pixels[i];
                    pixels[i] = ((::jint((((::jint((::jint((rgba & 0xFFFFFFFF) >>> (24 & 31))) * alpha)) / 255)) << (24 & 31))) | ((rgba & 0xffffff)));
                }
            }
            graphics.drawRGB_8(pixels, 0, frame.width, x, y, frame.width, frame.height, true);
        }
        return true;
    }
}

::GDSwtRichText_Span <- class(::JObject) {
    static jclassname = "GDSwtRichText_Span";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    begin = 0;
    end = 0;
    style = 0;
    size = 0;
    color = 0;
    outline = 0;
    shadow = 0;
    spacing = 0.0;
    family = null;

    function initFields_GDSwtRichText_Span() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        // jquirrel overload: GDRichText
        function jinit_GDSwtRichText_Span_1_jo1(base_) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtRichText_Span();
            this.size = base_.size;
            this.color = base_.color;
            this.outline = ((base_.outlineWidth > 0) ? base_.outline : ::jint(-1));
            this.shadow = (base_.shadow ? base_.shadowColor : ::jint(-1));
            this.family = base_.family;
            return this;
        }
        

        // jquirrel overload: GDSwtRichText_Span
        function jinit_GDSwtRichText_Span_1_jo2(source) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtRichText_Span();
            this.style = source.style;
            this.size = source.size;
            this.family = source.family;
            this.color = source.color;
            this.spacing = source.spacing;
            this.outline = source.outline;
            this.shadow = source.shadow;
            return this;
        }

    // Quirrel: Java overloads of jinit_GDSwtRichText_Span_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GDSwtRichText_Span_1(jarg0) {
        if (::jquirreloverload([jarg0], "GDRichText")) return this.jinit_GDSwtRichText_Span_1_jo1(jarg0);
        return this.jinit_GDSwtRichText_Span_1_jo2(jarg0);
    }
        

        function color_1(value) {
            switch (::jcall(value, "toLowerCase_1", ::Locale.staticGet_ROOT())) {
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
                    return ::GDRichText.rgb_1(value);
            }
        }
        

        function apply_1(tag) {
            local equal = ::jcall(tag, "indexOf_1", '=');
            local token = ((equal < 0) ? tag : ::jcall(tag, "substring_2", 0, equal));
            local value = ::jcall(tag, "substring_1", ::jint(equal + 1));
            try {
                switch (token) {
                case "b":
                        this.style = (this.style | ::Font.staticGet_BOLD());
                        break;
                case "i":
                        this.style = (this.style | ::Font.staticGet_ITALIC());
                        break;
                case "color":
                        this.color = ::GDSwtRichText_Span.color_1(value);
                        break;
                case "outline":
                        this.outline = ::GDSwtRichText_Span.color_1(value);
                        break;
                case "shadow":
                        this.shadow = ::GDSwtRichText_Span.color_1(value);
                        break;
                case "font":
                        this.family = (::jcall("times", "equalsIgnoreCase_1", value) ? "Serif" : value);
                        break;
                case "size":
                        this.size = ::Math.min_2(512, ::Math.max_2(1, ::Integer.parseInt_1(value)));
                        break;
                case "spacing":
                        this.spacing = (::Float.parseFloat_1(value) / ::Math.max_2(1, this.size));
                        break;
                default:
                        return false;
                }
                return true;
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "IllegalArgumentException")) {
                    local invalid = jcaught0;
                return false;
                } else {
                    throw jcaught0;
                }
            }
        }
        

        function attribute_1(text) {
            local font = ::Font().jinit_Font_3(this.family, this.style, this.size);
            text.addAttribute_4(::TextAttribute.staticGet_FAMILY(), font.getFamily_0(), this.begin, this.end);
            text.addAttribute_4(::jinheritedstatic(::TextAttribute, "SIZE"), ::jtofloat(this.size), this.begin, this.end);
            text.addAttribute_4(::TextAttribute.staticGet_FOREGROUND(), ::Color().jinit_Color_1(this.color), this.begin, this.end);
            if (font.isBold_0()) {
                text.addAttribute_4(::TextAttribute.staticGet_WEIGHT(), ::TextAttribute.staticGet_WEIGHT_BOLD(), this.begin, this.end);
            }
            if (font.isItalic_0()) {
                text.addAttribute_4(::TextAttribute.staticGet_POSTURE(), ::TextAttribute.staticGet_POSTURE_OBLIQUE(), this.begin, this.end);
            }
            if ((this.spacing != 0.0)) {
                text.addAttribute_4(::TextAttribute.staticGet_TRACKING(), this.spacing, this.begin, this.end);
            }
        }
}

::GDSwtRichText_Line <- class(::JObject) {
    static jclassname = "GDSwtRichText_Line";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    layout = null;
    start = 0;
    baseline = 0;

    function initFields_GDSwtRichText_Line() {
            ;
            ;
            ;
    }
        

        function jinit_GDSwtRichText_Line_3(layout, start, baseline) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtRichText_Line();
            this.layout = layout;
            this.start = start;
            this.baseline = baseline;
            return this;
        }
}

::GDSwtRichText_Frame <- class(::JObject) {
    static jclassname = "GDSwtRichText_Frame";
    static jpackage = "org.allbinary.game.init";
    static jinterfaces = " ";
    source = null;
    signature = 0;
    width = 0;
    height = 0;
    pixels = null;

    function initFields_GDSwtRichText_Frame() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDSwtRichText_Frame_3(style, source, signature) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDSwtRichText_Frame();
            this.source = source;
            this.signature = signature;
            local spans = ::ArrayList().jinit_ArrayList_0();
            local plain = ::GDSwtRichText.parse_3(source, style, spans);
            style.drawnStyles = spans.size_0();
            local text = ::AttributedString().jinit_AttributedString_1((::jcall(plain, "isEmpty_0") ? " " : plain));
            foreach (span in ::jforeach(spans)) {
                span.attribute_1(text);
            }
            if (::jcall(plain, "isEmpty_0")) {
                text.addAttribute_2(::TextAttribute.staticGet_FONT(), ::Font().jinit_Font_3(style.family, ::Font.staticGet_PLAIN(), style.size));
            }
            local lines = ::ArrayList().jinit_ArrayList_0();
            local measure = ::LineBreakMeasurer().jinit_LineBreakMeasurer_2(text.getIterator_0(), ::GDSwtRichText.staticGet_CONTEXT());
            local top = 2;
            local widest = 1;
            local widthLimit = ((style.wrap > 0) ? ::Math.min_2(style.wrap, 4096) : 4096);
            while (((measure.getPosition_0() < ::jcall(plain, "length_0")) && (top < 4096))) {
                local first = measure.getPosition_0();
                if ((::jcall(plain, "charAt_1", first) == '\n')) {
                    measure.setPosition_1(::jint(first + 1));
                    top = ::jint(top + style.size);
                    continue;
                }
                local next = ::jcall(plain, "indexOf_2", '\n', first);
                local layout = measure.nextLayout_3(widthLimit, ((next < 0) ? ::jcall(plain, "length_0") : next), false);
                top = ::jint(top + ::jd2i(::Math.ceil_1(layout.getAscent_0())));
                lines.add_1(::GDSwtRichText_Line().jinit_GDSwtRichText_Line_3(layout, first, top));
                widest = ::Math.max_2(widest, ::jd2i(::Math.ceil_1(layout.getAdvance_0())));
                top = ::jint(top + ::jd2i(::Math.ceil_1((layout.getDescent_0() + layout.getLeading_0()))));
                if ((next == measure.getPosition_0())) {
                    measure.setPosition_1(::jint(next + 1));
                }
            }
            style.drawnLines = lines.size_0();
            this.width = ::Math.min_2(4104, ::jint((((style.wrap > 0) ? widthLimit : widest)) + 8));
            this.height = ::Math.min_2(4104, ::jint(top + 6));
            local image = ::BufferedImage().jinit_BufferedImage_3(this.width, this.height, ::BufferedImage.staticGet_TYPE_INT_ARGB());
            local g = image.createGraphics_0();
            local jthrown1 = null;
            try {
                try {
                g.setRenderingHint_2(::RenderingHints.staticGet_KEY_ANTIALIASING(), ::RenderingHints.staticGet_VALUE_ANTIALIAS_ON());
                g.setRenderingHint_2(::RenderingHints.staticGet_KEY_TEXT_ANTIALIASING(), ::RenderingHints.staticGet_VALUE_TEXT_ANTIALIAS_ON());
                foreach (line in ::jforeach(lines)) {
                    local layout = line.layout;
                    local spare = (::jint(this.width - 8) - layout.getAdvance_0());
                    local x = ::jtofloat(2.0 + ((::jcall("center", "equals_1", style.align) ? ::jtofloat((spare / (2.0).tofloat())) : (::jcall("right", "equals_1", style.align) ? spare : 0))));
                    local position = ::AffineTransform.getTranslateInstance_2(x, line.baseline);
                    foreach (span in ::jforeach(spans)) {
                        if (((span.shadow < 0) && (span.outline < 0))) {
                            continue;
                        }
                        local start = ::Math.max_2(0, (span.begin - line.start));
                        local end = ::Math.min_2(layout.getCharacterCount_0(), (span.end - line.start));
                        if ((start >= end)) {
                            continue;
                        }
                        local glyphs = layout.getOutline_1(position);
                        local selection = position.createTransformedShape_1(layout.getLogicalHighlightShape_2(start, end));
                        g.setClip_1(selection);
                        if ((span.shadow >= 0)) {
                            local distance = (style.markup ? 2 : style.distance);
                            local angle = (style.markup ? (::Math.staticGet_PI() / (4.0).tofloat()) : ::Math.toRadians_1(style.direction));
                            local shadow = ::AffineTransform.getTranslateInstance_2(((distance).tofloat() * ::Math.cos_1(angle)), ((distance).tofloat() * ::Math.sin_1(angle)));
                            g.setColor_1(::Color().jinit_Color_1(span.shadow));
                            g.fill_1(shadow.createTransformedShape_1(glyphs));
                        }
                        if ((span.outline >= 0)) {
                            g.setColor_1(::Color().jinit_Color_1(span.outline));
                            g.setStroke_1(::BasicStroke().jinit_BasicStroke_1((::Math.max_2(1, style.outlineWidth) * ::jtofloat(2.0))));
                            g.draw_1(glyphs);
                        }
                        g.setClip_1(null);
                    }
                    layout.draw_3(g, x, line.baseline);
                }
            } catch (jcaught1) {
                throw jcaught1;
            }
            } catch (jfinally1) {
                jthrown1 = jfinally1;
            }
                g.dispose_0();
            if (jthrown1 != null) throw jthrown1;
            this.pixels = (image.getRaster_0().getDataBuffer_0()).getData_0();
            return this;
        }
}


