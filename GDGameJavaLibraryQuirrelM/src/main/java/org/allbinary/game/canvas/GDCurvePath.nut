// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
::GDCurvePath <- class(::JObject) {
    static jclassname = "GDCurvePath";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    paths = null;
    motions = null;

    function initFields_GDCurvePath() {
        this.paths = ::HashMap().jinit_HashMap_0();
        this.motions = ::WeakHashMap().jinit_WeakHashMap_0();
    }

    function jinit_GDCurvePath_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDCurvePath();
        return this;
    }
    

    function create_2(name, svg) {
        local track = ::GDCurvePath_Track().jinit_GDCurvePath_Track_0();
        track.parse_1(svg);
        this.paths.put_2(name, track);
    }
    

    function endpoint_2(name, horizontal) {
        if (!this.paths.containsKey_1(name)) {
            return 0.0;
        }
        local track = this.paths.get_1(name);
        return (horizontal ? track.x : track.y);
    }
    

    function scale_3(name, x, y) {
        local result = ::GDCurvePath_Track().jinit_GDCurvePath_Track_0();
        foreach (point in ::jforeach(this.paths.get_1(name).points)) {
            result.add_2((x * point[0]), (y * point[1]));
        }
        this.paths.put_2(name, result);
    }
    

    function assign_3(owner, name, repeat) {
        this.motions.put_2(owner, ::GDCurvePath_Motion().jinit_GDCurvePath_Motion_3(this.paths.get_1(name), owner, repeat));
    }
    

    function position_2(owner, offset) {
        if (this.motions.containsKey_1(owner)) {
            this.motions.get_1(owner).offset = offset;
        }
    }
    

    function accelerate_3(owner, target, amount) {
        if (!this.motions.containsKey_1(owner)) {
            return;
        }
        local motion = this.motions.get_1(owner);
        motion.target = target;
        motion.acceleration = ::Math.abs_1(amount);
    }
    

    function speed_1(owner) {
        return (this.motions.containsKey_1(owner) ? this.motions.get_1(owner).speed : 0);
    }
    

    function angle_1(owner) {
        return (this.motions.containsKey_1(owner) ? this.motions.get_1(owner).angle : 0);
    }
    

    function step_2(layer, delta) {
        if (!this.motions.containsKey_1(layer)) {
            return;
        }
        local motion = this.motions.get_1(layer);
        local change = ((motion.acceleration * delta) / 1000.0);
        motion.speed = (motion.speed + ::Math.max_2(-change, ::Math.min_2(change, (motion.target - motion.speed))));
        local track = motion.track;
        motion.offset = (motion.offset + ((motion.speed * delta) / 1000.0));
        if (motion.repeat) {
            motion.offset = (motion.offset - (::Math.floor_1((motion.offset / track.len())) * (track.len()).tofloat()));
        } else {
            motion.offset = ::Math.max_2(0, ::Math.min_2(track.len(), motion.offset));
        }
        local high = ::jint(track.points.size_0() - 1);
        local low = 0;
        while ((::jint(high - low) > 1)) {
            local middle = ((::jint(high + low)) / 2);
            if ((track.points.get_1(middle)[2] < motion.offset)) {
                low = middle;
            } else {
                high = middle;
            }
        }
        local a = track.points.get_1(low);
        local b = track.points.get_1(high);
        local t = (((motion.offset - a[2])) / ::Math.max_2(0.000001, (b[2] - a[2])));
        motion.angle = (::Math.toDegrees_1(::Math.atan2_2((b[1] - a[1]), (b[0] - a[0]))) + ((((motion.speed < 0) ? 180 : 0))).tofloat());
        if ((motion.angle < 0)) {
            motion.angle = (motion.angle + 360);
        }
        layer.gdObject.setX_1(::jint(::Math.round_1(((motion.x + a[0]) + (((b[0] - a[0])) * t)))));
        layer.gdObject.setY_1(::jint(::Math.round_1(((motion.y + a[1]) + (((b[1] - a[1])) * t)))));
        layer.updatePosition_0();
    }
}

