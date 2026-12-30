// Generated Code Do Not Modify
// package org.allbinary.game.layer

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
::GDScrollView <- class(::JObject) {
    static jclassname = "GDScrollView";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDScrollView"];
    width = 0;
    height = 0;
    track = 0;
    thumb = 0;
    stride = 0;
    limit = 0;
    pixels = null;
    view = null;
    pointer = 0;
    start = 0;
    initial = 0;
    thumbDrag = false;
    page = false;
    offset = 0;

    function initFields_GDScrollView() {
        ;
        ;
        ;
        ;
        ;
        ;
        this.pixels = ::jnewarray(0, 0);
        this.view = ::jnewarray(0, 0);
        this.pointer = ::jint(-1);
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDScrollView.jclinitstate[0] != 3) {
            ::jclinit(::GDScrollView);
            if (!("GDScrollView.EMPTY" in ::jstatic)) {
                ::jstatic["GDScrollView.EMPTY"] <- null;
                ::jstatic["GDScrollView.EMPTY"] <- ::GDScrollView().jinit_GDScrollView_0();
            }
        }
        return ::jstatic["GDScrollView.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDScrollView.jclinitstate[0] != 3) ::jclinit(::GDScrollView);
        ::jstatic["GDScrollView.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDScrollView, ["EMPTY"]);
    }
    

    function jinit_GDScrollView_0() {
        if (::GDScrollView.jclinitstate[0] != 3) ::jclinit(::GDScrollView);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDScrollView();
        return this;
    }
    

    function jinit_GDScrollView_5(asset, width, height, track, thumb) {
        if (::GDScrollView.jclinitstate[0] != 3) ::jclinit(::GDScrollView);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDScrollView();
        local atlas = ::GDWorldImage.load_1(asset);
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = atlas.getWidth_0();
        this.limit = (atlas.getHeight_0() - height);
        if ((((this.limit < 0) || (this.stride < ::jint(width + track))) || (thumb > height))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(asset);
        }
        this.pixels = ::jnewarray((this.stride * atlas.getHeight_0()), 0);
        this.view = ::jnewarray(::jint(width * height), 0);
        atlas.getRGB_7(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight_0());
        return this;
    }
    

    function position_0() {
        return this.offset;
    }
    

    function range_0() {
        return this.limit;
    }
    

    function thumbY_1(position) {
        return ((this.limit == 0) ? 0 : ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(::jtofloat(position) * ::jtofloat((::jint(this.height - this.thumb)))), (::jtofloat(this.limit)).tofloat()))));
    }
    

    function drag_5(id, x, y, currentY, released) {
        if ((((((this.limit == 0) || (x < 0)) || (y < 0)) || (x >= this.width)) || (y >= this.height))) {
            return;
        }
        if ((this.pointer == ::jint(-1))) {
            this.pointer = id;
            this.initial = this.offset;
            this.start = y;
            this.thumbDrag = ((this.track > 0) && (x >= ::jint(this.width - this.track)));
            local top = this.thumbY_1(this.offset);
            this.page = (this.thumbDrag && (((y < top) || (y >= ::jint(top + this.thumb)))));
        }
        if ((this.pointer != id)) {
            return;
        }
        if (this.page) {
            if (released) {
                this.offset = ((currentY < this.thumbY_1(this.initial)) ? 0 : this.limit);
            }
        } else {
            local delta = ::jint(currentY - this.start);
            local change = (this.thumbDrag ? ::Math.round_1(::jfdiv(::jtofloat(::jtofloat(delta) * ::jtofloat(this.limit)), ::Math.max_2(1, ::jint(this.height - this.thumb)))) : ::jint(-delta));
            this.offset = ::Math.max_2(0, ::Math.min_2(this.limit, ::jint(this.initial + change)));
        }
        if (released) {
            this.pointer = ::jint(-1);
        }
    }
    

    function end_0() {
        this.pointer = ::jint(-1);
    }
    

    function paint_3(graphics, x, y) {
        local position = this.offset;
        local top = this.thumbY_1(position);
        local textWidth = ::jint(this.width - this.track);
        for (local row = 0; (row < this.height); row++) {
            local dest = ::jint(row * this.width);
            ::System.arraycopy_5(this.pixels, ::jint((::jint(position + row)) * this.stride), this.view, dest, textWidth);
            if ((this.track == 0)) {
                continue;
            }
            ::System.arraycopy_5(this.pixels, ::jint(::jint(row * this.stride) + textWidth), this.view, ::jint(dest + textWidth), this.track);
            if (((row >= top) && (row < ::jint(top + this.thumb)))) {
                local start = ::jint(::jint((::jint(row - top)) * this.stride) + this.width);
                for (local col = 0; (col < this.track); col++) {
                    local color = this.pixels[::jint(start + col)];
                    if (((::jint((color & 0xFFFFFFFF) >>> (24 & 31))) > 127)) {
                        this.view[::jint(::jint(dest + textWidth) + col)] = color;
                    }
                }
            }
        }
        graphics.drawRGB_8(this.view, 0, this.width, x, y, this.width, this.height, true);
    }
}


