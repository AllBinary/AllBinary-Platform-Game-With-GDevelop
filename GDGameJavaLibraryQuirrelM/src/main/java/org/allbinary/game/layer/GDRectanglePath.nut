// Generated Code Do Not Modify
// package org.allbinary.game.layer
#allow-switch-statement

// Clockwise phase follows the four edge durations, with a movable origin. 
::GDRectanglePath <- class(::JObject) {
    static jclassname = "GDRectanglePath";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDRectanglePath"];
    left = 0.0;
    right = 0.0;
    top = 0.0;
    bottom = 0.0;
    horizontal = 0.0;
    vertical = 0.0;
    progress = 0.0;
    easing = null;
    previousX = 0;
    previousY = 0;
    clockwise = false;

    function initFields_GDRectanglePath() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.easing = "";
        ;
        ;
        ;
    }
    function staticGet_EMPTY() {
        if (::GDRectanglePath.jclinitstate[0] != 3) {
            ::jclinit(::GDRectanglePath);
            if (!("GDRectanglePath.EMPTY" in ::jstatic)) {
                ::jstatic["GDRectanglePath.EMPTY"] <- null;
                ::jstatic["GDRectanglePath.EMPTY"] <- ::GDRectanglePath().jinit_GDRectanglePath_0();
            }
        }
        return ::jstatic["GDRectanglePath.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDRectanglePath.jclinitstate[0] != 3) ::jclinit(::GDRectanglePath);
        ::jstatic["GDRectanglePath.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDRectanglePath, ["EMPTY"]);
    }
    

    function jinit_GDRectanglePath_0() {
        if (::GDRectanglePath.jclinitstate[0] != 3) ::jclinit(::GDRectanglePath);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRectanglePath();
        return this;
    }
    

    function jinit_GDRectanglePath_8(layer, width, height, horizontal, vertical, clockwise, corner, easing) {
        if (::GDRectanglePath.jclinitstate[0] != 3) ::jclinit(::GDRectanglePath);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDRectanglePath();
        this.previousX = layer.getXP_0();
        this.previousY = layer.getYP_0();
        this.left = ((this.previousX).tofloat() - ((::jcall(corner, "contains_1", "right") ? width : 0)));
        this.top = ((this.previousY).tofloat() - ((::jcall(corner, "startsWith_1", "Bottom") ? height : 0)));
        this.right = (this.left + width);
        this.bottom = (this.top + height);
        this.horizontal = ::Math.max_2(0.001, horizontal);
        this.vertical = ::Math.max_2(0.001, vertical);
        this.clockwise = clockwise;
        this.easing = easing;
        this.corner_1(corner);
        return this;
    }
    

    function duration_0() {
        return (2.0 * ((this.horizontal + this.vertical)));
    }
    

    function nearestCorner_2(x, y) {
        local rightSide = (::Math.abs_1((this.right - x)) < ::Math.abs_1((this.left - x)));
        local bottomSide = (::Math.abs_1((this.bottom - y)) < ::Math.abs_1((this.top - y)));
        if (bottomSide) {
            this.corner_1((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            this.corner_1((rightSide ? "Top-right corner" : "Top-left corner"));
        }
    }
    

    function corner_1(corner) {
        switch (corner) {
        case "Top-right corner":
                this.progress = ::jfdiv(this.horizontal, this.duration_0());
                break;
        case "Bottom-right corner":
                this.progress = 0.5;
                break;
        case "Bottom-left corner":
                this.progress = (0.5 + ::jfdiv(this.horizontal, this.duration_0()));
                break;
        default:
                this.progress = 0.0;
        }
    }
    

    function edge_0() {
        local t = (this.progress * this.duration_0());
        if ((t < this.horizontal)) {
            return 0;
        }
        if ((t < (this.horizontal + this.vertical))) {
            return 1;
        }
        if ((t < ((2.0 * this.horizontal) + this.vertical))) {
            return 2;
        }
        return 3;
    }
    

    function matches_1(condition) {
        local edge = this.edge_0();
        local moving = ((::jint(edge + ((this.clockwise ? 0 : 2)))) % 4);
        switch (condition) {
        case "IsMovingClockwise":
                return this.clockwise;
        case "IsMovingRight":
                return (moving == 0);
        case "IsMovingDown":
                return (moving == 1);
        case "IsMovingLeft":
                return (moving == 2);
        case "IsMovingUp":
                return (moving == 3);
        case "IsOnTop":
                return (edge == 0);
        case "IsOnRight":
                return (edge == 1);
        case "IsOnBottom":
                return (edge == 2);
        case "IsOnLeft":
                return (edge == 3);
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(condition);
        }
    }
    

    function value_1(property) {
        switch (property) {
        case "HorizontalEdgeDuration":
                return this.horizontal;
        case "VerticalEdgeDuration":
                return this.vertical;
        case "Left":
                return this.left;
        case "Right":
                return this.right;
        case "Top":
                return this.top;
        case "Bottom":
                return this.bottom;
        case "Width":
                return (this.right - this.left);
        case "Height":
                return (this.bottom - this.top);
        case "LoopDuration":
                return this.duration_0();
        case "CurrentTime":
                return (this.progress * this.duration_0());
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(property);
        }
    }
    

    function toggle_0() {
        this.clockwise = !this.clockwise;
    }
    

    function set_2(property, value) {
        switch (property) {
        case "SetLeft":
                this.left = value;
                break;
        case "SetRight":
                this.right = value;
                break;
        case "SetTop":
                this.top = value;
                break;
        case "SetBottom":
                this.bottom = value;
                break;
        case "SetHorizontalEdgeDuration":
                this.horizontal = ::Math.max_2(0.001, value);
                break;
        case "SetVerticalEdgeDuration":
                this.vertical = ::Math.max_2(0.001, value);
                break;
        default:
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(property);
        }
    }
    

    function ease_1(t) {
        if (::jcall("easeInOutSine", "equals_1", this.easing)) {
            return (((1.0 - ::Math.cos_1((::Math.staticGet_PI() * t)))) * 0.5);
        }
        if (::jcall("easeInOutBack", "equals_1", this.easing)) {
            local s = (1.70158 * 1.525);
            local x = ((t < 0.5) ? (2.0 * t) : ((2.0 * t) - 2.0));
            return ((t < 0.5) ? (((x * x) * (((((s + 1.0)) * x) - s))) / (2.0).tofloat()) : (((((x * x) * (((((s + 1.0)) * x) + s))) + 2.0)) / (2.0).tofloat()));
        }
        if (::jcall("easeInOutQuad", "equals_1", this.easing)) {
            return ((t < 0.5) ? ((2.0 * t) * t) : (1.0 - ((2.0 * ((1.0 - t))) * ((1.0 - t)))));
        }
        return t;
    }
    

    function step_2(layer, millis) {
        if ((this == ::GDRectanglePath.staticGet_EMPTY())) {
            return;
        }
        local dx = ::jint(layer.getXP_0() - this.previousX);
        local dy = ::jint(layer.getYP_0() - this.previousY);
        this.left = (this.left + (dx).tofloat());
        this.right = (this.right + (dx).tofloat());
        this.top = (this.top + (dy).tofloat());
        this.bottom = (this.bottom + (dy).tofloat());
        local time = (this.duration_0() * this.progress);
        local edge = this.edge_0();
        local x = this.left;
        local y = this.top;
        local width = (this.right - this.left);
        local height = (this.bottom - this.top);
        switch (edge) {
        case 0:
                x = (x + (width * this.ease_1((this.horizontal != 0 ? time / this.horizontal : ::jfdiv(time, this.horizontal)))));
                break;
        case 1:
                x = this.right;
                y = (y + (height * this.ease_1((this.vertical != 0 ? ((time - this.horizontal)) / this.vertical : ::jfdiv(((time - this.horizontal)), this.vertical)))));
                break;
        case 2:
                y = this.bottom;
                x = (this.right - (width * this.ease_1((this.horizontal != 0 ? (((time - this.horizontal) - this.vertical)) / this.horizontal : ::jfdiv((((time - this.horizontal) - this.vertical)), this.horizontal)))));
                break;
        case 3:
                y = (this.bottom - (height * this.ease_1((this.vertical != 0 ? (((time - (2.0 * this.horizontal)) - this.vertical)) / this.vertical : ::jfdiv((((time - (2.0 * this.horizontal)) - this.vertical)), this.vertical)))));
                break;
        default:
                throw ::IllegalStateException().jinit_IllegalStateException_0();
        }
        this.previousX = ::jint(::Math.round_1(x));
        this.previousY = ::jint(::Math.round_1(y));
        layer.gdObject.setX_1(this.previousX);
        layer.gdObject.setY_1(this.previousY);
        layer.updatePosition_0();
        this.progress = (this.progress + ::jfdiv((((((this.clockwise ? 1 : ::jint(-1))) * millis)).tofloat()).tofloat(), ((1000.0 * this.duration_0()))));
        this.progress = (this.progress - ::Math.floor_1(this.progress));
    }
}


