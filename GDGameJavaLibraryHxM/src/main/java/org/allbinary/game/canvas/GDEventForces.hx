// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
@:allow(org.allbinary.game.canvas) class GDEventForces {
    private final motions : WeakHashMap<GDObject, GDEventForces_Motion> = new WeakHashMap();
    public function setVelocity(layer : GDGameLayer, x : Float, y : Float) : Void {
        final motion : GDEventForces_Motion = new GDEventForces_Motion();
        motion.vx = x;
        motion.vy = y;
        this.motions.put(layer.gdObject, motion);
    }

    public function add(layer : GDGameLayer, degrees : Float, speed : Float) : Void {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces_Motion());
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        jre.lang.JavaField.op(motion.vx += Math.cos(((degrees) * Math.PI / 180)) * speed);
        jre.lang.JavaField.op(motion.vy += Math.sin(((degrees) * Math.PI / 180)) * speed);
    }

    public function speed(layer : GDGameLayer) : Float {
        if (!this.motions.containsKey(layer.gdObject)) {
            return 0.0;
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(motion.vx, motion.vy)
            );
    }

    public function angle(layer : GDGameLayer) : Float {
        if (!this.motions.containsKey(layer.gdObject)) {
            return jre.lang.JavaNumber.toFloat(layer.gdObject.ForceAngle());
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        return (360.0 + ((Math.atan2(jre.lang.JavaNumber.toFloat(motion.vy), jre.lang.JavaNumber.toFloat(motion.vx))) * 180 / Math.PI)) % 360.0;
    }

    public function reflectNormal(layer : GDGameLayer, nx : Float, ny : Float) : Void {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        final dot : Float = jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(motion.vx) *nx) + jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(motion.vy) *ny);
        if (dot >= 0.0) {
            return;
        }
        jre.lang.JavaField.op(motion.vx -= 2.0 * dot * nx);
        jre.lang.JavaField.op(motion.vy -= 2.0 * dot * ny);
        motion.xFraction = 0;
        motion.yFraction = 0;
    }

    public function reflect(layer : GDGameLayer, horizontal : Bool, sign : Int) : Void {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        if (horizontal) {
            motion.vx = cast (jre.lang.JavaNumber.promoted(sign * jre.lang.JavaMath.abs(motion.vx)));
            motion.xFraction = 0;
        } else {
            motion.vy = cast (jre.lang.JavaNumber.promoted(sign * jre.lang.JavaMath.abs(motion.vy)));
            motion.yFraction = 0;
        }
    }

    public function stop(layer : GDGameLayer) : Void {
        this.motions.remove(layer.gdObject);
        layer.StopForce();
    }

    // throws Exception
    public function impulse(layer : GDGameLayer, degrees : Float, speed : Float, elapsed : haxe.Int64) : Void {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces_Motion());
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        final distance : Float = speed* jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) / 1000.0;
        this.advance(layer, motion, Math.cos(((degrees) * Math.PI / 180)) * distance, Math.sin(((degrees) * Math.PI / 180)) * distance, elapsed);
    }

    public function component(layer : GDGameLayer, horizontal : Bool, frame : haxe.Int64) : Float {
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        if (motion == null) {
            return 0.0;
        }
        final base : Float = (horizontal ? motion.vx : motion.vy);
        if (motion.impulseFrame != frame) {
            return base;
        }
        return base + ((horizontal ? motion.frameX : motion.frameY));
    }

    public function impulseXY(...args : Dynamic) : Dynamic {
        if (args.length == 4) {
            this.impulseXY_GDGameLayer_double_double_long(args[0], args[1], args[2], args[3]);
            return null;
        }
        if (args.length == 5) {
            this.impulseXY_GDGameLayer_double_double_long_long(args[0], args[1], args[2], args[3], args[4]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: impulseXY");
    }

    public function impulseXY_GDGameLayer_double_double_long(layer : GDGameLayer, vx : Float, vy : Float, elapsed : haxe.Int64) : Void {
        this.moveBy(layer, vx* jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) / 1000.0, vy* jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(elapsed)) / 1000.0, elapsed);
    }

    public function impulseXY_GDGameLayer_double_double_long_long(layer : GDGameLayer, vx : Float, vy : Float, elapsed : haxe.Int64, frame : haxe.Int64) : Void {
        this.impulseXY_GDGameLayer_double_double_long(layer, vx, vy, elapsed);
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        if (motion.impulseFrame != frame) {
            motion.frameX = 0;
            motion.frameY = 0;
            motion.impulseFrame = frame;
        }
        jre.lang.JavaField.op(motion.frameX += vx);
        jre.lang.JavaField.op(motion.frameY += vy);
    }

    public function moveBy(layer : GDGameLayer, dx : Float, dy : Float, elapsed : haxe.Int64) : Void {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces_Motion());
        }
        this.advance(layer, this.motions.get(layer.gdObject), dx, dy, elapsed);
    }

    // throws Exception
    public function rotate(layer : GDGameLayer, degrees : Float) : Void {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new GDEventForces_Motion());
        }
        final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
        jre.lang.JavaField.op(motion.angleFraction += degrees);
        final turn : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(motion.angleFraction));
        jre.lang.JavaField.op(motion.angleFraction -= turn);
        if (turn != 0) {
            layer.gdObject.setAngle((((jre.lang.JavaNumber.toInt((layer.gdObject.Angle() + turn))) << 16) >> 16), layer);
        }
    }

    private function advance(layer : GDGameLayer, motion : GDEventForces_Motion, x : Float, y : Float, elapsed : haxe.Int64) : Void {
        jre.lang.JavaField.op(motion.xFraction += x);
        jre.lang.JavaField.op(motion.yFraction += y);
        final dx : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(motion.xFraction));
        final dy : Int = jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(motion.yFraction));
        jre.lang.JavaField.op(motion.xFraction -= dx);
        jre.lang.JavaField.op(motion.yFraction -= dy);
        layer.setPosition(layer.getXP() + dx, layer.getYP() + dy, layer.getZP());
        layer.updateGDObject(elapsed);
    }

    // throws Exception
    public function step(layers : BasicArrayList, elapsed : haxe.Int64) : Void {
        if (elapsed <= 0) {
            return;
        }
        for (i in 0...layers.size()) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue;
            }
            final motion : GDEventForces_Motion = this.motions.get(layer.gdObject);
            this.advance(layer, motion, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(motion.vx * elapsed)) /1000.0, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(motion.vy * elapsed)) /1000.0, elapsed);
        }
    }

    public function reset() : Void {
        this.motions.clear();
    }

    public function new() {
    }
}

