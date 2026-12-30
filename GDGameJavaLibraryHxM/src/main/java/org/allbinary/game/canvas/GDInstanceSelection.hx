// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import jre.util.Random;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

// Picks are scoped by the generated condition/action IDs, including parent event picks. 
class GDInstanceSelection {
    private final members : IdentityHashMap<GDGameLayer, Null<Bool>> = new IdentityHashMap();
    public function reset() : Void {
        this.members.clear();
    }

    public function include(layer : GDGameLayer) : Void {
        this.members.put(layer, true);
    }

    public function includes(layer : GDGameLayer) : Bool {
        return jre.lang.JavaObject.equals(true, this.members.get(layer));
    }

    public function consider(layer : GDGameLayer) : Void {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, false);
        }
    }

    public function restrict(layers : ArrayList<GDGameLayer>) : Void {
        {
            var i : Int = layers.size() - 1;
            while (i >= 0) {
            final layer : GDGameLayer = layers.get(i);
            if (jre.lang.JavaObject.equals(false, this.members.get(layer))) {
                layers.remove(i);
            }
                i--;
            }
        }
    }

    // throws Exception
    public function choose(layers : ArrayList<GDGameLayer>, random : Random) : Bool {
        var live : Int = 0;
        for (jforeachN66496 in jre.lang.JavaIterable.of(layers)) {
            var layer : GDGameLayer = jforeachN66496;
            this.consider(layer);
            if (!layer.isDestroyed()) {
                live++;
            }
        }
        if (live == 0) {
            return false;
        }
        var index : Int = random.nextInt(live);
        for (jforeachN66706 in jre.lang.JavaIterable.of(layers)) {
            var layer : GDGameLayer = jforeachN66706;
            if (!layer.isDestroyed() && index-- == 0) {
                this.include(layer);
                return true;
            }
        }
        return false;
    }

    // throws Exception
    public function facing(subjects : ArrayList<GDGameLayer>, targets : ArrayList<GDGameLayer>, tolerance : Float, inverted : Bool) : Bool {
        var matched : Bool = false;
        if (!inverted) {
            for (jforeachN66996 in jre.lang.JavaIterable.of(targets)) {
                var layer : GDGameLayer = jforeachN66996;
                this.consider(layer);
            }
        }
        for (jforeachN67074 in jre.lang.JavaIterable.of(subjects)) {
            var first : GDGameLayer = jforeachN67074;
            this.consider(first);
            if (first.isDestroyed()) {
                continue;
            }
            final subject : GDObject = first.gdObject;
            final x : Float = subject.X() + jre.lang.JavaNumber.toFloat(subject.width) *0.5;
            final y : Float = subject.Y() + jre.lang.JavaNumber.toFloat(subject.height) *0.5;
            var any : Bool = false;
            for (jforeachN67367 in jre.lang.JavaIterable.of(targets)) {
                var second : GDGameLayer = jforeachN67367;
                if (first == second || second.isDestroyed()) {
                    continue;
                }
                final target : GDObject = second.gdObject;
                final dx : Float = jre.lang.JavaNumber.toFloat(target.X() + jre.lang.JavaNumber.toFloat(target.width) *0.5) -x;
                final dy : Float = jre.lang.JavaNumber.toFloat(target.Y() + jre.lang.JavaNumber.toFloat(target.height) *0.5) -y;
                final angle : Float = ((Math.atan2(dy, dx)) * 180 / Math.PI);
                final delta : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.IEEEremainder(cast (jre.lang.JavaNumber.toFloat(subject.Angle()) -angle), 360.0)
            );
                if (jre.lang.JavaMath.dabs(delta) <= tolerance * 0.5) {
                    any = true;
                    if (!inverted) {
                        this.include(second);
                    }
                }
            }
            if (any != inverted) {
                this.include(first);
                matched = true;
            }
        }
        return matched;
    }

    public function new() {
    }
}

