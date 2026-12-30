// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Top-down controls integrated in seconds, retaining subpixel motion between frames. 
::GDTopDownMotion <- class(::JObject) {
    static jclassname = "GDTopDownMotion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    motions = null;
    bounds = null;

    function initFields_GDTopDownMotion() {
        this.motions = ::WeakHashMap().jinit_WeakHashMap_0();
        this.bounds = ::HashMap().jinit_HashMap_0();
    }

    function jinit_GDTopDownMotion_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTopDownMotion();
        return this;
    }
    

    function reset_0() {
        this.motions.clear_0();
        this.bounds.clear_0();
    }
    

    function grid_4(layer, cellSize, offsetX, offsetY) {
        local motion = this.motion_1(layer);
        motion.cellSize = cellSize;
        motion.offsetX = offsetX;
        motion.offsetY = offsetY;
    }
    

    function usesGrid_1(layer) {
        return (this.motions.containsKey_1(layer) && (this.motions.get_1(layer).cellSize > 0));
    }
    

    function velocity_2(layer, horizontal) {
        local motion = this.motion_1(layer);
        return (horizontal ? motion.vx : motion.vy);
    }
    

    function angle_1(layer) {
        return this.motion_1(layer).movementAngle;
    }
    

    function stoppingCell_5(position, speed, deceleration, cellSize, offset) {
        local distance = ((deceleration > 0.0) ? ::jfdiv((speed * ::Math.abs_1(speed)), ((2.0 * deceleration))) : 0);
        local index = ::jfdiv((((::jint(position - offset)).tofloat() + distance)), ((cellSize).tofloat()).tofloat());
        return ::jint(offset + ::jint(cellSize * ::jd2i((((speed < 0.0) ? ::Math.floor_1(index) : ::Math.ceil_1(index))))));
    }
    

    function arrivalVelocity_4(distance, limit, deceleration, dt) {
        if ((dt <= 0.0)) {
            return 0.0;
        }
        local speed = ((deceleration > 0.0) ? ::Math.min_2(limit, ::Math.sqrt_1(((2.0 * deceleration) * ::Math.abs_1(distance)))) : limit);
        return ::Math.copySign_2(::Math.min_2(speed, (dt != 0 ? ::Math.abs_1(distance) / dt : ::jfdiv(::Math.abs_1(distance), dt))), distance);
    }
    

    function animateDirection_4(layer, prefix, directions, offset) {
        local body = this.motion_1(layer);
        if (((directions < 1) || !this.moving_1(layer))) {
            return;
        }
        local degrees = (::Math.toDegrees_1(::Math.atan2_2(body.vy, body.vx)) - offset);
        local heading = ::Math.floorMod_2(::jint(::Math.round_1(((degrees * (directions).tofloat()) / 360.0))), directions);
        local animation = layer.gdObject.getAnimation_1((prefix + ::jstr(heading)));
        if (layer.gdObject.setAnimation_1(animation)) {
            layer.resetAnimation_0();
        }
    }
    

    function active_3(layer, state, behavior) {
        if (state.enabled_2(layer, behavior)) {
            return true;
        }
        local body = this.motion_1(layer);
        body.controls = 0;
        body.vx = 0;
        body.vy = 0;
        body.remainderX = 0;
        body.remainderY = 0;
        body.brakingX = false;
        body.brakingY = false;
        body.barriers.clear_0();
        return false;
    }
    

    function usePixelIsometry_1(layer) {
        this.motion_1(layer).pixelIsometric = true;
    }
    

    function needsBounds_0() {
        return ::jcall(this.bounds, "isEmpty_0");
    }
    

    function registerBounds_5(name, animation, originX, originY, polygons) {
        local rectangles = ::ArrayList().jinit_ArrayList_0();
        foreach (points in ::jforeach(polygons)) {
            if ((points.len() < 6)) {
                continue;
            }
            local left = points[0];
            local right = left;
            local top = points[1];
            local bottom = top;
            for (local i = 2; (i < points.len()); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
                left = ::Math.min_2(left, points[i]);
                right = ::Math.max_2(right, points[i]);
                top = ::Math.min_2(top, points[::jint(i + 1)]);
                bottom = ::Math.max_2(bottom, points[::jint(i + 1)]);
            }
            if (((right > left) && (bottom > top))) {
                rectangles.add_1([::jd2i(::Math.floor_1((left - originX))), ::jd2i(::Math.floor_1((top - originY))), ::jd2i(::Math.ceil_1((right - originX))), ::jd2i(::Math.ceil_1((bottom - originY)))]);
            }
        }
        this.bounds.put_2(((name + "/") + ::jstr(animation)), rectangles.toArray_1(::jnewarray(0, null)));
    }
    

    function motion_1(layer) {
        if (!this.motions.containsKey_1(layer)) {
            this.motions.put_2(layer, ::GDTopDownMotion_Motion().jinit_GDTopDownMotion_Motion_0());
        }
        return this.motions.get_1(layer);
    }
    

    function movingAround_3(layer, center, tolerance) {
        if (!this.moving_1(layer)) {
            return false;
        }
        local body = this.motion_1(layer);
        local delta = (::Math.toDegrees_1(::Math.atan2_2(body.vy, body.vx)) - center);
        return (::Math.abs_1(::Math.IEEEremainder_2(delta, 360.0)) <= tolerance);
    }
    

    function moving_1(layer) {
        local body = this.motions.get_1(layer);
        return ((body != null) && (((body.vx != 0) || (body.vy != 0))));
    }
    

    function remappedControls_7(layer, state, behavior, up, left, down, right) {
        if (!state.enabled_2(layer, behavior)) {
            return;
        }
        if ((!::jcall(up, "isEmpty_0") && state.held_1(up))) {
            this.control_2(layer, "Up");
        }
        if ((!::jcall(left, "isEmpty_0") && state.held_1(left))) {
            this.control_2(layer, "Left");
        }
        if ((!::jcall(down, "isEmpty_0") && state.held_1(down))) {
            this.control_2(layer, "Down");
        }
        if ((!::jcall(right, "isEmpty_0") && state.held_1(right))) {
            this.control_2(layer, "Right");
        }
    }
    

    function control_2(layer, name) {
        local body = this.motion_1(layer);
        if (::jcall("Left", "equalsIgnoreCase_1", name)) {
            body.controls = (body.controls | 1);
        }
        if (::jcall("Right", "equalsIgnoreCase_1", name)) {
            body.controls = (body.controls | 2);
        }
        if (::jcall("Up", "equalsIgnoreCase_1", name)) {
            body.controls = (body.controls | 4);
        }
        if (::jcall("Down", "equalsIgnoreCase_1", name)) {
            body.controls = (body.controls | 8);
        }
    }
    

    function useNavigationCollision_1(layer) {
        this.motion_1(layer).navigationCollision = true;
    }
    

    function separate_2(layer, obstacle) {
        local body = this.motion_1(layer);
        if (!::jcall(body.barriers, "contains_1", obstacle)) {
            body.barriers.add_1(obstacle);
        }
        this.pushOut_3(layer, obstacle, body);
    }
    

    function pushOut_3(layer, obstacle, body) {
        local surfaces = obstacle.tileSurfaces;
        if ((surfaces != ::GDGameLayer.staticGet_NO_TILE_SURFACES())) {
            for (local i = 0; (i < surfaces.len()); i += (i <= 2147483643 ? 4 : 4 - 4294967296)) {
                this.separateRectangle_6(layer, body, ::jint(obstacle.getXP_0() + surfaces[i]), ::jint(obstacle.getYP_0() + surfaces[::jint(i + 1)]), ::jint(obstacle.getXP_0() + surfaces[::jint(i + 2)]), ::jint(obstacle.getYP_0() + surfaces[::jint(i + 3)]));
            }
            return;
        }
        local key = ((obstacle.gdObject.name + "/") + ::jstr(obstacle.gdObject.animation));
        if (this.bounds.containsKey_1(key)) {
            foreach (rectangle in ::jforeach(this.bounds.get_1(key))) {
                this.separateRectangle_6(layer, body, ::jint(obstacle.getXP_0() + rectangle[0]), ::jint(obstacle.getYP_0() + rectangle[1]), ::jint(obstacle.getXP_0() + rectangle[2]), ::jint(obstacle.getYP_0() + rectangle[3]));
            }
        } else {
            this.separateRectangle_6(layer, body, obstacle.getXP_0(), obstacle.getYP_0(), ::jint(obstacle.getXP_0() + obstacle.gdObject.width), ::jint(obstacle.getYP_0() + obstacle.gdObject.height));
        }
    }
    

    function separateRectangle_6(layer, body, minX, minY, maxX, maxY) {
        local x = layer.getXP_0();
        local y = layer.getYP_0();
        local key = ((layer.gdObject.name + "/") + ::jstr(layer.gdObject.animation));
        local shapes = this.bounds.get_1(key);
        if ((shapes != null)) {
            foreach (shape in ::jforeach(shapes)) {
                this.resolveOverlap_6(layer, body, ::jint(::jint(layer.getXP_0() + shape[2]) - minX), ::jint(::jint(maxX - layer.getXP_0()) - shape[0]), ::jint(::jint(layer.getYP_0() + shape[3]) - minY), ::jint(::jint(maxY - layer.getYP_0()) - shape[1]));
            }
        } else {
            this.resolveOverlap_6(layer, body, ::jint(::jint(x + layer.gdObject.width) - minX), ::jint(maxX - x), ::jint(::jint(y + layer.gdObject.height) - minY), ::jint(maxY - y));
        }
    }
    

    function resolveOverlap_6(layer, body, left, right, top, bottom) {
        local x = layer.getXP_0();
        local y = layer.getYP_0();
        if (((((left <= 0) || (right <= 0)) || (top <= 0)) || (bottom <= 0))) {
            return;
        }
        if ((::Math.min_2(left, right) < ::Math.min_2(top, bottom))) {
            layer.setPosition_3(::jint(x + (((left < right) ? ::jint(-left) : right))), y, layer.getZP_0());
            body.vx = 0;
            body.remainderX = 0;
        } else {
            layer.setPosition_3(x, ::jint(y + (((top < bottom) ? ::jint(-top) : bottom))), layer.getZP_0());
            body.vy = 0;
            body.remainderY = 0;
        }
        layer.updateGDObject_1(0);
    }
    

    function ignoreDefaultControls_2(layer, ignore) {
        this.motion_1(layer).defaultControls = (ignore ? 0 : 1);
    }
    

    function setting_3(layer, speed, initial) {
        local motion = this.motion_1(layer);
        local setting = (speed ? motion.speedSetting : motion.decelerationSetting);
        return ((setting < 0.0) ? initial : setting);
    }
    

    function configure_3(layer, speed, value) {
        if (speed) {
            { let jso1 = this.motion_1(layer); jso1.speedSetting = ::Math.max_2(0, value) };
        } else {
            { let jso1 = this.motion_1(layer); jso1.decelerationSetting = ::Math.max_2(0, value) };
        }
    }
    

    function step_12(layer, state, elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset) {
        local body = this.motion_1(layer);
        local speed = ((body.speedSetting < 0) ? defaultSpeed : body.speedSetting);
        local defaults = ((body.defaultControls < 0) ? initialControls : (body.defaultControls == 1));
        local deceleration = ((body.decelerationSetting < 0) ? defaultDeceleration : body.decelerationSetting);
        local dt = (::Math.max_2(0, elapsed) * 0.001);
        local keys = body.controls;
        body.controls = 0;
        local x = ::jint(((((((keys & 2)) != 0) || (defaults && state.held_1("Right"))) ? 1 : 0)) - ((((((keys & 1)) != 0) || (defaults && state.held_1("Left"))) ? 1 : 0)));
        local y = ((!diagonals && (x != 0)) ? 0 : ::jint(((((((keys & 8)) != 0) || (defaults && state.held_1("Down"))) ? 1 : 0)) - ((((((keys & 4)) != 0) || (defaults && state.held_1("Up"))) ? 1 : 0))));
        local grid = ((body.cellSize > 0) && (movementOffset == 0.0));
        local brakeX = ((grid && (x == 0)) && (::Math.abs_1(body.vx) > 0.00001));
        local brakeY = ((grid && (y == 0)) && (::Math.abs_1(body.vy) > 0.00001));
        if ((brakeX && !body.brakingX)) {
            body.targetX = ::GDTopDownMotion.stoppingCell_5(layer.getXP_0(), body.vx, deceleration, body.cellSize, body.offsetX);
        }
        if ((brakeY && !body.brakingY)) {
            body.targetY = ::GDTopDownMotion.stoppingCell_5(layer.getYP_0(), body.vy, deceleration, body.cellSize, body.offsetY);
        }
        body.brakingX = brakeX;
        body.brakingY = brakeY;
        local active = ((x != 0) || (y != 0));
        local heading = (::Math.atan2_2(y, x) + ::Math.toRadians_1(movementOffset));
        local goalX = (active ? (speed * ::Math.cos_1(heading)) : 0);
        local goalY = (active ? (speed * ::Math.sin_1(heading)) : 0);
        local difference = ::Math.hypot_2((goalX - body.vx), (goalY - body.vy));
        local limit = (dt * ((active ? acceleration : deceleration)));
        if ((difference <= limit)) {
            body.vx = goalX;
            body.vy = goalY;
        } else {
            body.vx = (body.vx + (difference != 0 ? (((goalX - body.vx)) * limit) / difference : ::jfdiv((((goalX - body.vx)) * limit), difference)));
            body.vy = (body.vy + (difference != 0 ? (((goalY - body.vy)) * limit) / difference : ::jfdiv((((goalY - body.vy)) * limit), difference)));
        }
        if (brakeX) {
            body.vx = ::GDTopDownMotion.arrivalVelocity_4((body.targetX - layer.getXP_0()), speed, deceleration, dt);
            if (!diagonals) {
                body.vy = 0;
            }
        }
        if (brakeY) {
            body.vy = ::GDTopDownMotion.arrivalVelocity_4((body.targetY - layer.getYP_0()), speed, deceleration, dt);
            if (!diagonals) {
                body.vx = 0;
            }
        }
        if (!this.moving_1(layer)) {
            body.barriers.clear_0();
            return;
        }
        body.movementAngle = ::Math.toDegrees_1(::Math.atan2_2(body.vy, body.vx));
        if (body.pixelIsometric) {
            local projected = (::Math.sqrt_1(0.5) * dt);
            body.remainderX = (body.remainderX + (((body.vx - body.vy)) * projected));
            body.remainderY = (body.remainderY + ((((body.vx + body.vy)) * projected) * 0.5));
        } else {
            body.remainderX = (body.remainderX + (body.vx * dt));
            body.remainderY = (body.remainderY + (body.vy * dt));
        }
        local dx = ::jint(body.remainderX);
        local dy = ::jint(body.remainderY);
        body.remainderX = (body.remainderX - dx);
        body.remainderY = (body.remainderY - dy);
        if (rotate) {
            local diff = ::Math.IEEEremainder_2(((::Math.toDegrees_1(::Math.atan2_2(body.vy, body.vx)) + offset) - (layer.gdObject.Angle_0()).tofloat()), 360);
            body.remainderAngle = (body.remainderAngle + ::Math.max_2((-turnRate * dt), ::Math.min_2(diff, (turnRate * dt))));
            local change = ::jint(body.remainderAngle);
            body.remainderAngle = (body.remainderAngle - change);
            if ((change != 0)) {
                layer.gdObject.setAngle_2(::jshort((::jint(::jint(layer.gdObject.Angle_0()) + change))), layer);
            }
        }
        if ((brakeX && (::jint(layer.getXP_0() + dx) == body.targetX))) {
            body.vx = 0;
            body.remainderX = 0;
        }
        if ((brakeY && (::jint(layer.getYP_0() + dy) == body.targetY))) {
            body.vy = 0;
            body.remainderY = 0;
        }
        local nextX = ::jint(layer.getXP_0() + dx);
        local nextY = ::jint(layer.getYP_0() + dy);
        if ((body.navigationCollision && !state.navigation.traversable_2(nextX, nextY))) {
            if (state.navigation.traversable_2(nextX, layer.getYP_0())) {
                nextY = layer.getYP_0();
            } else if (state.navigation.traversable_2(layer.getXP_0(), nextY)) {
                nextX = layer.getXP_0();
            } else {
                nextX = layer.getXP_0();
                nextY = layer.getYP_0();
            }
        }
        body.navigationCollision = false;
        layer.setPosition_3(nextX, nextY, layer.getZP_0());
        layer.updateGDObject_1(elapsed);
        foreach (barrier in ::jforeach(body.barriers)) {
            if (!barrier.isDestroyed_0()) {
                this.pushOut_3(layer, barrier, body);
            }
        }
        body.barriers.clear_0();
    }
}

::GDTopDownMotion_Motion <- class(::JObject) {
    static jclassname = "GDTopDownMotion_Motion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    vx = 0.0;
    vy = 0.0;
    remainderX = 0.0;
    remainderY = 0.0;
    remainderAngle = 0.0;
    movementAngle = 0.0;
    speedSetting = 0.0;
    decelerationSetting = 0.0;
    defaultControls = 0;
    controls = 0;
    cellSize = 0;
    offsetX = 0;
    offsetY = 0;
    brakingX = false;
    brakingY = false;
    pixelIsometric = false;
    navigationCollision = false;
    targetX = 0;
    targetY = 0;
    barriers = null;

    function initFields_GDTopDownMotion_Motion() {
            ;
            ;
            ;
            ;
            ;
            ;
            this.speedSetting = (::jint(-1)).tofloat();
            this.decelerationSetting = (::jint(-1)).tofloat();
            this.defaultControls = ::jint(-1);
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
            this.barriers = ::ArrayList().jinit_ArrayList_0();
    }

    function jinit_GDTopDownMotion_Motion_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTopDownMotion_Motion();
        return this;
    }
}


