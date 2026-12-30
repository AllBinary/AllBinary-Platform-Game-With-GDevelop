// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Fixed-step ground and air motion on a Tiled polygon profile. 
::GDHedgehogMotion <- class(::JObject) {
    static jclassname = "GDHedgehogMotion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    bodies = null;

    function initFields_GDHedgehogMotion() {
        this.bodies = ::IdentityHashMap().jinit_IdentityHashMap_0();
    }

    function jinit_GDHedgehogMotion_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDHedgehogMotion();
        return this;
    }
    

    function body_1(layer) {
        if (!this.bodies.containsKey_1(layer)) {
            this.bodies.put_2(layer, ::GDHedgehogMotion_Body().jinit_GDHedgehogMotion_Body_1(layer));
        }
        return this.bodies.get_1(layer);
    }
    

    function reset_0() {
        this.bodies.clear_0();
    }
    

    function control_2(layer, control) {
        local body = this.body_1(layer);
        if (::jcall("Left", "equals_1", control)) {
            body.left = true;
        } else if (::jcall("Right", "equals_1", control)) {
            body.right = true;
        } else if (::jcall("Jump", "equals_1", control)) {
            body.jump = true;
        }
    }
    

    function approach_3(value, target, change) {
        return ((value < target) ? ::Math.min_2(target, (value + change)) : ::Math.max_2(target, (value - change)));
    }
    

    function step_17(layer, state, profile, milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor) {
        local body = this.body_1(layer);
        local anyType = layer.gdObject;
        local foot = (anyType.height).tofloat();
        if (controls) {
            body.left = (((body.left ? 1 : 0) | (state.held_1("Left") ? 1 : 0)) != 0);
            body.right = (((body.right ? 1 : 0) | (state.held_1("Right") ? 1 : 0)) != 0);
            body.jump = (((body.jump ? 1 : 0) | (state.held_1("Space") ? 1 : 0)) != 0);
        }
        if (((::Math.round_1(body.x) != layer.getXP_0()) || (::Math.round_1(body.y) != layer.getYP_0()))) {
            body.x = layer.getXP_0();
            body.y = layer.getYP_0();
            body.grounded = false;
        }
        if (!body.placed) {
            body.y = (body.y - (foot - originToFoot));
            body.placed = true;
        }
        local direction = ::jint(((body.right ? 1 : 0)) - ((body.left ? 1 : 0)));
        if (((!body.jump && body.previousJump) && (body.vy < (-jump * jumpReducer)))) {
            body.vy = (-jump * jumpReducer);
        }
        local steps = ::Math.max_2(1, ::jd2i(::Math.ceil_1((::Math.min_2(100, milliseconds) / 8.0))));
        local dt = ((::Math.min_2(100, milliseconds) * 0.001) / steps);
        for (local i = 0; (i < steps); i++) {
            local bottom = (body.y + foot);
            local rate = (body.grounded ? (((direction == 0) ? friction : ((((body.vx * direction) < 0) ? braking : acceleration)))) : airAcceleration);
            if (((direction != 0) || body.grounded)) {
                body.vx = ::GDHedgehogMotion.approach_3(body.vx, ((direction).tofloat() * maxSpeed), (rate * dt));
            }
            if (((body.grounded && body.jump) && !body.previousJump)) {
                body.vy = -jump;
                body.grounded = false;
            }
            local dx = (body.vx * dt);
            body.x = (body.x + dx);
            body.vy = ::Math.min_2(fallLimit, (body.vy + (gravity * dt)));
            local dy = (body.vy * dt);
            local snap = (body.grounded ? ::Math.max_2(3, (::Math.abs_1(dx) + 1)) : 1);
            local surface = profile.support_4((body.x + sensor), bottom, snap, ::Math.max_2(snap, dy));
            if (((body.vy >= 0) && ::Double.isFinite_1(surface))) {
                body.y = (surface - foot);
                body.vy = 0;
                body.grounded = true;
            } else {
                body.grounded = false;
                body.y = (body.y + dy);
            }
        }
        anyType.setX_1(::jint(::Math.round_1(body.x)));
        anyType.setY_1(::jint(::Math.round_1(body.y)));
        layer.updatePosition_0();
        local prefix = (("__behavior." + name) + ".");
        state.variables.set_3(anyType, (prefix + "GroundSpeed"), body.vx);
        state.variables.set_3(anyType, (prefix + "SpeedX"), body.vx);
        state.variables.set_3(anyType, (prefix + "SpeedY"), body.vy);
        state.variables.set_3(anyType, (prefix + "IsOnFloor"), body.grounded);
        state.variables.set_3(anyType, (prefix + "IsJumping"), (!body.grounded && (body.vy < 0)));
        state.variables.set_3(anyType, (prefix + "IsLeftKeyPressed"), body.left);
        state.variables.set_3(anyType, (prefix + "IsRightKeyPressed"), body.right);
        body.previousJump = body.jump;
        body.left = false;
        body.right = false;
        body.jump = false;
    }
}

::GDHedgehogMotion_Body <- class(::JObject) {
    static jclassname = "GDHedgehogMotion_Body";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    x = 0.0;
    y = 0.0;
    vx = 0.0;
    vy = 0.0;
    grounded = false;
    placed = false;
    left = false;
    right = false;
    jump = false;
    previousJump = false;

    function initFields_GDHedgehogMotion_Body() {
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
        

        function jinit_GDHedgehogMotion_Body_1(layer) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDHedgehogMotion_Body();
            this.x = (layer.getXP_0()).tofloat();
            this.y = (layer.getYP_0()).tofloat();
            return this;
        }
}

::GDHedgehogMotion_Profile <- class(::JObject) {
    static jclassname = "GDHedgehogMotion_Profile";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    edges = null;

    function initFields_GDHedgehogMotion_Profile() {
            this.edges = ::ArrayList().jinit_ArrayList_0();
    }
        

        function jinit_GDHedgehogMotion_Profile_1(encoded) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDHedgehogMotion_Profile();
            local index = 0;
            while ((index < ::jcall(encoded, "length_0"))) {
                local edge = ::jnewarray(4, 0);
                for (local i = 0; (i < edge.len()); i++) {
                    local end = ::jcall(encoded, "indexOf_2", ',', index);
                    edge[i] = ::Integer.parseInt_1(::jcall(encoded, "substring_2", index, end));
                    index = ::jint(end + 1);
                }
                this.edges.add_1(edge);
            }
            return this;
        }
        

        function support_4(x, bottom, above, below) {
            local nearest = ::Double.staticGet_POSITIVE_INFINITY();
            for (local i = 0; (i < this.edges.size_0()); i++) {
                local edge = this.edges.get_1(i);
                if (((x < (edge[0]).tofloat()) || (x >= (edge[2]).tofloat()))) {
                    continue;
                }
                local y = ((edge[1]).tofloat() + ::jfdiv((((x - (edge[0]).tofloat())) * ((::jint(edge[3] - edge[1]))).tofloat()), (((::jint(edge[2] - edge[0]))).tofloat()).tofloat()));
                if ((((bottom - above) <= y) && (y <= (bottom + below)))) {
                    nearest = ::Math.min_2(nearest, y);
                }
            }
            return nearest;
        }
}


