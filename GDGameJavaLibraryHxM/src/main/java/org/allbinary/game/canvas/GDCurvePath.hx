// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

// Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
@:allow(org.allbinary.game.canvas) class GDCurvePath {
    private final paths : HashMap<String, GDCurvePath_Track> = new HashMap();
    private final motions : WeakHashMap<GDGameLayer, GDCurvePath_Motion> = new WeakHashMap();
    public function create(name : String, svg : String) : Void {
        final track : GDCurvePath_Track = new GDCurvePath_Track();
        track.parse(svg);
        this.paths.put(name, track);
    }

    public function endpoint(name : String, horizontal : Bool) : Float {
        if (!this.paths.containsKey(name)) {
            return 0.0;
        }
        final track : GDCurvePath_Track = this.paths.get(name);
        return (horizontal ? track.x : track.y);
    }

    public function scale(name : String, x : Float, y : Float) : Void {
        final result : GDCurvePath_Track = new GDCurvePath_Track();
        for (jforeachN70114 in jre.lang.JavaIterable.of(this.paths.get(name).points)) {
            var point : haxe.ds.Vector<Float> = jforeachN70114;
            result.add(x * point[0], y * point[1]);
        }
        this.paths.put(name, result);
    }

    public function assign(owner : GDGameLayer, name : String, repeat : Bool) : Void {
        this.motions.put(owner, new GDCurvePath_Motion(this.paths.get(name), owner, repeat));
    }

    public function position(owner : GDGameLayer, offset : Float) : Void {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner).offset = offset;
        }
    }

    public function accelerate(owner : GDGameLayer, target : Float, amount : Float) : Void {
        if (!this.motions.containsKey(owner)) {
            return;
        }
        final motion : GDCurvePath_Motion = this.motions.get(owner);
        motion.target = target;
        motion.acceleration = jre.lang.JavaMath.dabs(amount);
    }

    public function speed(owner : GDGameLayer) : Float {
        return (this.motions.containsKey(owner) ? this.motions.get(owner).speed : 0);
    }

    public function angle(owner : GDGameLayer) : Float {
        return (this.motions.containsKey(owner) ? this.motions.get(owner).angle : 0);
    }

    // throws Exception
    public function step(layer : GDGameLayer, delta : haxe.Int64) : Void {
        if (!this.motions.containsKey(layer)) {
            return;
        }
        final motion : GDCurvePath_Motion = this.motions.get(layer);
        final change : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(motion.acceleration * delta)) /1000.0;
        jre.lang.JavaField.op(motion.speed += jre.lang.JavaMath.max(-change, jre.lang.JavaMath.min(change, motion.target - motion.speed)));
        final track : GDCurvePath_Track = motion.track;
        jre.lang.JavaField.op(motion.offset += jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.promoted(motion.speed * delta)) /1000.0);
        if (motion.repeat) {
            jre.lang.JavaField.op(motion.offset -= Math.ffloor(jre.lang.JavaNumber.divide(motion.offset, track.length)) * track.length);
        } else {
            motion.offset = jre.lang.JavaMath.max(0, jre.lang.JavaMath.min(track.length, motion.offset));
        }
        var high : Int = jre.lang.JavaNumber.toInt(track.points.size() - 1);
        var low : Int = 0;
        while (high - low > 1) {
            final middle : Int = Std.int((high + low) / 2);
            if (track.points.get(middle)[2] < motion.offset) {
                low = middle;
            } else {
                high = middle;
            }
        }
        final a : haxe.ds.Vector<Float> = track.points.get(low);
        final b : haxe.ds.Vector<Float> = track.points.get(high);
        final t : Float = (jre.lang.JavaNumber.toFloat(motion.offset) -a[2]) / jre.lang.JavaMath.dmax(0.000001, b[2] - a[2]);
        motion.angle = ((Math.atan2(jre.lang.JavaNumber.toFloat(b[1] - a[1]), jre.lang.JavaNumber.toFloat(b[0] - a[0]))) * 180 / Math.PI) + ((motion.speed < 0 ? 180 : 0));
        if (motion.angle < 0) {
            jre.lang.JavaField.op(motion.angle += 360);
        }
        layer.gdObject.setX(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(motion.x + a[0] + (b[0] - a[0]) * t)));
        layer.gdObject.setY(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(motion.y + a[1] + (b[1] - a[1]) * t)));
        layer.updatePosition();
    }

    public function new() {
    }
}

