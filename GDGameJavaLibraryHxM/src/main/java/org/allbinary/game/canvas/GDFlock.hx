// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.IdentityHashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
@:allow(org.allbinary.game.canvas) class GDFlock {
    private final flock : WeakHashMap<GDGameLayer, GDFlock_Bird> = new WeakHashMap();
    private final stepped : IdentityHashMap<BasicArrayList, Null<haxe.Int64>> = new IdentityHashMap();
    private var birds : haxe.ds.Vector<GDFlock_Bird> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private function bird(layer : GDGameLayer) : GDFlock_Bird {
        if (!this.flock.containsKey(layer)) {
            final bird : GDFlock_Bird = new GDFlock_Bird();
            bird.x = layer.getXP();
            bird.y = layer.getYP();
            this.flock.put(layer, bird);
        }
        return this.flock.get(layer);
    }

    public function set(layer : GDGameLayer, key : String, value : Float) : Void {
        final bird : GDFlock_Bird = this.bird(layer);
        jre.lang.JavaField.op(bird.changed |= GDFlock.settingMask(key));
        GDFlock.apply(bird, key, value);
    }

    private static function settingMask(key : String) : Int {
        switch (key) {
            case switchValue if (switchValue == "MaxSpeed"):
                return 1;
            case switchValue if (switchValue == "MaxAcceleration"):
                return 2;
            case switchValue if (switchValue == "AlignmentWeight"):
                return 4;
            case switchValue if (switchValue == "SeparationWeight"):
                return 8;
            case switchValue if (switchValue == "CohesionWeight"):
                return 16;
            case switchValue if (switchValue == "AlignmentRadius"):
                return 32;
            case switchValue if (switchValue == "SeparationRadius"):
                return 64;
            case switchValue if (switchValue == "CohesionRadius"):
                return 128;
            default:
                return 0;
        }
    }

    public function needsConfiguration(layer : GDGameLayer) : Bool {
        return !this.bird(layer).configured;
    }

    public function initial(layer : GDGameLayer, key : String, value : Float) : Void {
        final bird : GDFlock_Bird = this.bird(layer);
        if ((bird.changed & GDFlock.settingMask(key)) == 0) {
            GDFlock.apply(bird, key, value);
        }
    }

    private static function apply(bird : GDFlock_Bird, key : String, value : Float) : Void {
        switch (key) {
            case switchValue if (switchValue == "MaxSpeed"):
                bird.speed = jre.lang.JavaMath.dmax(0, value);
                
            case switchValue if (switchValue == "MaxAcceleration"):
                bird.acceleration = jre.lang.JavaMath.dmax(0, value);
                
            case switchValue if (switchValue == "AlignmentWeight"):
                bird.alignment = value;
                
            case switchValue if (switchValue == "SeparationWeight"):
                bird.separation = value;
                
            case switchValue if (switchValue == "CohesionWeight"):
                bird.cohesion = value;
                
            case switchValue if (switchValue == "AlignmentRadius"):
                bird.alignmentRadius = jre.lang.JavaMath.dmax(0, value);
                
            case switchValue if (switchValue == "SeparationRadius"):
                bird.separationRadius = jre.lang.JavaMath.dmax(0, value);
                
            case switchValue if (switchValue == "CohesionRadius"):
                bird.cohesionRadius = jre.lang.JavaMath.dmax(0, value);
                
        }
    }

    public function seek(...args : Dynamic) : Dynamic {
        if (args.length == 3) {
            this.seek_GDGameLayer_GDGameLayer_double(args[0], args[1], args[2]);
            return null;
        }
        if (args.length == 4) {
            this.seek_GDGameLayer_double_double_double(args[0], args[1], args[2], args[3]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: seek");
    }

    public function seek_GDGameLayer_GDGameLayer_double(layer : GDGameLayer, target : GDGameLayer, weight : Float) : Void {
        this.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight);
    }

    public function seek_GDGameLayer_double_double_double(layer : GDGameLayer, x : Float, y : Float, weight : Float) : Void {
        this.bird(layer).point(x- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterX()), y- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterY()), weight);
    }

    public function avoid(layer : GDGameLayer, x : Float, y : Float, radius : Float, weight : Float) : Void {
        final bird : GDFlock_Bird = this.bird(layer);
        final speed : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(bird.vx, bird.vy)
            );
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        final dx : Float = x- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterX());
        final dy : Float = y- jre.lang.JavaNumber.toFloat(layer.gdObject.CenterY());
        final distance : Float = (jre.lang.JavaNumber.toFloat(bird.vy) *dx - jre.lang.JavaNumber.toFloat(bird.vx) *dy) / speed;
        if (distance > 0.0 && distance < radius) {
            bird.point(-dy, dx, weight);
        } else if (distance < 0.0 && distance > -radius) {
            bird.point(dy, -dx, weight);
        }
    }

    // throws Exception
    public function step(layers : BasicArrayList, frame : haxe.Int64, elapsed : haxe.Int64, rotate : Bool) : Void {
        if (this.stepped.containsKey(layers) && this.stepped.get(layers) == frame) {
            return;
        }
        this.stepped.put(layers, frame);
        final size : Int = layers.size();
        if (this.birds.length < size) {
            this.birds = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        }
        for (i in 0...size) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            final bird : GDFlock_Bird = this.bird(layer);
            if (layer.getXP() != jre.lang.JavaMath.roundF(bird.x)) {
                bird.x = layer.getXP();
            }
            if (layer.getYP() != jre.lang.JavaMath.roundF(bird.y)) {
                bird.y = layer.getYP();
            }
            bird.rotate = rotate;
            bird.configured = true;
            this.birds[i] = bird;
        }
        for (i in 0...size) {
            this.birds[i].steer(this.birds, size);
        }
        final seconds : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, elapsed)) *0.001;
        for (i in 0...size) {
            this.birds[i].move((cast layers.get(i) : GDGameLayer), seconds);
        }
    }

    public function remove(layer : GDGameLayer) : Void {
        this.flock.remove(layer);
    }

    public function clear() : Void {
        this.flock.clear();
        this.stepped.clear();
        this.birds = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    }

    public function new() {
    }
}

