// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
::GDBitmapText <- class(::JObject) {
    static jclassname = "GDBitmapText";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDBitmapText"];
    glyphs = null;
    lineHeight = 0;
    wrap = 0;
    atlasWidth = 0;
    scale = 0.0;
    atlas = null;
    pixels = null;
    mask = null;
    width = 0;
    height = 0;
    tint = 0;
    text = null;
    recolor = false;
    outlined = null;
    buttonThickness = 0;
    buttonColor = 0;
    buttonPixels = null;

    function initFields_GDBitmapText() {
        this.glyphs = ::HashMap().jinit_HashMap_0();
        ;
        ;
        ;
        ;
        this.atlas = ::jnewarray(0, 0);
        this.pixels = ::jnewarray(0, 0);
        this.mask = ::jnewarray(0, 0);
        ;
        ;
        ;
        this.text = "";
        this.recolor = true;
        this.outlined = "";
        ;
        ;
        this.buttonPixels = ::jnewarray(0, 0);
    }
    function staticGet_EMPTY() {
        if (::GDBitmapText.jclinitstate[0] != 3) {
            ::jclinit(::GDBitmapText);
            if (!("GDBitmapText.EMPTY" in ::jstatic)) {
                ::jstatic["GDBitmapText.EMPTY"] <- null;
                ::jstatic["GDBitmapText.EMPTY"] <- ::GDBitmapText().jinit_GDBitmapText_0();
            }
        }
        return ::jstatic["GDBitmapText.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDBitmapText.jclinitstate[0] != 3) ::jclinit(::GDBitmapText);
        ::jstatic["GDBitmapText.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDBitmapText, ["EMPTY"]);
    }
    

    function buttonOutline_2(thickness, color) {
        if ((this == ::GDBitmapText.staticGet_EMPTY())) {
            return;
        }
        local edge = (((thickness > 0) && !::jcall(color, "isEmpty_0")) ? ::GDRichText.rgb_1(color) : 0);
        if (((this.buttonThickness == thickness) && (this.buttonColor == edge))) {
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }
    

    function jinit_GDBitmapText_0() {
        if (::GDBitmapText.jclinitstate[0] != 3) ::jclinit(::GDBitmapText);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDBitmapText();
        return this;
    }
    

    function jinit_GDBitmapText_6(asset, metrics, scale, wrap, tint, initial) {
        if (::GDBitmapText.jclinitstate[0] != 3) ::jclinit(::GDBitmapText);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDBitmapText();
        local image = ::GDWorldImage.load_1(asset);
        this.atlasWidth = image.getWidth_0();
        this.atlas = ::jnewarray((this.atlasWidth * image.getHeight_0()), 0);
        image.getRGB_7(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight_0());
        this.scale = scale;
        this.wrap = wrap;
        this.tint = tint;
        local fields = ::jcall(metrics, "split_1", ",");
        this.lineHeight = ::Integer.parseInt_1(fields[0]);
        for (local i = 1; (::jint(i + 7) < fields.len()); i += (i <= 2147483639 ? 8 : 8 - 4294967296)) {
            local glyph = ::jnewarray(7, 0);
            for (local k = 0; (k < 7); k++) {
                glyph[k] = ::Integer.parseInt_1(fields[::jint(::jint(i + k) + 1)]);
            }
            this.glyphs.put_2(::Integer.parseInt_1(fields[i]), glyph);
        }
        local value = ::StringBuilder().jinit_StringBuilder_0();
        if (!::jcall(initial, "isEmpty_0")) {
            foreach (code in ::jforeach(::jcall(initial, "split_1", ","))) {
                value.append_1(::jcharstr((::jchar(::Integer.parseInt_1(code))).tochar()));
            }
        }
        this.setText_1(::jcall(value, "toString_0"));
        return this;
    }
    

    function text_0() {
        return this.text;
    }
    

    function tint_0() {
        return this.tint;
    }
    

    function width_0() {
        return this.width;
    }
    

    function height_0() {
        return this.height;
    }
    

    function setTint_1(color) {
        if (((this != ::GDBitmapText.staticGet_EMPTY()) && (this.tint != color))) {
            this.tint = color;
            this.recolor = true;
        }
    }
    

    function wordWidth_1(start) {
        local length = 0;
        for (local i = start; ((i < ::jcall(this.text, "length_0")) && !::Character.isWhitespace_1(::jcall(this.text, "charAt_1", i))); i++) {
            local glyph = this.glyphs.get_1(::jint(::jcall(this.text, "charAt_1", i)));
            if ((glyph != null)) {
                length = ::jint(length + glyph[6]);
            }
        }
        return length;
    }
    

    function colorGlyphs_2(symbols, rgb) {
        this.outlined = ((((rgb & 0xffffff)) == 0xffffff) ? symbols : "");
        for (local i = 0; (i < ::jcall(symbols, "length_0")); i++) {
            local glyph = this.glyphs.get_1(::jint(::jcall(symbols, "charAt_1", i)));
            if ((glyph == null)) {
                continue;
            }
            for (local y = 0; (y < glyph[3]); y++) {
                local start = ::jint(::jint((::jint(glyph[1] + y)) * this.atlasWidth) + glyph[0]);
                for (local x = 0; (x < glyph[2]); x++) {
                    this.atlas[::jint(start + x)] = (((this.atlas[::jint(start + x)] & ::jint(0xff000000))) | ((rgb & 0xffffff)));
                }
            }
        }
    }
    

    function setText_1(value) {
        if (((this == ::GDBitmapText.staticGet_EMPTY()) || ::jcall(this.text, "equals_1", value))) {
            return;
        }
        this.text = value;
        local maxWidth = 0;
        for (local pass = 0; (pass < 2); pass++) {
            local x = 0;
            local y = 0;
            for (local i = 0; (i < ::jcall(value, "length_0")); i++) {
                local letter = ::jcall(value, "charAt_1", i);
                if ((letter == '\n')) {
                    x = 0;
                    y = ::jint(y + this.lineHeight);
                    continue;
                }
                local glyph = this.glyphs.get_1(::jint(letter));
                if ((glyph == null)) {
                    continue;
                }
                if ((((((this.wrap > 0) && (x > 0)) && (i > 0)) && ::Character.isWhitespace_1(::jcall(value, "charAt_1", ::jint(i - 1)))) && ((((::jint(x + this.wordWidth_1(i)))).tofloat() * this.scale) > (this.wrap).tofloat()))) {
                    x = 0;
                    y = ::jint(y + this.lineHeight);
                }
                if ((pass == 1)) {
                    if ((::jcall(this.outlined, "indexOf_1", letter) >= 0)) {
                        this.outline_3(glyph, ::jint(x + glyph[4]), ::jint(y + glyph[5]));
                    }
                    this.drawGlyph_3(glyph, ::jint(x + glyph[4]), ::jint(y + glyph[5]));
                }
                maxWidth = ::Math.max_2(maxWidth, ::jint(::jint(x + glyph[4]) + glyph[2]));
                x = ::jint(x + glyph[6]);
            }
            if ((pass == 0)) {
                this.width = ::Math.max_2(1, ::jd2i(::Math.ceil_1(((maxWidth).tofloat() * this.scale))));
                this.height = ::Math.max_2(1, ::jd2i(::Math.ceil_1((((::jint(y + this.lineHeight))).tofloat() * this.scale))));
                this.mask = ::jnewarray(::jint(this.width * this.height), 0);
                this.pixels = ::jnewarray(this.mask.len(), 0);
            }
        }
        this.recolor = true;
    }
    

    function drawGlyph_3(glyph, dx, dy) {
        local left = ::jint(::Math.round_1(((dx).tofloat() * this.scale)));
        local top = ::jint(::Math.round_1(((dy).tofloat() * this.scale)));
        for (local y = 0; (((y).tofloat() < ((glyph[3]).tofloat() * this.scale)) && (::jint(top + y) < this.height)); y++) {
            if ((::jint(top + y) < 0)) {
                continue;
            }
            for (local x = 0; (((x).tofloat() < ((glyph[2]).tofloat() * this.scale)) && (::jint(left + x) < this.width)); x++) {
                if ((::jint(left + x) < 0)) {
                    continue;
                }
                local pixel = this.atlas[::jint(::jint(::jint((::jint(glyph[1] + ::jd2i(((this.scale != 0 ? ((y).tofloat()).tofloat() / this.scale : ::jfdiv(((y).tofloat()).tofloat(), this.scale)))))) * this.atlasWidth) + glyph[0]) + ::jd2i(((this.scale != 0 ? ((x).tofloat()).tofloat() / this.scale : ::jfdiv(((x).tofloat()).tofloat(), this.scale)))))];
                if (((::jint((pixel & 0xFFFFFFFF) >>> (24 & 31))) != 0)) {
                    this.mask[::jint(::jint(::jint((::jint(top + y)) * this.width) + left) + x)] = pixel;
                }
            }
        }
    }
    

    function outline_3(glyph, dx, dy) {
        local left = ::jd2i((((dx).tofloat() * this.scale)));
        local top = ::jd2i((((dy).tofloat() * this.scale)));
        for (local y = 0; ((y).tofloat() < ((glyph[3]).tofloat() * this.scale)); y++) {
            for (local x = 0; ((x).tofloat() < ((glyph[2]).tofloat() * this.scale)); x++) {
                local pixel = this.atlas[::jint(::jint(::jint((::jint(glyph[1] + ::jd2i(((this.scale != 0 ? ((y).tofloat()).tofloat() / this.scale : ::jfdiv(((y).tofloat()).tofloat(), this.scale)))))) * this.atlasWidth) + glyph[0]) + ::jd2i(((this.scale != 0 ? ((x).tofloat()).tofloat() / this.scale : ::jfdiv(((x).tofloat()).tofloat(), this.scale)))))];
                if (((::jint((pixel & 0xFFFFFFFF) >>> (24 & 31))) < 128)) {
                    continue;
                }
                for (local row = ::Math.max_2(0, ::jint(::jint(top + y) - 1)); (row <= ::Math.min_2(::jint(this.height - 1), ::jint(::jint(top + y) + 1))); row += (row != 2147483647 ? 1 : -4294967295)) {
                    for (local col = ::Math.max_2(0, ::jint(::jint(left + x) - 1)); (col <= ::Math.min_2(::jint(this.width - 1), ::jint(::jint(left + x) + 1))); col += (col != 2147483647 ? 1 : -4294967295)) {
                        local index = ::jint(::jint(row * this.width) + col);
                        if ((this.mask[index] == 0)) {
                            this.mask[index] = ::jint(0xff202020);
                        }
                    }
                }
            }
        }
    }
    

    function paint_3(graphics, x, y) {
        if ((this.pixels.len() == 0)) {
            return;
        }
        if (this.recolor) {
            if (((this.buttonThickness > 0) && (this.buttonPixels.len() != this.mask.len()))) {
                this.buttonPixels = ::jnewarray(this.mask.len(), 0);
            }
            for (local i = 0; (i < this.mask.len()); i++) {
                local pixel = this.mask[i];
                if ((this.buttonThickness > 0)) {
                    this.buttonPixels[i] = (((pixel & ::jint(0xff000000))) | ((this.buttonColor & 0xffffff)));
                }
                local red = (::jint((((::jint((pixel & 0xFFFFFFFF) >>> (16 & 31))) & 255)) * (((::jint((this.tint & 0xFFFFFFFF) >>> (16 & 31))) & 255))) / 255);
                local green = (::jint((((::jint((pixel & 0xFFFFFFFF) >>> (8 & 31))) & 255)) * (((::jint((this.tint & 0xFFFFFFFF) >>> (8 & 31))) & 255))) / 255);
                local blue = (::jint(((pixel & 255)) * ((this.tint & 255))) / 255);
                this.pixels[i] = (((((pixel & ::jint(0xff000000))) | (::jint(red << (16 & 31)))) | (::jint(green << (8 & 31)))) | blue);
            }
            this.recolor = false;
        }
        if ((this.buttonThickness > 0)) {
            for (local step = 0; (step < 16); step++) {
                local dx = ::jint(::Math.round_1(((this.buttonThickness).tofloat() * ::Math.cos_1((((step).tofloat() * ::Math.staticGet_PI()) / (8.0).tofloat())))));
                local dy = ::jint(::Math.round_1(((this.buttonThickness).tofloat() * ::Math.sin_1((((step).tofloat() * ::Math.staticGet_PI()) / (8.0).tofloat())))));
                graphics.drawRGB_8(this.buttonPixels, 0, this.width, ::jint(x + dx), ::jint(y + dy), this.width, this.height, true);
            }
        }
        graphics.drawRGB_8(this.pixels, 0, this.width, x, y, this.width, this.height, true);
    }
}