::GDCurvePath_Track <- class(::JObject) {
    static jclassname = "GDCurvePath_Track";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    points = null;
    length = 0.0;
    x = 0.0;
    y = 0.0;
    cx = 0.0;
    cy = 0.0;

    function initFields_GDCurvePath_Track() {
            this.points = ::ArrayList().jinit_ArrayList_0();
            ;
            ;
            ;
            ;
            ;
    }

    function jinit_GDCurvePath_Track_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDCurvePath_Track();
        return this;
    }
        

        function add_2(x, y) {
            if (!::jcall(this.points, "isEmpty_0")) {
                this.length = ::jint(this.length + ::Math.hypot_2((x - this.x), (y - this.y)));
            }
            this.x = x;
            this.y = y;
            this.points.add_1([x, y, (this.length).tofloat()]);
        }
        

        function cubic_6(a, b, c, d, e, f) {
            local startX = this.x;
            local startY = this.y;
            for (local i = 1; (i <= 48); i += (i != 2147483647 ? 1 : -4294967295)) {
                local t = (((i).tofloat()).tofloat() / 48.0);
                local u = (1.0 - t);
                this.add_2(((((((u * u) * u) * startX) + ((((3.0 * u) * u) * t) * a)) + ((((3.0 * u) * t) * t) * c)) + (((t * t) * t) * e)), ((((((u * u) * u) * startY) + ((((3.0 * u) * u) * t) * b)) + ((((3.0 * u) * t) * t) * d)) + (((t * t) * t) * f)));
            }
            this.cx = c;
            this.cy = d;
        }
        

        function parse_1(svg) {
            local index = 0;
            local mode = 'M';
            local values = ::jnewarray(6, 0.0);
            local count = 0;
            while ((index < ::jcall(svg, "length_0"))) {
                local first = ::jcall(svg, "charAt_1", index);
                if ((::Character.isWhitespace_1(first) || (first == ','))) {
                    index += (index != 2147483647 ? 1 : -4294967295);
                    continue;
                }
                if (::Character.isLetter_1(first)) {
                    mode = first;
                    index += (index != 2147483647 ? 1 : -4294967295);
                    if (((mode == 'z') || (mode == 'Z'))) {
                        this.add_2(this.points.get_1(0)[0], this.points.get_1(0)[1]);
                    }
                    continue;
                }
                local start = index;
                if (((first == '-') || (first == '+'))) {
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                while (((index < ::jcall(svg, "length_0")) && ::Character.isDigit_1(::jcall(svg, "charAt_1", index)))) {
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
                if (((index < ::jcall(svg, "length_0")) && (::jcall(svg, "charAt_1", index) == '.'))) {
                    index += (index != 2147483647 ? 1 : -4294967295);
                    while (((index < ::jcall(svg, "length_0")) && ::Character.isDigit_1(::jcall(svg, "charAt_1", index)))) {
                        index += (index != 2147483647 ? 1 : -4294967295);
                    }
                }
                local base_ = (::Character.isLowerCase_1(mode) ? ((((count % 2) == 0) ? this.x : this.y)) : 0);
                { let jix1 = count++; values[jix1] = (base_ + ::Double.parseDouble_1(::jcall(svg, "substring_2", start, index))) };
                switch (::Character.toUpperCase_1(mode)) {
                case 'M':
                case 'L':
                        if ((count == 2)) {
                            this.add_2(values[0], values[1]);
                            count = 0;
                        }
                        break;
                case 'C':
                        if ((count == 6)) {
                            this.cubic_6(values[0], values[1], values[2], values[3], values[4], values[5]);
                            count = 0;
                        }
                        break;
                case 'S':
                        if ((count == 4)) {
                            this.cubic_6(((2.0 * this.x) - this.cx), ((2.0 * this.y) - this.cy), values[0], values[1], values[2], values[3]);
                            count = 0;
                        }
                        break;
                default:
                        throw ::IllegalArgumentException().jinit_IllegalArgumentException_1(("Unsupported SVG command " + ::jcharstr(mode)));
                }
            }
            if (((count != 0) || (this.length == 0))) {
                throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Incomplete SVG path");
            }
        }
}

::GDCurvePath_Motion <- class(::JObject) {
    static jclassname = "GDCurvePath_Motion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    track = null;
    x = 0.0;
    y = 0.0;
    repeat = false;
    speed = 0.0;
    target = 0.0;
    acceleration = 0.0;
    offset = 0.0;
    angle = 0.0;

    function initFields_GDCurvePath_Motion() {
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
        

        function jinit_GDCurvePath_Motion_3(track, layer, repeat) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDCurvePath_Motion();
            this.track = track;
            this.x = (layer.getXP_0() - track.points.get_1(0)[0]);
            this.y = (layer.getYP_0() - track.points.get_1(0)[1]);
            this.repeat = repeat;
            return this;
        }
}


