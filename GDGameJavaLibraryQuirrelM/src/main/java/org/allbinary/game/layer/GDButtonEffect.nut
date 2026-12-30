// Generated Code Do Not Modify
// package org.allbinary.game.layer

// State transitions for built-in sprite button effects with a single idle frame. 
::GDButtonEffect <- class(::JObject) {
    static jclassname = "GDButtonEffect";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDButtonEffect"];
    mode = null;
    state = null;
    target = null;
    easing = null;
    start = 0;
    duration = 0;
    from = 0.0;
    to = 0.0;
    value = 0.0;
    color = 0;
    fromColor = 0;
    toColor = 0;
    source = null;
    output = null;
    width = 0;
    height = 0;
    drawWidth = 0;
    drawHeight = 0;
    thickness = 0;
    edge = 0;
    outlined = false;
    outline = null;

    function initFields_GDButtonEffect() {
        this.mode = "";
        this.state = "";
        this.target = "";
        this.easing = "";
        ;
        ;
        ;
        ;
        ;
        this.color = 0xffffff;
        ;
        ;
        this.source = ::jnewarray(0, 0);
        this.output = ::jnewarray(0, 0);
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.outline = ::jnewarray(0, 0);
    }
    function staticGet_EMPTY() {
        if (::GDButtonEffect.jclinitstate[0] != 3) {
            ::jclinit(::GDButtonEffect);
            if (!("GDButtonEffect.EMPTY" in ::jstatic)) {
                ::jstatic["GDButtonEffect.EMPTY"] <- null;
                ::jstatic["GDButtonEffect.EMPTY"] <- ::GDButtonEffect().jinit_GDButtonEffect_0();
            }
        }
        return ::jstatic["GDButtonEffect.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDButtonEffect.jclinitstate[0] != 3) ::jclinit(::GDButtonEffect);
        ::jstatic["GDButtonEffect.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDButtonEffect, ["EMPTY"]);
    }
    

    function jinit_GDButtonEffect_0() {
        if (::GDButtonEffect.jclinitstate[0] != 3) ::jclinit(::GDButtonEffect);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDButtonEffect();
        return this;
    }
    

    function jinit_GDButtonEffect_4(mode, asset, thickness, outline) {
        if (::GDButtonEffect.jclinitstate[0] != 3) ::jclinit(::GDButtonEffect);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDButtonEffect();
        this.mode = mode;
        this.thickness = thickness;
        if (!::jcall(outline, "isEmpty_0")) {
            this.edge = ::GDRichText.rgb_1(outline);
        }
        if ((::jcall(mode, "endsWith_1", "ButtonAnimationName") || ::jcall(mode, "endsWith_1", "ButtonAngleTween"))) {
            return this;
        }
        local image = ::GDWorldImage.load_1(asset);
        this.width = image.getWidth_0();
        this.height = image.getHeight_0();
        this.source = ::jnewarray(::jint(this.width * this.height), 0);
        image.getRGB_7(this.source, 0, this.width, 0, 0, this.width, this.height);
        return this;
    }
    

    function target_0() {
        return this.target;
    }
    

    function value_0() {
        return this.value;
    }
    

    function color_0() {
        return this.color;
    }
    

    function ease_1(t) {
        if (::jcall("easeOutQuad", "equals_1", this.easing)) {
            return (t * ((2.0 - t)));
        }
        if (::jcall("easeInOutQuad", "equals_1", this.easing)) {
            return ((t < 0.5) ? ((2.0 * t) * t) : (1.0 - ((2.0 * ((1.0 - t))) * ((1.0 - t)))));
        }
        if (::jcall("easeOutBounce", "equals_1", this.easing)) {
            if ((t < ((1.0).tofloat() / 2.75))) {
                return ((7.5625 * t) * t);
            }
            local shift = ((t < ((2.0).tofloat() / 2.75)) ? 1.5 : ((t < (2.5 / 2.75)) ? 2.25 : 2.625));
            local bump = (t - (shift / 2.75));
            return (((7.5625 * bump) * bump) + (((shift == 1.5) ? 0.75 : ((shift == 2.25) ? 0.9375 : 0.984375))));
        }
        return t;
    }
    

    function update_6(layer, next, requested, now, easing, millis) {
        local changed = !::jcall(next, "equals_1", this.state);
        if (changed) {
            this.duration = (::jcall(this.state, "isEmpty_0") ? 0 : millis);
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.target = requested;
            if (::jcall(this.mode, "endsWith_1", "ButtonAnimationName")) {
                if ((!::jcall(requested, "isEmpty_0") && layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1(requested)))) {
                    layer.resetAnimation_0();
                }
                return;
            }
            if (::jcall(this.mode, "endsWith_1", "ButtonColorTintTween")) {
                this.fromColor = this.color;
                this.toColor = ::GDRichText.rgb_1(requested);
            } else if (!::jcall(this.mode, "endsWith_1", "ButtonObjectEffects")) {
                this.from = this.value;
                this.to = ::Double.parseDouble_1(requested);
            }
        } else if ((this.duration == 0)) {
            return;
        }
        local elapsed = ::Math.max_2(0, (now - this.start));
        if ((elapsed >= this.duration)) {
            this.duration = 0;
        }
        local progress = ((this.duration == 0) ? 1 : this.ease_1(::jfdiv((elapsed).tofloat(), ((this.duration).tofloat()).tofloat())));
        this.value = (this.from + (((this.to - this.from)) * progress));
        if (::jcall(this.mode, "endsWith_1", "ButtonAngleTween")) {
            layer.gdObject.setAngle_2(::jshort(::Math.round_1(this.value)), layer);
            return;
        }
        if (::jcall(this.mode, "endsWith_1", "ButtonScaleTween")) {
            layer.gdObject.scaleX = ::jtofloat(this.value);
            layer.gdObject.scaleY = ::jtofloat(this.value);
        }
        if (::jcall(this.mode, "endsWith_1", "ButtonColorTintTween")) {
            this.color = 0;
            for (local shift = 0; (shift <= 16); shift += (shift <= 2147483639 ? 8 : 8 - 4294967296)) {
                local a = ((::jint((this.fromColor & 0xFFFFFFFF) >>> (shift & 31))) & 255);
                local b = ((::jint((this.toColor & 0xFFFFFFFF) >>> (shift & 31))) & 255);
                this.color = (this.color | ::jint(::jint(::Math.round_1(((a).tofloat() + (((::jint(b - a))).tofloat() * progress)))) << (shift & 31)));
            }
        }
        this.rasterize_1(layer);
    }
    

    function rasterize_1(layer) {
        if ((this.source.len() == 0)) {
            return;
        }
        local scale = ::jcall(this.mode, "endsWith_1", "ButtonScaleTween");
        this.drawWidth = ::Math.max_2(1, (scale ? ::jint(::Math.round_1(((this.width).tofloat() * this.value))) : layer.gdObject.width));
        this.drawHeight = ::Math.max_2(1, (scale ? ::jint(::Math.round_1(((this.height).tofloat() * this.value))) : layer.gdObject.height));
        local count = ::jint(this.drawWidth * this.drawHeight);
        if ((this.output.len() < count)) {
            this.output = ::jnewarray(count, 0);
        }
        local grey = ::jcall("BlackAndWhite", "equals_1", this.target);
        local brightness = (::jcall(this.mode, "endsWith_1", "ButtonObjectEffectTween") ? this.value : 1);
        local red = ((((((this.color >> (16 & 31)) & 255))).tofloat() * brightness) / (255.0).tofloat());
        local green = ((((((this.color >> (8 & 31)) & 255))).tofloat() * brightness) / (255.0).tofloat());
        local blue = (((((this.color & 255))).tofloat() * brightness) / (255.0).tofloat());
        for (local y = 0; (y < this.drawHeight); y++) {
            local row = ::jint((::jint(::jint(y * this.height) / this.drawHeight)) * this.width);
            for (local x = 0; (x < this.drawWidth); x++) {
                local px = this.source[::jint(row + ::jint(::jint(x * this.width) / this.drawWidth))];
                local r = ::Math.min_2(255, ::jd2i(((((((px >> (16 & 31)) & 255))).tofloat() * red))));
                local g = ::Math.min_2(255, ::jd2i(((((((px >> (8 & 31)) & 255))).tofloat() * green))));
                local b = ::Math.min_2(255, ::jd2i((((((px & 255))).tofloat() * blue))));
                local rgb = (grey ? ::jint((((::jint(::jint(::jint(r * 299) + ::jint(g * 587)) + ::jint(b * 114))) / 1000)) * 0x010101) : ((::jint(r << (16 & 31)) | ::jint(g << (8 & 31))) | b));
                { let jix1 = ::jint(::jint(y * this.drawWidth) + x); this.output[jix1] = (((px & ::jint(0xff000000))) | rgb) };
            }
        }
        this.outlined = ::jcall("Outline", "equals_1", this.target);
        if (this.outlined) {
            if ((this.outline.len() != count)) {
                this.outline = ::jnewarray(count, 0);
            }
            for (local i = 0; (i < count); i++) {
                this.outline[i] = (((this.output[i] & ::jint(0xff000000))) | this.edge);
            }
        }
    }
    

    function paint_3(graphics, x, y) {
        if ((this.output.len() == 0)) {
            return false;
        }
        if (this.outlined) {
            for (local step = 0; (step < 16); step++) {
                local dx = ::jint(::Math.round_1(((this.thickness).tofloat() * ::Math.cos_1((((step).tofloat() * ::Math.staticGet_PI()) / (8.0).tofloat())))));
                local dy = ::jint(::Math.round_1(((this.thickness).tofloat() * ::Math.sin_1((((step).tofloat() * ::Math.staticGet_PI()) / (8.0).tofloat())))));
                graphics.drawRGB_8(this.outline, 0, this.drawWidth, ::jint(x + dx), ::jint(y + dy), this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB_8(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        return true;
    }
}


