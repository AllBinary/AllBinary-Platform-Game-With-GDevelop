// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
::GDFieldPath <- class(::JObject) {
    static jclassname = "GDFieldPath";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    width = 0.0;
    height = 0.0;
    minimumLength = 0.0;
    x = null;
    y = null;
    count = 0;
    frame = 0;
    length = 0.0;
    start = false;
    vertex = false;
    done = false;
    drawing = false;
    hitX = 0.0;
    hitY = 0.0;

    function initFields_GDFieldPath() {
        ;
        ;
        ;
        this.x = ::jnewarray(32, 0.0);
        this.y = ::jnewarray(32, 0.0);
        ;
        this.frame = ::jint(-1);
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDFieldPath_3(width, height, minimumLength) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDFieldPath();
        this.width = ::Math.max_2(1, width);
        this.height = ::Math.max_2(1, height);
        this.minimumLength = minimumLength;
        return this;
    }
    

    function append_2(x, y) {
        if ((this.count == this.x.len())) {
            this.x = ::Arrays.copyOf_2(this.x, ::jint(this.count * 2));
            this.y = ::Arrays.copyOf_2(this.y, ::jint(this.count * 2));
        }
        if ((this.count > 0)) {
            this.length = ::jint(this.length + ::Math.hypot_2((this.x[::jint(this.count - 1)] - x), (this.y[::jint(this.count - 1)] - y)));
        }
        this.x[this.count] = x;
        this.y[this.count] = y;
        this.count += (this.count != 2147483647 ? 1 : -4294967295);
    }
    

    function reset_3(down, x, y) {
        this.start = false;
        this.vertex = false;
        this.done = false;
        this.drawing = down;
        this.count = 0;
        this.length = 0;
        if (down) {
            this.append_2(x, y);
        }
    }
    

    function step_4(frame, down, x, y) {
        if ((this.frame == frame)) {
            return false;
        }
        this.frame = frame;
        this.start = false;
        this.vertex = false;
        this.done = false;
        if ((!this.drawing && down)) {
            this.reset_3(true, x, y);
            this.start = true;
        } else if (this.drawing) {
            local last = ::jint(this.count - 1);
            if (((::Math.floor_1((this.width != 0 ? x / this.width : ::jfdiv(x, this.width))) != ::Math.floor_1((this.width != 0 ? this.x[last] / this.width : ::jfdiv(this.x[last], this.width)))) || (::Math.floor_1((this.height != 0 ? y / this.height : ::jfdiv(y, this.height))) != ::Math.floor_1((this.height != 0 ? this.y[last] / this.height : ::jfdiv(this.y[last], this.height)))))) {
                this.append_2(x, y);
                this.vertex = true;
            }
            if (!down) {
                this.drawing = false;
                this.done = ((this.length).tofloat() >= this.minimumLength);
                this.vertex = false;
            }
        }
        return true;
    }
    

    function condition_1(type_) {
        if (::jcall(type_, "endsWith_1", "::PathIsStarted")) {
            return this.start;
        }
        if (::jcall(type_, "endsWith_1", "::VertexIsAdded")) {
            return this.vertex;
        }
        if (::jcall(type_, "endsWith_1", "::PathIsDone")) {
            return this.done;
        }
        if (::jcall(type_, "endsWith_1", "::IsDrawingPath")) {
            return this.drawing;
        }
        if (::jcall(type_, "endsWith_1", "::PathIsLongEnough")) {
            return ((this.length).tofloat() >= this.minimumLength);
        }
        if (::jcall(type_, "endsWith_1", "::HasIntersection")) {
            return this.crossed_0();
        }
        return false;
    }
    

    function crossed_0() {
        local last = ::jint(this.count - 1);
        if ((last < 3)) {
            return false;
        }
        local ax = this.x[::jint(last - 1)];
        local ay = this.y[::jint(last - 1)];
        local dx = (this.x[last] - ax);
        local dy = (this.y[last] - ay);
        for (local i = 1; (i < ::jint(last - 1)); i++) {
            local ex = (this.x[i] - this.x[::jint(i - 1)]);
            local ey = (this.y[i] - this.y[::jint(i - 1)]);
            local divisor = ((dx * ey) - (dy * ex));
            if ((divisor == 0.0)) {
                continue;
            }
            local ux = (this.x[::jint(i - 1)] - ax);
            local uy = (this.y[::jint(i - 1)] - ay);
            local t = (divisor != 0 ? (((ux * ey) - (uy * ex))) / divisor : ::jfdiv((((ux * ey) - (uy * ex))), divisor));
            local u = (divisor != 0 ? (((ux * dy) - (uy * dx))) / divisor : ::jfdiv((((ux * dy) - (uy * dx))), divisor));
            if (((((t >= 0.0) && (t <= 1.0)) && (u >= 0.0)) && (u <= 1.0))) {
                this.hitX = (ax + (t * dx));
                this.hitY = (ay + (t * dy));
                return true;
            }
        }
        return false;
    }
    

    function intersects_3(field, x, y) {
        for (local i = 0; (i <= this.count); i += (i != 2147483647 ? 1 : -4294967295)) {
            local px = ((i == this.count) ? x : this.x[i]);
            local py = ((i == this.count) ? y : this.y[i]);
            if (::jcall(field, "contains_2", px, py)) {
                this.hitX = px;
                this.hitY = py;
                return true;
            }
        }
        return false;
    }
    

    function deposit_1(field) {
        for (local i = 1; (i < this.count); i++) {
            field.stroke_7(this.x[::jint(i - 1)], this.y[::jint(i - 1)], this.x[i], this.y[i], 10, 1.5, false);
        }
    }
    

    function display_3(layer, x, y) {
        if (!(::jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"))) {
            return;
        }
        local painter = layer.primitiveDrawing;
        painter.clearShapes_0();
        if (!this.drawing) {
            return;
        }
        for (local i = 1; (i <= this.count); i += (i != 2147483647 ? 1 : -4294967295)) {
            local px = ((i == this.count) ? x : this.x[i]);
            local py = ((i == this.count) ? y : this.y[i]);
            painter.draw_6(false, ::jint(::jd2i(this.x[::jint(i - 1)]) - layer.getXP_0()), ::jint(::jd2i(this.y[::jint(i - 1)]) - layer.getYP_0()), ::jint(::jd2i(px) - layer.getXP_0()), ::jint(::jd2i(py) - layer.getYP_0()), 4);
        }
    }
}


