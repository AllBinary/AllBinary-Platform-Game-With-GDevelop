// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Screen controls and outline for a primitive drawing object. 
::GDViewControl <- class(::JObject) {
    static jclassname = "GDViewControl";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDViewControl"];
    width = 0;
    size = 0;
    color = 0;
    trackHeight = 0;
    low = 0.0;
    high = 0.0;
    spacing = 0.0;
    value = 0.0;
    checkbox = false;
    checked = false;
    readOnly = false;
    topAligned = false;
    border = false;
    left = 0;
    top = 0;
    right = 0;
    bottom = 0;
    outline = 0;
    thickness = 0;
    drawBorder = false;
    pixels = null;
    lineColor = 0;
    filledWidth = 0;

    function initFields_GDViewControl() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.thickness = 1;
        ;
        this.pixels = ::jnewarray(0, 0);
        ;
        this.filledWidth = ::jint(-1);
    }

    function jinit_GDViewControl_0() {
        if (::GDViewControl.jclinitstate[0] != 3) ::jclinit(::GDViewControl);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDViewControl();
        return this;
    }
    function staticGet_EMPTY() {
        if (::GDViewControl.jclinitstate[0] != 3) {
            ::jclinit(::GDViewControl);
            if (!("GDViewControl.EMPTY" in ::jstatic)) {
                ::jstatic["GDViewControl.EMPTY"] <- null;
                ::jstatic["GDViewControl.EMPTY"] <- ::GDViewControl().jinit_GDViewControl_0();
            }
        }
        return ::jstatic["GDViewControl.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDViewControl.jclinitstate[0] != 3) ::jclinit(::GDViewControl);
        ::jstatic["GDViewControl.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDViewControl, ["EMPTY"]);
    }
    

    function meter_4(width, height, maximum, value) {
        if ((((((width < 1) || (height < 1)) || (width > 4096)) || (height > 4096)) || (::jint(width * height) > 4194304))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Invalid continuous bar dimensions");
        }
        this.slider_8(width, height, 1, 0x1877d3, 0, maximum, 0, value);
        this.readOnly = true;
        this.topAligned = true;
    }
    

    function maximum_0() {
        return this.high;
    }
    

    function isMeter_0() {
        return this.topAligned;
    }
    

    function parseColor_1(tint) {
        return ::GDRichText.rgb_1(::jcall(tint, "replace_2", " ", ""));
    }
    

    function slider_8(length, height, thumb, tint, minimum, maximum, interval, initial) {
        this.width = ::Math.max_2(1, length);
        this.trackHeight = ::Math.max_2(1, height);
        this.size = ::Math.max_2(1, thumb);
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue_1(initial);
    }
    

    function checkbox_3(side, tint, initial) {
        this.checkbox = true;
        this.color = tint;
        this.size = side;
        this.checked = initial;
    }
    

    function setChecked_1(value) {
        this.checked = value;
    }
    

    function setReadOnly_1(readOnly) {
        this.readOnly = readOnly;
    }
    

    function checked_0() {
        return this.checked;
    }
    

    function setValue_1(next) {
        this.value = ::Math.min_2(this.high, ::Math.max_2(this.low, next));
    }
    

    function setMaximum_1(maximum) {
        this.high = ::Math.max_2(this.low, maximum);
        this.setValue_1(this.value);
    }
    

    function value_0() {
        return this.value;
    }
    

    function contains_2(x, y) {
        if (this.readOnly) {
            return false;
        }
        if (this.checkbox) {
            return ((((x >= 0) && (y >= 0)) && (x < this.size)) && (y < this.size));
        }
        return (((!this.border && (x >= (::jint(-this.size) / 2))) && (x <= ::jint(this.width + (this.size / 2)))) && (::Math.abs_1(y) <= this.size));
    }
    

    function input_2(x, press) {
        if (this.readOnly) {
            return;
        }
        if (this.checkbox) {
            if (press) {
                this.checked = !this.checked;
            }
            return;
        }
        local offset = ::jfdiv(((x).tofloat() * ((this.high - this.low))), ((this.width).tofloat()).tofloat());
        if ((this.spacing > 0.0)) {
            local ticks = ::Math.round_1((this.spacing != 0 ? offset / this.spacing : ::jfdiv(offset, this.spacing)));
            local inverse = (this.spacing != 0 ? 1.0 / this.spacing : ::jfdiv(1.0, this.spacing));
            this.setValue_1((this.low + (((inverse == ::Math.rint_1(inverse)) ? (inverse != 0 ? ((ticks).tofloat()).tofloat() / inverse : ::jfdiv(((ticks).tofloat()).tofloat(), inverse)) : ((ticks).tofloat() * this.spacing)))));
        } else {
            this.setValue_1((this.low + offset));
        }
    }
    

    function rectangle_5(x1, y1, x2, y2, tint) {
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }
    

    function beginFrame_0() {
        this.drawBorder = false;
    }
    

    function paintMeter_3(graphics, x, y) {
        local filled = ((this.high > this.low) ? ::jint(::Math.round_1(::jfdiv(((this.width).tofloat() * ((this.value - this.low))), ((this.high - this.low))))) : 0);
        local length = ::jint(this.width * this.trackHeight);
        if ((((length != this.pixels.len()) || (filled != this.filledWidth)) || (this.lineColor != this.color))) {
            if ((this.pixels.len() != length)) {
                this.pixels = ::jnewarray(length, 0);
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            local paint = (::jint(0xff000000) | this.color);
            for (local column = 0; (column < this.width); column++) {
                this.pixels[column] = ((column < filled) ? paint : 0x609ba9b8);
            }
            for (local offset = this.width; (offset < length); offset = ::jint(offset + this.width)) {
                ::System.arraycopy_5(this.pixels, 0, this.pixels, offset, this.width);
            }
        }
        graphics.drawRGB_8(this.pixels, 0, this.width, x, (this.topAligned ? y : ::jint(y - (this.trackHeight / 2))), this.width, this.trackHeight, true);
    }
    

    function edge_5(graphics, x, y, width, height) {
        local left = ::Math.max_2(x, graphics.getClipX_0());
        local top = ::Math.max_2(y, graphics.getClipY_0());
        local right = ::Math.min_2(::jint(x + width), (graphics.getClipX_0() + graphics.getClipWidth_0()));
        local bottom = ::Math.min_2(::jint(y + height), (graphics.getClipY_0() + graphics.getClipHeight_0()));
        if (((left >= right) || (top >= bottom))) {
            return;
        }
        local length = ::jint((::jint(right - left)) * (::jint(bottom - top)));
        if (((length > this.pixels.len()) || (this.lineColor != this.color))) {
            this.pixels = ::jnewarray(length, 0);
            this.lineColor = this.color;
            ::Arrays.fill_2(this.pixels, (::jint(0xff000000) | this.color));
        }
        graphics.drawRGB_8(this.pixels, 0, ::jint(right - left), left, top, ::jint(right - left), ::jint(bottom - top), true);
    }
    

    function paint_3(graphics, x, y) {
        if (this.border) {
            if (this.drawBorder) {
                local width = ::jint(this.right - this.left);
                local height = ::jint(this.bottom - this.top);
                this.edge_5(graphics, ::jint(x + this.left), ::jint(y + this.top), width, this.thickness);
                this.edge_5(graphics, ::jint(x + this.left), ::jint(::jint(y + this.bottom) - this.thickness), width, this.thickness);
                this.edge_5(graphics, ::jint(x + this.left), ::jint(y + this.top), this.thickness, height);
                this.edge_5(graphics, ::jint(::jint(x + this.right) - this.thickness), ::jint(y + this.top), this.thickness, height);
            }
            return;
        }
        if (((this.readOnly && !this.checkbox) && ((this.topAligned || (this.trackHeight >= this.size))))) {
            this.paintMeter_3(graphics, x, y);
            return;
        }
        local radius = (this.size / 2);
        local width = (this.checkbox ? this.size : ::jint(this.width + this.size));
        if (((width <= 0) || (this.size <= 0))) {
            return;
        }
        if ((this.pixels.len() != ::jint(width * this.size))) {
            this.pixels = ::jnewarray(::jint(width * this.size), 0);
        }
        local thumb = ::jint(radius + (((this.high > this.low) ? ::jint(::Math.round_1(::jfdiv(((this.width).tofloat() * ((this.value - this.low))), ((this.high - this.low))))) : 0)));
        local ink = (::jint(0xff000000) | this.color);
        for (local row = 0; (row < this.size); row++) {
            for (local column = 0; (column < width); column++) {
                local pixel = 0;
                if (this.checkbox) {
                    local edge = ((((row < 2) || (column < 2)) || (row >= ::jint(this.size - 2))) || (column >= ::jint(this.size - 2)));
                    local tick = (((::Math.abs_1(((row + ::Math.abs_1(::jint(column - (this.size / 3)))) - (::jint(this.size * 2) / 3))) <= 1) && (column >= (this.size / 6))) && (column < (::jint(this.size * 5) / 6)));
                    pixel = ((edge || ((this.checked && !tick))) ? ink : ::jint(0xffffffff));
                } else {
                    local dx = ::jint(column - thumb);
                    local dy = ::jint(row - radius);
                    if ((::jint(::jint(dx * dx) + ::jint(dy * dy)) <= ::jint(radius * radius))) {
                        pixel = ink;
                    } else if (((((column >= radius) && (column < ::jint(width - radius))) && (row >= ::jint(radius - (this.trackHeight / 2)))) && (row < ::jint(::jint(radius - (this.trackHeight / 2)) + this.trackHeight)))) {
                        pixel = ((column < thumb) ? ink : ::jint(0xff9ba9b8));
                    }
                }
                this.pixels[::jint(::jint(row * width) + column)] = pixel;
            }
        }
        graphics.drawRGB_8(this.pixels, 0, width, (this.checkbox ? x : ::jint(x - radius)), (this.checkbox ? y : ::jint(y - radius)), width, this.size, true);
    }
}


