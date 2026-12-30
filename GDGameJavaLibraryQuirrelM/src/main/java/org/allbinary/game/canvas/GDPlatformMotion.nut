// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
::GDPlatformMotion <- class(::JObject) {
    static jclassname = "GDPlatformMotion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDPlatformMotion"];
    bodies = null;
    bounds = null;
    surfaces = null;
    ladders = null;

    function initFields_GDPlatformMotion() {
        this.bodies = ::WeakHashMap().jinit_WeakHashMap_0();
        this.bounds = ::IdentityHashMap().jinit_IdentityHashMap_0();
        this.surfaces = ::ArrayList().jinit_ArrayList_0();
        this.ladders = ::ArrayList().jinit_ArrayList_0();
    }

    function jinit_GDPlatformMotion_0() {
        if (::GDPlatformMotion.jclinitstate[0] != 3) ::jclinit(::GDPlatformMotion);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPlatformMotion();
        return this;
    }
    function staticGet_WHOLE_OBJECT() {
        if (::GDPlatformMotion.jclinitstate[0] != 3) {
            ::jclinit(::GDPlatformMotion);
            if (!("GDPlatformMotion.WHOLE_OBJECT" in ::jstatic)) {
                ::jstatic["GDPlatformMotion.WHOLE_OBJECT"] <- null;
                ::jstatic["GDPlatformMotion.WHOLE_OBJECT"] <- ::jnewarray(0, 0);
            }
        }
        return ::jstatic["GDPlatformMotion.WHOLE_OBJECT"];
    }
    function staticSet_WHOLE_OBJECT(value) {
        if (::GDPlatformMotion.jclinitstate[0] != 3) ::jclinit(::GDPlatformMotion);
        ::jstatic["GDPlatformMotion.WHOLE_OBJECT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDPlatformMotion, ["WHOLE_OBJECT"]);
    }
    

    function body_1(layer) {
        if (!this.bodies.containsKey_1(layer)) {
            this.bodies.put_2(layer, ::GDPlatformMotion_Body().jinit_GDPlatformMotion_Body_0());
        }
        return this.bodies.get_1(layer);
    }
    

    function reset_0() {
        this.surfaces.clear_0();
        this.ladders.clear_0();
        this.bodies.clear_0();
        this.bounds.clear_0();
    }
    

    function beginFrame_0() {
        this.surfaces.clear_0();
        this.ladders.clear_0();
    }
    

    function addLadders_1(platforms) {
        this.ladders.add_1(platforms);
    }
    

    function addLadders_2(platforms, rectangles) {
        this.addLadders_1(platforms);
        this.bounds.put_2(platforms, rectangles);
    }
    

    function addJumpThroughTiles_2(platforms, rectangles) {
        this.addSurfaces_2(platforms, rectangles);
        for (local i = 0; (i < platforms.size_0()); i++) {
            this.jumpThrough_2(platforms.get_1(i), true);
        }
    }
    

    function onLadder_1(layer) {
        return this.body_1(layer).climbing;
    }
    

    function nearLadder_1(layer) {
        local mid = ::jint(layer.getXP_0() + (layer.gdObject.width / 2));
        foreach (list in ::jforeach(this.ladders)) {
            for (local i = 0; (i < list.size_0()); i++) {
                local ladder = list.get_1(i);
                if (ladder.isDestroyed_0()) {
                    continue;
                }
                if (this.bounds.containsKey_1(list)) {
                    local rectangles = this.bounds.get_1(list);
                    for (local r = 0; (r < rectangles.len()); r += (r <= 2147483643 ? 4 : 4 - 4294967296)) {
                        local left = ::jint(ladder.getXP_0() + rectangles[r]);
                        local top = ::jint(ladder.getYP_0() + rectangles[::jint(r + 1)]);
                        if (((((mid >= left) && (mid < ::jint(left + rectangles[::jint(r + 2)]))) && (layer.getY2_0() > top)) && (layer.getYP_0() < ::jint(top + rectangles[::jint(r + 3)])))) {
                            return true;
                        }
                    }
                    continue;
                }
                if (((((mid >= ladder.getXP_0()) && (mid < ladder.getX2_0())) && (layer.getY2_0() > ladder.getYP_0())) && (layer.getYP_0() < ladder.getY2_0()))) {
                    return true;
                }
            }
        }
        return false;
    }
    

    function addSurfaces_1(platforms) {
        this.surfaces.add_1(platforms);
    }
    

    function contains_3(target, x, y) {
        foreach (list in ::jforeach(this.bounds.keySet_0())) {
            if (!::jcall(list, "contains_1", target)) {
                continue;
            }
            local rectangles = this.bounds.get_1(list);
            for (local r = 0; (r < rectangles.len()); r += (r <= 2147483643 ? 4 : 4 - 4294967296)) {
                local left = ::jint(target.getXP_0() + rectangles[r]);
                local top = ::jint(target.getYP_0() + rectangles[::jint(r + 1)]);
                if (((((x >= left) && (x < ::jint(left + rectangles[::jint(r + 2)]))) && (y >= top)) && (y < ::jint(top + rectangles[::jint(r + 3)])))) {
                    return true;
                }
            }
            return false;
        }
        return ((((x >= target.getXP_0()) && (x < target.getX2_0())) && (y >= target.getYP_0())) && (y < target.getY2_0()));
    }
    

    function addSurfaces_2(platforms, rectangles) {
        this.addSurfaces_1(platforms);
        this.bounds.put_2(platforms, rectangles);
    }
    

    function falling_1(layer) {
        return (this.body_1(layer).vy > 0.0);
    }
    

    function grounded_1(layer) {
        return this.body_1(layer).grounded;
    }
    

    function markFootOrigin_1(layer) {
        this.body_1(layer).footOrigin = true;
    }
    

    function canJump_1(layer) {
        local body = this.body_1(layer);
        return (!body.paused && ((body.canJump || (body.remainingMillis > 0))));
    }
    

    function allowJump_1(layer) {
        this.body_1(layer).canJump = true;
    }
    

    function jumpSpeed_1(layer) {
        return this.body_1(layer).jumpSpeed;
    }
    

    function configureEvaluator_6(characters, gravity, maxFall, maxSpeed, sustain, height) {
        for (local index = 0; (index < characters.size_0()); index++) {
            local layer = characters.get_1(index);
            local body = this.body_1(layer);
            if (body.evaluator) {
                continue;
            }
            body.evaluator = true;
            body.gravity = gravity;
            body.maxFall = maxFall;
            body.maxSpeed = maxSpeed;
            this.setJumpSustain_2(layer, sustain);
            this.jumpHeight_2(layer, height);
        }
    }
    

    function gravity_1(layer) {
        return this.body_1(layer).gravity;
    }
    

    function maxFall_1(layer) {
        return this.body_1(layer).maxFall;
    }
    

    function sustain_1(layer) {
        return this.body_1(layer).sustainDuration;
    }
    

    function gravity_2(layer, value) {
        local body = this.body_1(layer);
        body.gravity = ::Math.max_2(0, value);
        body.customGravity = true;
    }
    

    function maxFall_2(layer, value) {
        local body = this.body_1(layer);
        body.maxFall = ::Math.max_2(0, value);
        body.customMaxFall = true;
    }
    

    function sustain_2(layer, value) {
        local body = this.body_1(layer);
        body.sustainDuration = ::Math.max_2(0, value);
        body.customSustain = true;
    }
    

    function jumpHeight_2(layer, height) {
        local body = this.body_1(layer);
        this.jumpSpeed_2(layer, ::GDPlatformerTrajectory.speedForHeight_4(height, body.sustainDuration, body.gravity, body.maxFall));
    }
    

    function drawJump_2(layer, painter) {
        local body = this.body_1(layer);
        local frequency = 30;
        local samples = ::jint(3 * frequency);
        local x = ::jnewarray(samples, 0);
        local held = ::jnewarray(samples, 0);
        local released = ::jnewarray(samples, 0);
        local speed = this.maximumSpeed_1(layer);
        for (local index = 0; (index < samples); index++) {
            local time = ::jfdiv((index).tofloat(), ((frequency).tofloat()).tofloat());
            x[index] = ::jint(::Math.round_1((speed * time)));
            held[index] = ::jint(::Math.round_1(::GDPlatformerTrajectory.jumpY_5(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)));
            released[index] = ::jint(::Math.round_1(::GDPlatformerTrajectory.jumpY_5(time, 0, body.jumpSpeed, body.gravity, body.maxFall)));
        }
        painter.drawBand_3(x, held, released);
    }
    

    function evaluateJump_4(layer, property, value, sustain) {
        local body = this.body_1(layer);
        local speed = body.jumpSpeed;
        if (::jcall(property, "equals_1", "JumpY")) {
            return ::GDPlatformerTrajectory.jumpY_5(value, sustain, speed, body.gravity, body.maxFall);
        }
        if ((::jcall(property, "equals_1", "JumpPeakTime") || ::jcall(property, "equals_1", "JumpPeakY"))) {
            local peak = ::GDPlatformerTrajectory.peakTime_4(sustain, speed, body.gravity, body.maxFall);
            return (::jcall(property, "equals_1", "JumpPeakTime") ? peak : ::GDPlatformerTrajectory.jumpY_5(peak, sustain, speed, body.gravity, body.maxFall));
        }
        return ::GDPlatformerTrajectory.crossingTime_6(value, ::jcall(property, "equals_1", "JumpDownTime"), sustain, speed, body.gravity, body.maxFall);
    }
    

    function jumpSpeed_2(layer, value) {
        local body = this.body_1(layer);
        body.jumpSpeed = ::Math.max_2(0, value);
        body.customJumpSpeed = true;
    }
    

    function coyoteTime_2(layer, seconds) {
        local body = this.body_1(layer);
        if (body.initialStep) {
            body.canJump = false;
        }
        body.graceMillis = ::Math.max_2(0, ::Math.round_1((seconds * 1000.0)));
    }
    

    function canCoyoteJump_1(layer) {
        return (this.body_1(layer).remainingMillis > 0);
    }
    

    function jumping_1(layer) {
        return (!this.onLadder_1(layer) && (this.body_1(layer).vy < 0.0));
    }
    

    function hasBodies_0() {
        return !::jcall(this.bodies, "isEmpty_0");
    }
    

    function usesLayerBounds_1(layer) {
        return (this.bodies.containsKey_1(layer) && (this.body_1(layer).maxSpeed > 0.0));
    }
    

    function horizontalSpeed_1(layer) {
        return this.body_1(layer).vx;
    }
    

    function moving_1(layer) {
        local body = this.body_1(layer);
        return (((body.vx != 0) || (body.vy != 0)) || (body.move != 0));
    }
    

    function movingEvenALittle_1(layer) {
        local body = this.body_1(layer);
        return ((body.vx != 0) || (body.vy != 0));
    }
    

    function setMaximumSpeed_2(layer, value) {
        { let jso1 = this.body_1(layer); jso1.speedLimit = ::Math.max_2(0, value) };
    }
    

    function maximumSpeed_1(layer) {
        local body = this.body_1(layer);
        return ((body.speedLimit >= 0) ? body.speedLimit : body.maxSpeed);
    }
    

    function ignoreControls_2(layer, ignore) {
        this.body_1(layer).ignoreControls = ignore;
    }
    

    function jumpThrough_2(layer, jumpThrough) {
        this.body_1(layer).jumpThrough = jumpThrough;
    }
    

    function active_2(layer, active) {
        this.body_1(layer).paused = !active;
    }
    

    function configureDive_4(layer, speed, gravity, limit) {
        local body = this.body_1(layer);
        body.diveSpeed = speed;
        body.diveGravity = gravity;
        body.diveLimit = limit;
    }
    

    function configureDash_7(layer, initial, acceleration, maximum, gravity, minimumTime, maximumTime) {
        local body = this.body_1(layer);
        body.dashInitial = initial;
        body.dashAcceleration = acceleration;
        body.dashMax = maximum;
        body.dashGravity = gravity;
        body.minDuration = minimumTime;
        body.maxDuration = maximumTime;
    }
    

    function dash_1(layer) {
        this.body_1(layer).dashHeld = true;
    }
    

    function dive_1(layer) {
        local body = this.body_1(layer);
        if ((((!body.paused && !body.grounded) && !body.diving) && (body.vy != 0))) {
            body.requestDive = true;
        }
    }
    

    function setJumpSustain_2(layer, seconds) {
        local body = this.body_1(layer);
        if (!body.customSustain) {
            body.sustainDuration = ::Math.max_2(0, seconds);
        }
    }
    

    function mapControls_6(layer, up, left, down, right, jump) {
        { let jso1 = this.body_1(layer); jso1.controls = [up, left, down, right, jump] };
    }
    

    function remappedControls_3(layer, state, defaults) {
        local body = this.body_1(layer);
        if ((body.controls.len() == 0)) {
            if (defaults) {
                this.defaultControls_2(layer, state);
            }
            return;
        }
        if ((body.ignoreControls || body.paused)) {
            return;
        }
        if (state.held_1(body.controls[0])) {
            this.control_2(layer, "Up");
        }
        if (state.held_1(body.controls[1])) {
            this.control_2(layer, "Left");
        }
        if (state.held_1(body.controls[2])) {
            this.control_2(layer, "Down");
        }
        if (state.held_1(body.controls[3])) {
            this.control_2(layer, "Right");
        }
        body.jumpHeld = state.held_1(body.controls[4]);
        if (state.justPressed_1(body.controls[4])) {
            this.control_2(layer, "Jump");
        }
    }
    

    function defaultControls_2(layer, state) {
        local body = this.body_1(layer);
        if ((body.ignoreControls || body.paused)) {
            return;
        }
        if (!::jcall(this.ladders, "isEmpty_0")) {
            if (state.held_1("Up")) {
                this.control_2(layer, "Up");
            }
            if (state.held_1("Down")) {
                this.control_2(layer, "Down");
            }
        }
        if (state.held_1("Left")) {
            this.control_2(layer, "Left");
        }
        if (state.held_1("Right")) {
            this.control_2(layer, "Right");
        }
        body.jumpHeld = ((state.held_1("Space") || state.held_1("Up")) || state.held_1("LShift"));
        if (((state.justPressed_1("Space") || state.justPressed_1("Up")) || state.justPressed_1("LShift"))) {
            this.control_2(layer, "Jump");
        }
    }
    

    function touchControls_5(layer, state, mapper, sticks, buttons) {
        local body = this.body_1(layer);
        if ((body.paused || !state.enabled_2(layer, mapper))) {
            body.touchJumpHeld = false;
            return;
        }
        for (local i = 0; (i < sticks.size_0()); i++) {
            local stick = sticks.get_1(i);
            if ((state.joystick_2(stick, false) <= 0.2)) {
                continue;
            }
            local direction = state.joystick_2(stick, true);
            local angle = ::Math.abs_1(direction);
            if ((angle < 67.5)) {
                this.control_2(layer, "Right");
            }
            if ((angle > 112.5)) {
                this.control_2(layer, "Left");
            }
            if (((!::jcall(this.ladders, "isEmpty_0") && (angle > 22.5)) && (angle < 157.5))) {
                this.control_2(layer, ((direction < 0.0) ? "Up" : "Down"));
            }
            break;
        }
        local pressed = state.pressingAny_1(buttons);
        if ((pressed && !body.touchJumpHeld)) {
            this.control_2(layer, "Jump");
        }
        body.touchJumpHeld = pressed;
        body.jumpHeld = (((body.jumpHeld ? 1 : 0) | (pressed ? 1 : 0)) != 0);
    }
    

    function control_2(layer, command) {
        local body = this.body_1(layer);
        if (::jcall("Jump", "equalsIgnoreCase_1", command)) {
            body.jump = true;
            body.jumpHeld = true;
        }
        if (::jcall("Ladder", "equalsIgnoreCase_1", command)) {
            body.grabLadder = true;
        }
        if (::jcall("Up", "equalsIgnoreCase_1", command)) {
            body.climb = ::jint(-1);
        }
        if (::jcall("Down", "equalsIgnoreCase_1", command)) {
            body.climb = 1;
        }
        if (::jcall("Right", "equalsIgnoreCase_1", command)) {
            body.move++;
        }
        if (::jcall("Left", "equalsIgnoreCase_1", command)) {
            body.move--;
        }
    }
    

    function step_8(layer, elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration) {
        if (((elapsed <= 0) || layer.isDestroyed_0())) {
            return;
        }
        local body = this.body_1(layer);
        if (!body.customJumpSpeed) {
            body.jumpSpeed = jump;
        }
        if (!body.customGravity) {
            body.gravity = gravity;
        }
        if (!body.customMaxFall) {
            body.maxFall = maxFall;
        }
        if (body.paused) {
            return;
        }
        body.maxSpeed = maxSpeed;
        local limit = this.maximumSpeed_1(layer);
        local seconds = (::Math.min_2(elapsed, 100) / 1000.0);
        if ((body.remainingMillis > 0)) {
            body.remainingMillis = ::Math.max_2(0, (body.remainingMillis - elapsed));
        }
        local ladder = (((!::jcall(this.ladders, "isEmpty_0") && (((body.climbing || body.grabLadder) || (body.climb != 0))))) && this.nearLadder_1(layer));
        body.climbing = (ladder && ((!body.jump || (body.climb != 0))));
        body.grabLadder = false;
        if (body.climbing) {
            body.jump = false;
            body.canJump = true;
            body.sustainLeft = 0;
        }
        local takingOff = (((body.canJump || (body.remainingMillis > 0))) && body.jump);
        if (takingOff) {
            body.remainingMillis = 0;
            body.vy = -body.jumpSpeed;
            if (body.evaluator) {
                body.flightTime = 0;
                body.flightSpeed = body.jumpSpeed;
                body.flightSustain = body.sustainDuration;
            }
            body.sustainLeft = body.sustainDuration;
            body.canJump = false;
        }
        body.jump = false;
        if ((!body.dashing && (body.move != 0))) {
            body.facing = ((body.move < 0) ? ::jint(-1) : 1);
        }
        if (((body.dashHeld && body.dashReady) && (body.maxDuration > 0))) {
            body.dashReady = false;
            body.dashing = true;
            body.dashTime = 0;
            body.vx = (body.facing * body.dashInitial);
            body.vy = 0;
            body.remainderY = 0;
        }
        if ((body.dashing && (((body.requestDive || (body.dashTime >= body.maxDuration)) || ((!body.dashHeld && (body.dashTime >= body.minDuration))))))) {
            body.dashing = false;
        }
        if (((!body.dashHeld && body.grounded) && !body.dashing)) {
            body.dashReady = true;
        }
        body.dashHeld = false;
        if (body.dashing) {
            body.dashTime = (body.dashTime + seconds);
            body.vx = (body.facing * ::Math.min_2(body.dashMax, (::Math.abs_1(body.vx) + (body.dashAcceleration * seconds))));
        } else if ((body.move != 0)) {
            body.vx = ::Math.max_2(-limit, ::Math.min_2(limit, (body.vx + ((::Math.signum_1(body.move) * acceleration) * seconds))));
        } else {
            body.vx = (::Math.signum_1(body.vx) * ::Math.max_2(0, (::Math.abs_1(body.vx) - (deceleration * seconds))));
        }
        body.move = 0;
        if ((body.requestDive && (body.diveLimit > 0))) {
            body.diving = true;
            body.remainingMillis = 0;
            body.canJump = false;
            body.vy = body.diveSpeed;
            body.remainderY = 0;
        }
        body.requestDive = false;
        if ((!body.jumpHeld && body.evaluator)) {
            body.flightSustain = ::Math.min_2(body.flightTime, body.flightSustain);
        }
        if ((((!body.jumpHeld || (body.vy >= 0)) || body.dashing) || body.diving)) {
            body.sustainLeft = 0;
        }
        body.jumpHeld = false;
        local sustained = ::Math.min_2(seconds, body.sustainLeft);
        body.sustainLeft = (body.sustainLeft - sustained);
        body.remainderX = (body.remainderX + (body.vx * seconds));
        if (((((body.evaluator && (body.flightSpeed > 0)) && !body.diving) && !body.dashing) && !body.climbing)) {
            local before = ::GDPlatformerTrajectory.jumpY_5(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.flightTime = (body.flightTime + seconds);
            local after = ::GDPlatformerTrajectory.jumpY_5(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall);
            body.vy = (seconds != 0 ? ((after - before)) / seconds : ::jfdiv(((after - before)), seconds));
            body.remainderY = (body.remainderY + (after - before));
        } else {
            body.flightSpeed = 0;
            body.vy = (body.diving ? ::Math.min_2(body.diveLimit, (body.vy + (body.diveGravity * seconds))) : ::Math.min_2(body.maxFall, (body.vy + (((body.dashing ? body.dashGravity : body.gravity)) * ((seconds - sustained))))));
            if (body.climbing) {
                body.vy = (body.climb * limit);
            }
            body.remainderY = (body.remainderY + (body.vy * seconds));
        }
        body.climb = 0;
        local dx = ::jint(body.remainderX);
        local dy = ::jint(body.remainderY);
        body.remainderX = (body.remainderX - dx);
        body.remainderY = (body.remainderY - dy);
        local x = ::jint(layer.getXP_0() + dx);
        local y = ::jint(layer.getYP_0() + dy);
        local height = ::jint(layer.getY2_0() - layer.getYP_0());
        local wasGrounded = body.grounded;
        body.grounded = false;
        foreach (platforms in ::jforeach(this.surfaces)) {
            local fixed = this.bounds.getOrDefault_2(platforms, ::GDPlatformMotion.staticGet_WHOLE_OBJECT());
            for (local i = 0; (i < platforms.size_0()); i++) {
                local platform = platforms.get_1(i);
                if (((platform == layer) || platform.isDestroyed_0())) {
                    continue;
                }
                local field = (platform.field != ::GDMarchingField.staticGet_EMPTY());
                local grid = (platform.grid != ::GDMutableGrid.staticGet_EMPTY());
                local rectangles = (field ? platform.field.hitboxes_0() : (grid ? platform.grid.bounds : fixed));
                local whole = (rectangles.len() == 0);
                if ((((field || grid)) && whole)) {
                    continue;
                }
                for (local r = 0; (r < ::Math.max_2(4, rectangles.len())); r += (r <= 2147483643 ? 4 : 4 - 4294967296)) {
                    local left = ::jint(((field ? 0 : platform.getXP_0())) + ((whole ? 0 : rectangles[r])));
                    local right = (whole ? platform.getX2_0() : ::jint(left + rectangles[::jint(r + 2)]));
                    if (((x >= right) || (::jint(layer.getX2_0() + dx) <= left))) {
                        continue;
                    }
                    local top = ::jint(((field ? 0 : platform.getYP_0())) + ((whole ? 0 : rectangles[::jint(r + 1)])));
                    local bottom = (whole ? platform.getY2_0() : ::jint(top + rectangles[::jint(r + 3)]));
                    local footAtTop = ((body.initialStep && body.footOrigin) && (layer.getYP_0() == top));
                    local startsOnFloor = (((((body.initialStep || grid)) && !this.body_1(platform).jumpThrough) && ((footAtTop || (::jint(layer.getYP_0() + (height / 2)) <= top)))) && (layer.getY2_0() > top));
                    if ((((body.vy >= 0) && (((layer.getY2_0() <= top) || startsOnFloor))) && (::jint(y + height) >= top))) {
                        y = ::jint(top - height);
                        body.flightSpeed = 0;
                        body.grounded = true;
                        body.diving = false;
                        body.canJump = true;
                        body.vy = 0;
                        body.remainderY = 0;
                    } else if ((((!this.body_1(platform).jumpThrough && (body.vy < 0)) && (layer.getYP_0() >= bottom)) && (y <= bottom))) {
                        y = bottom;
                        body.flightSpeed = 0;
                        body.vy = 0;
                        body.remainderY = 0;
                    }
                }
            }
        }
        if (body.grounded) {
            body.remainingMillis = 0;
        } else if (((wasGrounded && !takingOff) && (body.graceMillis >= 0))) {
            body.canJump = false;
            body.remainingMillis = body.graceMillis;
        }
        body.initialStep = false;
        layer.setPosition_3(x, y, layer.getZP_0());
        layer.updateGDObject_1(elapsed);
    }
}

::GDPlatformMotion_Body <- class(::JObject) {
    static jclassname = "GDPlatformMotion_Body";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    controls = null;
    vx = 0.0;
    vy = 0.0;
    remainderX = 0.0;
    remainderY = 0.0;
    grounded = false;
    footOrigin = false;
    graceMillis = 0;
    remainingMillis = 0;
    initialStep = false;
    paused = false;
    canJump = false;
    jump = false;
    jumpHeld = false;
    touchJumpHeld = false;
    jumpSpeed = 0.0;
    customJumpSpeed = false;
    evaluator = false;
    customSustain = false;
    gravity = 0.0;
    maxFall = 0.0;
    customGravity = false;
    customMaxFall = false;
    flightTime = 0.0;
    flightSpeed = 0.0;
    flightSustain = 0.0;
    sustainLeft = 0.0;
    sustainDuration = 0.0;
    diving = false;
    requestDive = false;
    dashHeld = false;
    dashing = false;
    dashReady = false;
    facing = 0;
    dashTime = 0.0;
    dashInitial = 0.0;
    dashAcceleration = 0.0;
    dashMax = 0.0;
    dashGravity = 0.0;
    minDuration = 0.0;
    maxDuration = 0.0;
    diveSpeed = 0.0;
    diveGravity = 0.0;
    diveLimit = 0.0;
    move = 0;
    speedLimit = 0.0;
    maxSpeed = 0.0;
    ignoreControls = false;
    jumpThrough = false;
    climbing = false;
    grabLadder = false;
    climb = 0;

    function initFields_GDPlatformMotion_Body() {
            this.controls = ::jnewarray(0, null);
            ;
            ;
            ;
            ;
            ;
            ;
            this.graceMillis = ::jint(-1);
            ;
            this.initialStep = true;
            ;
            this.canJump = true;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            this.gravity = 1000.0;
            this.maxFall = 700.0;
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
            this.dashReady = true;
            this.facing = 1;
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
            this.speedLimit = (::jint(-1)).tofloat();
            ;
            ;
            ;
            ;
            ;
            ;
    }

    function jinit_GDPlatformMotion_Body_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPlatformMotion_Body();
        return this;
    }
}


