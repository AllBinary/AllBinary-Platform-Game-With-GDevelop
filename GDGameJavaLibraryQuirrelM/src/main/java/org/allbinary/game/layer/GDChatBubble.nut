// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Screen-space speech bubble with a multiline label and optional name tag. 
::GDChatBubble <- class(::JObject) {
    static jclassname = "GDChatBubble";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDChatBubble"];
    background = 0;
    tag = 0;
    message = null;
    title = null;
    lines = null;
    x = 0;
    y = 0;
    width = 0;
    height = 0;
    style = null;
    nameStyle = null;
    nameLayers = null;
    pixels = null;
    heading = null;

    function initFields_GDChatBubble() {
        ;
        ;
        this.message = "";
        this.title = "";
        this.lines = ::jnewarray(0, null);
        ;
        ;
        ;
        ;
        this.style = ::GDRichText().jinit_GDRichText_0();
        this.nameStyle = ::GDRichText().jinit_GDRichText_0();
        this.nameLayers = ::jnewarray(0, null);
        this.pixels = ::jnewarray(0, 0);
        this.heading = ::jnewarray(0, 0);
    }
    function staticGet_NONE() {
        if (::GDChatBubble.jclinitstate[0] != 3) {
            ::jclinit(::GDChatBubble);
            if (!("GDChatBubble.NONE" in ::jstatic)) {
                ::jstatic["GDChatBubble.NONE"] <- null;
                ::jstatic["GDChatBubble.NONE"] <- ::GDChatBubble().jinit_GDChatBubble_2("255;255;255", "");
            }
        }
        return ::jstatic["GDChatBubble.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDChatBubble.jclinitstate[0] != 3) ::jclinit(::GDChatBubble);
        ::jstatic["GDChatBubble.NONE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDChatBubble, ["NONE"]);
    }
    

    function jinit_GDChatBubble_2(background, tag) {
        if (::GDChatBubble.jclinitstate[0] != 3) ::jclinit(::GDChatBubble);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDChatBubble();
        this.background = ::GDRichText.rgb_1(background);
        this.tag = (::jcall(tag, "isEmpty_0") ? this.background : ::GDRichText.rgb_1(tag));
        return this;
    }
    

    function update_4(x, y, message, title) {
        this.x = x;
        this.y = y;
        this.title = title;
        if (!::jcall(this.message, "equals_1", message)) {
            this.message = message;
            this.lines = ::jcall(message, "split_2", "\n", ::jint(-1));
        }
    }
    

    function nameLayer_1(layer) {
        if (((this.nameLayers.len() == 0) || (this.nameLayers[0] != layer))) {
            this.nameLayers = [layer];
        }
    }
    

    function paint_2(graphics, layer) {
        this.style.size = ((this.lines.len() > 4) ? 16 : 20);
        this.style.color = 0;
        local w = ::Math.max_2(100, ::jint(layer.gdObject.width + 48));
        local h = ::Math.max_2(60, ::jint(layer.gdObject.height + 36));
        local px = ::jint(this.x - 32);
        local py = ::jint(::jint(this.y - 24) - h);
        if (((w != this.width) || (h != this.height))) {
            this.width = w;
            this.height = h;
            this.pixels = ::jnewarray(::jint(w * (::jint(h + 24))), 0);
            for (local row = 0; (row < ::jint(h + 24)); row++) {
                local radius = ::Math.max_2(0, (10 - ::Math.min_2(row, ::jint(::jint(h - 1) - row))));
                local inset = ((row < h) ? ::jint(10 - ::jd2i(::Math.sqrt_1(::jint(100 - ::jint(radius * radius))))) : 0);
                local start = ((row < h) ? inset : 32);
                local end = ((row < h) ? ::jint(w - inset) : ::jint(::jint(::jint(32 + h) + 24) - row));
                for (local col = start; (col < end); col++) {
                    this.pixels[::jint(::jint(row * w) + col)] = (::jint(0xff000000) | this.background);
                }
            }
        }
        graphics.drawRGB_8(this.pixels, 0, w, px, py, w, ::jint(h + 24), true);
        if (!::jcall(this.title, "isEmpty_0")) {
            local labelWidth = ::jint(15 + ::jint(::jcall(this.title, "length_0") * 10));
            if ((this.heading.len() != ::jint(labelWidth * 24))) {
                this.heading = ::jnewarray(::jint(labelWidth * 24), 0);
                for (local i = 0; (i < this.heading.len()); i++) {
                    this.heading[i] = (::jint(0xff000000) | this.tag);
                }
            }
            graphics.drawRGB_8(this.heading, 0, labelWidth, ::jint(px - 3), ::jint(py - 15), labelWidth, 24, true);
            if ((this.nameLayers.len() != 0)) {
                this.nameStyle.size = 15;
                this.nameStyle.color = 0xffffff;
                this.nameStyle.paint_4(graphics, this.nameLayers[0], ::jint(px + 4), ::jint(py - 12));
            }
        }
        if (!this.style.paint_4(graphics, layer, ::jint(px + 24), ::jint(py + 18))) {
            this.fallback_1(graphics);
        }
    }
    

    function fallback_1(graphics) {
        local font = graphics.getFont_0();
        local row = font.getHeight_0();
        local longest = font.stringWidth_1(this.title);
        foreach (line in ::jforeach(this.lines)) {
            longest = ::Math.max_2(longest, font.stringWidth_1(line));
        }
        local left = ::jint(this.x - 32);
        local top = ::jint(::jint(this.y - 24) - this.height);
        local previous = graphics.getColor_0();
        graphics.setColor_1(this.background);
        graphics.fillRoundRect_6(left, top, ::jint(longest + 48), ::jint(::jint(row * this.lines.len()) + 36), 20, 20);
        for (local index = 0; (index < 25); index++) {
            graphics.drawLine_4(this.x, ::jint(this.y - index), ::jint(this.x + index), ::jint(this.y - index));
        }
        graphics.setColor_1(0);
        for (local index = 0; (index < this.lines.len()); index++) {
            graphics.drawString_4(this.lines[index], ::jint(left + 24), ::jint(::jint(top + 18) + ::jint(index * row)), (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
        }
        if (!::jcall(this.title, "isEmpty_0")) {
            graphics.setColor_1(this.tag);
            graphics.fillRoundRect_6(::jint(left - 3), ::jint(top - (row / 2)), (font.stringWidth_1(this.title) + 16), ::jint(row + 6), 10, 10);
            graphics.setColor_1(0xffffff);
            graphics.drawString_4(this.title, ::jint(left + 4), ::jint(::jint(top - (row / 2)) + 3), (::Graphics.staticGet_LEFT() | ::Graphics.staticGet_TOP()));
        }
        graphics.setColor_1(previous);
    }
}


