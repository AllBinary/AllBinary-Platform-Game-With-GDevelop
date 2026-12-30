// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
using StringTools;
using jre.lang.JavaStringMethods;

// Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus {
    private static final REFERENCE_DIAMETER : Float = 124.0;
    public function new() {
    }

    private static function selected(candidates : ArrayList<GDGameLayer>, picked : haxe.ds.Vector<GDGameLayer>, slot : Int, newest : Bool) : GDGameLayer {
        if (slot >= 0 && slot < picked.length && candidates.contains(picked[slot])) {
            return picked[slot];
        }
        for (jforeachN65861 in jre.lang.JavaIterable.of(picked)) {
            var candidate : GDGameLayer = jforeachN65861;
            if (candidate != null && candidates.contains(candidate)) {
                return candidate;
            }
        }
        return candidates.get((newest ? candidates.size() - 1 : 0));
    }

    // throws Exception
    public static function execute(data : GDInstruction, action : String, picked : haxe.ds.Vector<GDGameLayer>, sourceSlot : Int, targetSlot : Int) : Bool {
        final place : Bool = (action == "Absorbus::PlaceImage");
        final remove : Bool = (action == "Absorbus::RemoveWithImage");
        final sources : ArrayList<GDGameLayer> = new ArrayList();
        final targets : ArrayList<GDGameLayer> = new ArrayList();
        data.collect(data.p(1), sources);
        data.collect(data.p((place || remove ? 2 : 3)), targets);
        if (sources.isEmpty() || targets.isEmpty()) {
            return false;
        }
        final first : GDGameLayer = GDAbsorbus.selected(sources, picked, sourceSlot, place);
        if (first.isDestroyed()) {
            return false;
        }
        if (remove) {
            var attached : Bool = false;
            for (jforeachN66766 in jre.lang.JavaIterable.of(targets)) {
                var image : GDGameLayer = jforeachN66766;
                if (!image.isDestroyed() && data.state.attached(image, first)) {
                    image.setDestroyed(true);
                    attached = true;
                }
            }
            if (attached) {
                first.setDestroyed(true);
            }
            return attached;
        }
        final second : GDGameLayer = GDAbsorbus.selected(targets, picked, targetSlot, place);
        if (second == first || second.isDestroyed()) {
            return false;
        }
        if (place) {
            final scale : Float = jre.lang.JavaNumber.divide(first.gdObject.width, GDAbsorbus.REFERENCE_DIAMETER);
            second.gdObject.scaleX = scale;
            second.gdObject.scaleY = scale;
            second.setScalable();
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY());
            return true;
        }
        final physics : GDPhysicsWorld = data.state.physics();
        if (!physics.ready()) {
            return false;
        }
        final dx : Float = second.gdObject.CenterX() - first.gdObject.CenterX();
        final dy : Float = second.gdObject.CenterY() - first.gdObject.CenterY();
        final vx : Float = jre.lang.JavaNumber.toFloat(physics.velocity(first, true));
        final vy : Float = jre.lang.JavaNumber.toFloat(physics.velocity(first, false));
        final otherX : Float = jre.lang.JavaNumber.toFloat(physics.velocity(second, true));
        final otherY : Float = jre.lang.JavaNumber.toFloat(physics.velocity(second, false));
        if ((action == "Absorbus::AreGoingNearer")) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        }
        final diameter : Float = jre.lang.JavaNumber.toFloat(first.gdObject.width);
        final other : Float = jre.lang.JavaNumber.toFloat(second.gdObject.width);
        final reduced : Float = jre.lang.JavaMath.dmax(0, jre.lang.JavaNumber.toFloat(2 * jre.lang.JavaMath.hypot(dx, dy)
            ) -diameter);
        if (reduced >= other || diameter <= 0.0) {
            return false;
        }
        final original : Float = diameter * diameter;
        final transferred : Float = other * other - reduced * reduced;
        final total : Float = original + transferred;
        GDAbsorbus.resize(physics, first, (jre.lang.JavaMath.roundD(Math.sqrt(total))).low);
        GDAbsorbus.resize(physics, second, (jre.lang.JavaMath.roundD(reduced)).low);
        physics.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total);
        return true;
    }

    // throws Exception
    private static function center(layer : GDGameLayer, x : Int, y : Int) : Void {
        layer.setPosition(layer.getXP() + x - layer.gdObject.CenterX(), layer.getYP() + y - layer.gdObject.CenterY(), layer.getZP());
        layer.updateGDObject(0);
    }

    // throws Exception
    private static function resize(physics : GDPhysicsWorld, layer : GDGameLayer, size : Int) : Void {
        final anyType : GDObject = layer.gdObject;
        final x : Int = anyType.CenterX();
        final y : Int = anyType.CenterY();
        jre.lang.JavaField.op(anyType.scaleX *= size/ jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(1, anyType.width)));
        jre.lang.JavaField.op(anyType.scaleY *= size/ jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(1, anyType.height)));
        anyType.updateSize(size, size);
        layer.updateSize();
        layer.setScalable();
        GDAbsorbus.center(layer, x, y);
        physics.resizeCircle(layer, size);
    }

}

