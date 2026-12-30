// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
::GDRecolorizer <- class(::JObject) {
    static jclassname = "GDRecolorizer";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRecolorizer"];
    rules = null;
    sources = null;
    rendered = null;

    function initFields_GDRecolorizer() {
        ;
        ;
        this.rendered = ::HashMap().jinit_HashMap_0();
    }
    function staticGet_EMPTY() {
        if (::GDRecolorizer.jclinitstate[0] != 3) {
            ::jclinit(::GDRecolorizer);
            if (!("GDRecolorizer.EMPTY" in ::jstatic)) {
                ::jstatic["GDRecolorizer.EMPTY"] <- null;
                ::jstatic["GDRecolorizer.EMPTY"] <- ::GDRecolorizer().jinit_GDRecolorizer_0();
            }
        }
        return ::jstatic["GDRecolorizer.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDRecolorizer.jclinitstate[0] != 3) ::jclinit(::GDRecolorizer);
        ::jstatic["GDRecolorizer.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRecolorizer, ["EMPTY"]);
    }
    

    function jinit_GDRecolorizer_0() {
        if (::GDRecolorizer.jclinitstate[0] != 3) ::jclinit(::GDRecolorizer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRecolorizer();
        this.rules = ::jnewarray(0, null);
        this.sources = ::jnewarray2(0, 0, null);
        return this;
    }
    

    function jinit_GDRecolorizer_3(previous, sources, rule) {
        if (::GDRecolorizer.jclinitstate[0] != 3) ::jclinit(::GDRecolorizer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRecolorizer();
        this.sources = sources;
        this.rules = ::jnewarray(::jint(previous.rules.len() + 1), null);
        ::System.arraycopy_5(previous.rules, 0, this.rules, 0, previous.rules.len());
        this.rules[previous.rules.len()] = rule;
        return this;
    }
    

    function apply_2(pixels, rules) {
        if (::GDRecolorizer.jclinitstate[0] != 3) ::jclinit(::GDRecolorizer);
        local pixel = ::GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl_1(0);
        for (local i = 0; (i < pixels.len()); i++) {
            local color = pixels[i];
            if (((::jint((color & 0xFFFFFFFF) >>> (24 & 31))) == 0)) {
                continue;
            }
            pixel.set_1(color);
            for (local j = ::jint(rules.len() - 1); (j >= 0); j--) {
                if (rules[j].matches_1(pixel)) {
                    pixels[i] = (((color & ::jint(0xff000000))) | rules[j].rgb_1(pixel));
                    break;
                }
            }
        }
    }
    

    function frame_2(animation, frame) {
        local frames = this.sources[::Math.max_2(0, ::Math.min_2(animation, ::jint(this.sources.len() - 1)))];
        local source = frames[::Math.floorMod_2(frame, frames.len())];
        if (!this.rendered.containsKey_1(source)) {
            local image = source.getSource_0();
            local width = image.getWidth_0();
            local height = image.getHeight_0();
            local pixels = ::jnewarray(::jint(width * height), 0);
            image.getRGB_7(pixels, 0, width, 0, 0, width, height);
            ::GDRecolorizer.apply_2(pixels, this.rules);
            local mapped = ::GDWorldImage().jinit_GDWorldImage_1(image);
            mapped.setFrame_1(pixels);
            this.rendered.put_2(source, mapped);
        }
        return this.rendered.get_1(source);
    }
}

::GDRecolorizer_Hsl <- class(::JObject) {
    static jclassname = "GDRecolorizer_Hsl";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    hue = 0.0;
    saturation = 0.0;
    lightness = 0.0;

    function initFields_GDRecolorizer_Hsl() {
            ;
            ;
            ;
    }
        

        function jinit_GDRecolorizer_Hsl_1(color) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDRecolorizer_Hsl();
            this.set_1(color);
            return this;
        }
        

        function set_1(color) {
            local r = ((((((color >> (16 & 31)) & 255))).tofloat()).tofloat() / 255.0);
            local g = ((((((color >> (8 & 31)) & 255))).tofloat()).tofloat() / 255.0);
            local b = (((((color & 255))).tofloat()).tofloat() / 255.0);
            local high = ::Math.max_2(r, ::Math.max_2(g, b));
            local low = ::Math.min_2(r, ::Math.min_2(g, b));
            local range = (high - low);
            this.lightness = (((high + low)) / (2.0).tofloat());
            if ((range == 0.0)) {
                this.hue = 0.0;
                this.saturation = 0.0;
            } else {
                this.saturation = ::jfdiv(range, (((this.lightness > 0.5) ? ((2.0 - high) - low) : (high + low))));
                if ((high == r)) {
                    this.hue = ((range != 0 ? ((g - b)) / range : ::jfdiv(((g - b)), range)) + ((((g < b) ? 6 : 0))).tofloat());
                } else if ((high == g)) {
                    this.hue = ((range != 0 ? ((b - r)) / range : ::jfdiv(((b - r)), range)) + 2.0);
                } else {
                    this.hue = ((range != 0 ? ((r - g)) / range : ::jfdiv(((r - g)), range)) + 4.0);
                }
                this.hue = (this.hue / (6.0).tofloat());
            }
        }
}

::GDRecolorizer_Rule <- class(::JObject) {
    static jclassname = "GDRecolorizer_Rule";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    from = null;
    to = null;
    hueScope = 0.0;
    saturationScope = 0.0;
    lightnessScope = 0.0;

    function initFields_GDRecolorizer_Rule() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDRecolorizer_Rule_5(from, to, hue, saturation, lightness) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDRecolorizer_Rule();
            this.from = ::GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl_1(from);
            this.to = ::GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl_1(to);
            this.hueScope = ::Math.max_2(0, (hue / (360.0).tofloat()));
            this.saturationScope = ::Math.max_2(0, (saturation / (100.0).tofloat()));
            this.lightnessScope = ::Math.max_2(0, (lightness / (100.0).tofloat()));
            return this;
        }
        

        function clamp_1(value) {
            return ::Math.max_2(0, ::Math.min_2(1, value));
        }
        

        function wrap_1(value) {
            return (value - ::Math.floor_1(value));
        }
        

        function matches_1(pixel) {
            local difference = (::GDRecolorizer_Rule.wrap_1(((pixel.hue - this.from.hue) + 0.5)) - 0.5);
            return (((((this.hueScope >= 0.5) || (::Math.abs_1(difference) <= this.hueScope))) && (::Math.abs_1((pixel.saturation - this.from.saturation)) <= this.saturationScope)) && (::Math.abs_1((pixel.lightness - this.from.lightness)) <= this.lightnessScope));
        }
        

        function rgb_1(pixel) {
            local hue = (360 * (((pixel.saturation == 0) ? this.to.hue : ::GDRecolorizer_Rule.wrap_1(((pixel.hue - this.from.hue) + this.to.hue)))));
            local saturation = ((pixel.lightness > 0.999) ? this.to.saturation : ::GDRecolorizer_Rule.clamp_1(((pixel.saturation + this.to.saturation) - this.from.saturation)));
            local lightness = ::GDRecolorizer_Rule.clamp_1(((pixel.lightness + this.to.lightness) - this.from.lightness));
            return ((::jint(::GDInstructionOperands.channel_4(hue, saturation, lightness, 0) << (16 & 31)) | ::jint(::GDInstructionOperands.channel_4(hue, saturation, lightness, 8) << (8 & 31))) | ::GDInstructionOperands.channel_4(hue, saturation, lightness, 4));
        }
}


