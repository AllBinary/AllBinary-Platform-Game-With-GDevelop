// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces extends ::JObject {
    static jclassname = "GDEventForces";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    motions = null;

    function initFields_GDEventForces() {
        this.motions = ::WeakHashMap().jinit_WeakHashMap_0();
    }

    function jinit_GDEventForces_0() {
        base.jinit_JObject_0();
        this.initFields_GDEventForces();
        return this;
    }
    

    function setVelocity_3(layer, x, y) {
        local motion = ::GDEventForces_Motion().jinit_GDEventForces_Motion_0();
        motion.vx = x;
        motion.vy = y;
        this.motions.put_2(layer.gdObject, motion);
    }
    

    function add_3(layer, degrees, speed) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            this.motions.put_2(layer.gdObject, ::GDEventForces_Motion().jinit_GDEventForces_Motion_0());
        }
        local motion = this.motions.get_1(layer.gdObject);
        motion.vx = (motion.vx + (::Math.cos_1(::Math.toRadians_1(degrees)) * speed));
        motion.vy = (motion.vy + (::Math.sin_1(::Math.toRadians_1(degrees)) * speed));
    }
    

    function speed_1(layer) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            return 0.0;
        }
        local motion = this.motions.get_1(layer.gdObject);
        return ::Math.hypot_2(motion.vx, motion.vy);
    }
    

    function angle_1(layer) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            return (layer.gdObject.ForceAngle_0()).tofloat();
        }
        local motion = this.motions.get_1(layer.gdObject);
        return (((360.0 + ::Math.toDegrees_1(::Math.atan2_2(motion.vy, motion.vx)))) % 360.0);
    }
    

    function reflectNormal_3(layer, nx, ny) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            return;
        }
        local motion = this.motions.get_1(layer.gdObject);
        local dot = ((motion.vx * nx) + (motion.vy * ny));
        if ((dot >= 0.0)) {
            return;
        }
        motion.vx = (motion.vx - ((2.0 * dot) * nx));
        motion.vy = (motion.vy - ((2.0 * dot) * ny));
        motion.xFraction = 0.0;
        motion.yFraction = 0.0;
    }
    

    function reflect_3(layer, horizontal, sign) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            return;
        }
        local motion = this.motions.get_1(layer.gdObject);
        if (horizontal) {
            motion.vx = (sign * ::Math.abs_1(motion.vx));
            motion.xFraction = 0.0;
        } else {
            motion.vy = (sign * ::Math.abs_1(motion.vy));
            motion.yFraction = 0.0;
        }
    }
    

    function stop_1(layer) {
        this.motions.remove_1(layer.gdObject);
        layer.StopForce_0();
    }
    

    function impulse_4(layer, degrees, speed, elapsed) {
        if (((elapsed <= 0) || layer.isDestroyed_0())) {
            return;
        }
        if (!this.motions.containsKey_1(layer.gdObject)) {
            this.motions.put_2(layer.gdObject, ::GDEventForces_Motion().jinit_GDEventForces_Motion_0());
        }
        local motion = this.motions.get_1(layer.gdObject);
        local distance = ((speed * (elapsed).tofloat()) / 1000.0);
        this.advance_5(layer, motion, (::Math.cos_1(::Math.toRadians_1(degrees)) * distance), (::Math.sin_1(::Math.toRadians_1(degrees)) * distance), elapsed);
    }
    

    function component_3(layer, horizontal, frame) {
        local motion = this.motions.get_1(layer.gdObject);
        if ((motion == null)) {
            return 0.0;
        }
        local base_ = (horizontal ? motion.vx : motion.vy);
        if ((motion.impulseFrame != frame)) {
            return base_;
        }
        return (base_ + ((horizontal ? motion.frameX : motion.frameY)));
    }
    

    function impulseXY_4(layer, vx, vy, elapsed) {
        this.moveBy_4(layer, ((vx * (elapsed).tofloat()) / 1000.0), ((vy * (elapsed).tofloat()) / 1000.0), elapsed);
    }
    

    function impulseXY_5(layer, vx, vy, elapsed, frame) {
        this.impulseXY_4(layer, vx, vy, elapsed);
        local motion = this.motions.get_1(layer.gdObject);
        if ((motion.impulseFrame != frame)) {
            motion.frameX = 0.0;
            motion.frameY = 0.0;
            motion.impulseFrame = frame;
        }
        motion.frameX = (motion.frameX + vx);
        motion.frameY = (motion.frameY + vy);
    }
    

    function moveBy_4(layer, dx, dy, elapsed) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            this.motions.put_2(layer.gdObject, ::GDEventForces_Motion().jinit_GDEventForces_Motion_0());
        }
        this.advance_5(layer, this.motions.get_1(layer.gdObject), dx, dy, elapsed);
    }
    

    function rotate_2(layer, degrees) {
        if (!this.motions.containsKey_1(layer.gdObject)) {
            this.motions.put_2(layer.gdObject, ::GDEventForces_Motion().jinit_GDEventForces_Motion_0());
        }
        local motion = this.motions.get_1(layer.gdObject);
        motion.angleFraction = (motion.angleFraction + degrees);
        local turn = jint(::Math.round_1(motion.angleFraction));
        motion.angleFraction = (motion.angleFraction - (turn).tofloat());
        if ((turn != 0)) {
            layer.gdObject.setAngle_2(jshort((jint(jint(layer.gdObject.Angle_0()) + turn))), layer);
        }
    }
    

    function advance_5(layer, motion, x, y, elapsed) {
        motion.xFraction = (motion.xFraction + x);
        motion.yFraction = (motion.yFraction + y);
        local dx = jint(::Math.round_1(motion.xFraction));
        local dy = jint(::Math.round_1(motion.yFraction));
        motion.xFraction = (motion.xFraction - (dx).tofloat());
        motion.yFraction = (motion.yFraction - (dy).tofloat());
        layer.setPosition_3(jint(layer.getXP_0() + dx), jint(layer.getYP_0() + dy), layer.getZP_0());
        layer.updateGDObject_1(elapsed);
    }
    

    function step_2(layers, elapsed) {
        if ((elapsed <= 0)) {
            return;
        }
        for (local i = 0; (i < layers.size_0()); i++) {
            local layer = layers.get_1(i);
            if ((!this.motions.containsKey_1(layer.gdObject) || layer.isDestroyed_0())) {
                continue;
            }
            local motion = this.motions.get_1(layer.gdObject);
            this.advance_5(layer, motion, ((motion.vx * (elapsed).tofloat()) / 1000.0), ((motion.vy * (elapsed).tofloat()) / 1000.0), elapsed);
        }
    }
    

    function reset_0() {
        this.motions.clear_0();
    }
}

class GDEventForces_Motion extends ::JObject {
    static jclassname = "GDEventForces_Motion";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    vx = 0.0;
    vy = 0.0;
    xFraction = 0.0;
    yFraction = 0.0;
    angleFraction = 0.0;
    impulseFrame = 0;
    frameX = 0.0;
    frameY = 0.0;

    function initFields_GDEventForces_Motion() {
            ;
            ;
            ;
            ;
            ;
            this.impulseFrame = jint(-1);
            ;
            ;
    }

    function jinit_GDEventForces_Motion_0() {
        base.jinit_JObject_0();
        this.initFields_GDEventForces_Motion();
        return this;
    }
}


