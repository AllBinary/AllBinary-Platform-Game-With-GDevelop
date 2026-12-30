// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Projects live layer positions into a fixed map or a player-relative radar. 
::GDMinimap <- class(::JObject) {
    static jclassname = "GDMinimap";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDMinimap"];
    dots = null;
    pixels = null;
    used = 0;
    count = 0;
    width = 0;
    height = 0;
    shiftX = 0;
    shiftY = 0;
    follow = false;
    round = false;
    rotate = false;
    sweep = 0.0;
    speed = 0.0;
    focusX = 0.0;
    focusY = 0.0;
    angle = 0.0;
    radiusX = 0.0;
    radiusY = 0.0;
    scaleX = 0.0;
    scaleY = 0.0;

    function initFields_GDMinimap() {
        this.dots = ::ArrayList().jinit_ArrayList_0();
        this.pixels = ::jnewarray(0, 0);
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
    }

    function jinit_GDMinimap_0() {
        if (::GDMinimap.jclinitstate[0] != 3) ::jclinit(::GDMinimap);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDMinimap();
        return this;
    }
    function staticGet_NONE() {
        if (::GDMinimap.jclinitstate[0] != 3) {
            ::jclinit(::GDMinimap);
            if (!("GDMinimap.NONE" in ::jstatic)) {
                ::jstatic["GDMinimap.NONE"] <- null;
                ::jstatic["GDMinimap.NONE"] <- ::GDMinimap().jinit_GDMinimap_0();
            }
        }
        return ::jstatic["GDMinimap.NONE"];
    }
    function staticSet_NONE(value) {
        if (::GDMinimap.jclinitstate[0] != 3) ::jclinit(::GDMinimap);
        ::jstatic["GDMinimap.NONE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDMinimap, ["NONE"]);
    }
    

    function begin_14(map, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed) {
        this.used = 0;
        this.width = map.gdObject.width;
        this.height = map.gdObject.height;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = (((this.sweep + (((elapsed).tofloat() * speed) * 0.001))) % (360.0).tofloat());
        this.focusX = (left + (areaWidth / (2.0).tofloat()));
        this.focusY = (top + (areaHeight / (2.0).tofloat()));
        this.angle = 0.0;
        this.radiusX = ::Math.max_2(1, ((((this.width).tofloat()).tofloat() / 2.0) - padding));
        this.radiusY = ::Math.max_2(1, ((((this.height).tofloat()).tofloat() / 2.0) - padding));
        this.scaleX = ::jfdiv(this.radiusX, ::Math.max_2(1, (follow ? range : (areaWidth / (2.0).tofloat()))));
        this.scaleY = ::jfdiv(this.radiusY, ::Math.max_2(1, (follow ? range : (areaHeight / (2.0).tofloat()))));
    }
    

    function focus_1(candidates) {
        if ((!this.follow || (candidates.size_0() == 0))) {
            return;
        }
        local target = candidates.get_1(0);
        this.focusX = (::jint(::jint(target.gdObject.CenterX_0() + this.shiftX) - target.viewOriginX)).tofloat();
        this.focusY = (::jint(::jint(target.gdObject.CenterY_0() + this.shiftY) - target.viewOriginY)).tofloat();
        if (this.rotate) {
            this.angle = (-target.gdObject.Angle_0()).tofloat();
        }
    }
    

    function mark_6(layers, color, shape, size, edge, rotateMarker) {
        local rgb = ::GDRichText.rgb_1(color);
        local cos = ::Math.cos_1(::Math.toRadians_1(this.angle));
        local sin = ::Math.sin_1(::Math.toRadians_1(this.angle));
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if (layer.isDestroyed_0()) {
                continue;
            }
            local dx = ((::jint(::jint(layer.gdObject.CenterX_0() + this.shiftX) - layer.viewOriginX)).tofloat() - this.focusX);
            local dy = ((::jint(::jint(layer.gdObject.CenterY_0() + this.shiftY) - layer.viewOriginY)).tofloat() - this.focusY);
            local x = ((((dx * cos) - (dy * sin))) * this.scaleX);
            local y = ((((dy * cos) + (dx * sin))) * this.scaleY);
            local distance = (this.round ? ::Math.hypot_2((this.radiusX != 0 ? x / this.radiusX : ::jfdiv(x, this.radiusX)), (this.radiusY != 0 ? y / this.radiusY : ::jfdiv(y, this.radiusY))) : ::Math.max_2(::Math.abs_1((this.radiusX != 0 ? x / this.radiusX : ::jfdiv(x, this.radiusX))), ::Math.abs_1((this.radiusY != 0 ? y / this.radiusY : ::jfdiv(y, this.radiusY)))));
            if ((distance > 1.0)) {
                if (!edge) {
                    continue;
                }
                x = (distance != 0 ? x / distance : ::jfdiv(x, distance));
                y = (distance != 0 ? y / distance : ::jfdiv(y, distance));
            }
            if ((this.used == this.dots.size_0())) {
                this.dots.add_1(::jnewarray(6, 0));
            }
            local dot = this.dots.get_1((this.used++ == 2147483647 ? (this.used -= 4294967296) + 4294967295 : this.used - 1));
            dot[0] = ::jint(::Math.round_1(x));
            dot[1] = ::jint(::Math.round_1(y));
            dot[2] = rgb;
            dot[3] = ::Math.max_2(1, ::jint(::Math.round_1((size / (2.0).tofloat()))));
            dot[4] = (::jcall("Square", "equals_1", shape) ? 4 : (::jcall("Triangle", "equals_1", shape) ? 3 : (::jcall("Star", "equals_1", shape) ? 10 : (::jcall("Diamond", "equals_1", shape) ? 8 : 0))));
            dot[5] = (::jd2i(this.angle) + ((rotateMarker ? layer.gdObject.Angle_0() : 0)));
        }
    }
    

    function finish_0() {
        this.count = this.used;
    }
    

    function line_5(x1, y1, x2, y2, rgb) {
        local length = ::Math.max_2(1, ::Math.max_2(::Math.abs_1(::jint(x2 - x1)), ::Math.abs_1(::jint(y2 - y1))));
        for (local i = 0; (i <= length); i += (i != 2147483647 ? 1 : -4294967295)) {
            local x = (x1 + ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(::jtofloat((::jint(x2 - x1))) * ::jtofloat(i)), (::jtofloat(length)).tofloat()))));
            local y = (y1 + ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(::jtofloat((::jint(y2 - y1))) * ::jtofloat(i)), (::jtofloat(length)).tofloat()))));
            if (((((x >= 0) && (x < this.width)) && (y >= 0)) && (y < this.height))) {
                { let jix1 = ::jint(::jint(y * this.width) + x); this.pixels[jix1] = (::jint(0xff000000) | rgb) };
            }
        }
    }
    

    function paint_3(graphics, left, top) {
        if (((this.width <= 0) || (this.height <= 0))) {
            return;
        }
        if ((this.pixels.len() != ::jint(this.width * this.height))) {
            this.pixels = ::jnewarray(::jint(this.width * this.height), 0);
        } else {
            ::Arrays.fill_2(this.pixels, 0);
        }
        local cx = (this.width / 2);
        local cy = (this.height / 2);
        if ((this.speed != 0.0)) {
            this.line_5(cx, cy, ::jint(cx + ::jd2i(((this.radiusX * ::Math.cos_1(::Math.toRadians_1(this.sweep)))))), ::jint(cy + ::jd2i(((this.radiusY * ::Math.sin_1(::Math.toRadians_1(this.sweep)))))), 0x55bb99);
        }
        for (local i = 0; (i < this.count); i++) {
            local dot = this.dots.get_1(i);
            local x = ::jint(cx + dot[0]);
            local y = ::jint(cy + dot[1]);
            local r = dot[3];
            if (((dot[4] == 0) || (dot[4] == 4))) {
                for (local row = ::jint(-r); (row <= r); row += (row != 2147483647 ? 1 : -4294967295)) {
                    local extent = ((dot[4] == 4) ? r : ::jd2i(::Math.sqrt_1(::jint(::jint(r * r) - ::jint(row * row)))));
                    this.line_5(::jint(x - extent), ::jint(y + row), ::jint(x + extent), ::jint(y + row), dot[2]);
                }
            } else {
                local sides = ((dot[4] == 8) ? 4 : dot[4]);
                local previousX = x;
                local previousY = y;
                for (local point = 0; (point <= sides); point += (point != 2147483647 ? 1 : -4294967295)) {
                    local angle = ::Math.toRadians_1(((dot[5]).tofloat() + ::jfdiv(((point).tofloat() * 360.0), ((sides).tofloat()).tofloat())));
                    local radius = (((sides == 10) && ((point % 2) == 1)) ? (r / 2) : r);
                    local nextX = ::jint(x + ::jint(::Math.round_1(((radius).tofloat() * ::Math.cos_1(angle)))));
                    local nextY = ::jint(y + ::jint(::Math.round_1(((radius).tofloat() * ::Math.sin_1(angle)))));
                    if ((point > 0)) {
                        this.line_5(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB_8(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    }
}


