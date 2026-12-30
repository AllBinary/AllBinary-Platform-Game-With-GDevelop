// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

// Per-emitter history in update frames, independent of render frequency. 
@:allow(org.allbinary.game.canvas) class GDShadowClones {
    private final owner : GDGameLayer;
    private final clones : ArrayList<GDGameLayer> = new ArrayList();
    private final history : ArrayList<GDShadowClones_Pose> = new ArrayList();
    private var head : Int = 0;
    public function new(owner : GDGameLayer) {
        this.owner = owner;
    }

    // throws Exception
    private function trim(count : Int) : Void {
        while (this.clones.size() > count) {
            final clone : GDGameLayer = this.clones.remove(this.clones.size() - 1);
            this.owner.linkedGDGameLayerList.remove(clone);
            clone.linkedGDGameLayerList.remove(this.owner);
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true);
            }
        }
    }

    // throws Exception
    public function expired() : Bool {
        if (!this.owner.isDestroyed()) {
            return false;
        }
        this.trim(0);
        return true;
    }

    private static function scale(value : Float, end : Float, ratio : Float, copyScale : Bool, copyFlip : Bool) : Float {
        final magnitude : Float = (end != 1.0 ? jre.lang.JavaMath.dabs(value) * (1.0 - ratio) + end * ratio : (copyScale ? jre.lang.JavaMath.dabs(value) : 1));
        return ((copyFlip && value < 0.0 ? -magnitude : magnitude));
    }

    // throws Exception
    public function animate(state : GDInstructionState, factory : GDExtensionObjectList, count : Int, gap : Int, start : Float, end : Float, targetScale : Float, scaleX : Bool, scaleY : Bool, angle : Bool, animation : Bool, frame : Bool, horizontal : Bool, vertical : Bool) : Void {
        if (count < 0 || gap < 0 || haxe.Int64.ofInt(count) * jre.lang.JavaMath.imax(gap, 1) >= Integer.MAX_VALUE) {
            throw new IllegalArgumentException("Invalid shadow history size");
        }
        final source : GDObject = this.owner.gdObject;
        final size : Int = count * gap + 1;
        if (this.history.size() != size) {
            this.history.clear();
            this.head = 0;
            for (i in 0...size) {
                final initial : GDShadowClones_Pose = new GDShadowClones_Pose();
                initial.read(this.owner);
                this.history.add(initial);
            }
        }
        this.history.get(this.head).read(this.owner);
        this.trim(count);
        final lastOpacity : Float = jre.lang.JavaMath.dmax(end, (start - end) / (count + 1));
        final lastScale : Float = jre.lang.JavaMath.dmax(targetScale, 1.0 / (count + 1));
        for (i in 0...count) {
            final pose : GDShadowClones_Pose = this.history.get(jre.lang.JavaMath.irem((this.head + size - (i + 1) * gap), size));
            if (this.clones.size() == i || this.clones.get(i).isDestroyed()) {
                final next : GDGameLayer = factory.create(state, pose.x, pose.y, source.gdLayerName);
                if (this.clones.size() == i) {
                    this.clones.add(next);
                } else {
                    this.owner.linkedGDGameLayerList.remove(this.clones.set(i, next));
                }
                this.owner.linkedGDGameLayerList.add(next);
                next.linkedGDGameLayerList.add(this.owner);
                next.gdObject.zOrder = source.zOrder - 1;
                next.moveDXYZ(0, 0, next.gdObject.zOrder - next.getZP());
                state.updateDepth(next);
            }
            final clone : GDGameLayer = this.clones.get(i);
            final anyType : GDObject = clone.gdObject;
            final ratio : Float = (i + 1.0) / count;
            clone.setPosition(pose.x, pose.y, anyType.zOrder);
            anyType.opacity = (jre.lang.JavaNumber.toFloat(source.opacity) *(start * (1.0 - ratio) + lastOpacity * ratio));
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal);
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical);
            if (angle) {
                anyType.setAngle(pose.angle, clone);
            }
            if (animation && anyType.setAnimationByIndex(pose.animation)) {
                clone.resetAnimation();
            }
            if (frame) {
                clone.pauseAnimation();
                clone.changeFrame(pose.frame);
            }
            clone.updateGDObject(0);
        }
        this.head = jre.lang.JavaMath.irem((this.head + 1), size);
    }

}

