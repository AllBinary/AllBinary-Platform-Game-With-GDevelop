// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Text properties used by BBText and label-effect events. 
::GDRichText <- class(::JObject) {
    static jclassname = "GDRichText";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRichText"];
    markup = false;
    family = null;
    align = null;
    size = 0;
    fontScale = 0.0;
    fontPixels = 0.0;
    naturalWrap = 0.0;
    wrap = 0;
    color = 0;
    outline = 0;
    outlineWidth = 0;
    shadow = false;
    shadowColor = 0;
    distance = 0;
    direction = 0.0;
    drawnLines = 0;
    drawnStyles = 0;

    function initFields_GDRichText() {
        ;
        this.family = "Arial";
        this.align = "left";
        this.size = 24;
        this.fontScale = 1.0;
        this.fontPixels = 24.0;
        ;
        ;
        this.color = 0xffffff;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }

    function jinit_GDRichText_0() {
        if (::GDRichText.jclinitstate[0] != 3) ::jclinit(::GDRichText);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRichText();
        return this;
    }
    function staticGet_NONE() {
        if (::GDRichText.jclinitstate[0] != 3) {
            ::jclinit(::GDRichText);
            if (!("GDRichText.NONE" in ::jstatic)) {
                ::jstatic["GDRichText.NONE"] <- null;
                ::jstatic["GDRichText.NONE"] <- ::GDRichText().jinit_GDRichText_0();
            }
        }
        return ::jstatic["GDRichText.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDRichText.jclinitstate[0] != 3) ::jclinit(::GDRichText);
        ::jstatic["GDRichText.NONE"] <- value;
        return value;
    };
    function staticGet_renderer() {
        if (::GDRichText.jclinitstate[0] != 3) {
            ::jclinit(::GDRichText);
            if (!("GDRichText.renderer" in ::jstatic)) {
                ::jstatic["GDRichText.renderer"] <- null;
                ::jstatic["GDRichText.renderer"] <- ::GDRichText_Renderer().jinit_GDRichText_Renderer_0();
            }
        }
        return ::jstatic["GDRichText.renderer"];
    }
    function staticSet_renderer(value) {
        if (::GDRichText.jclinitstate[0] != 3) ::jclinit(::GDRichText);
        ::jstatic["GDRichText.renderer"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRichText, ["NONE", "renderer"]);
    }
    

    function install_1(renderer) {
        if (::GDRichText.jclinitstate[0] != 3) ::jclinit(::GDRichText);
        ::GDRichText.staticSet_renderer(renderer);
    }
    

    function refreshDimensions_0() {
        this.size = ::Math.max_2(1, ::jint(::Math.round_1((this.fontPixels * this.fontScale))));
        this.wrap = ::Math.max_2(0, ::jint(::Math.round_1((this.naturalWrap * this.fontScale))));
    }
    

    function configure_5(font, alignment, fontSize, color, width) {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = (fontSize).tofloat();
        this.naturalWrap = (width).tofloat();
        this.color = color;
        this.wrap = width;
    }
    

    function configureOutlined_6(alignment, fontSize, color, width, strokeColor, strokeWidth) {
        this.configure_5(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = ::GDRichText.rgb_1(strokeColor);
        this.outlineWidth = strokeWidth;
    }
    

    function rgb_1(value) {
        if (::GDRichText.jclinitstate[0] != 3) ::jclinit(::GDRichText);
        if (::jcall(value, "startsWith_1", "#")) {
            return ::Integer.parseInt_2(::jcall(value, "substring_1", 1), 16);
        }
        local first = ::jcall(value, "indexOf_1", ';');
        local last = ::jcall(value, "lastIndexOf_1", ';');
        if (((first <= 0) || (first == last))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(value);
        }
        return ((((::Integer.parseInt_1(::jcall(value, "substring_2", 0, first)) << 16)) | ((::Integer.parseInt_1(::jcall(value, "substring_2", ::jint(first + 1), last)) << 8))) | ::Integer.parseInt_1(::jcall(value, "substring_1", ::jint(last + 1))));
    }
    

    function paint_4(graphics, layer, x, y) {
        return ::GDRichText.staticGet_renderer().paint_5(this, graphics, layer, x, y);
    }
}

::GDRichText_Renderer <- class(::JObject) {
    static jclassname = "GDRichText_Renderer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_GDRichText_Renderer() {
    }

    function jinit_GDRichText_Renderer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRichText_Renderer();
        return this;
    }
        

        function paint_5(style, graphics, layer, x, y) {
            return false;
        }
}


