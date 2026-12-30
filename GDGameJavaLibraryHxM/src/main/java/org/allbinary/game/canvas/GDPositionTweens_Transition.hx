// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashSet;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDPositionTweens_Transition {
    public final layer : GDGameLayer;
    public final owner : GDObject;
    public final name : String;
    public final horizontal : Bool;
    public var distance : Float;
    public var angular : Bool = false;
    public var resizing : Bool = false;
    public var scaling : Bool = false;
    public var initialScaleX : Float = 0.0;
    public var initialScaleY : Float = 0.0;
    public var initialSize : Int = 0;
    public var alpha : Bool = false;
    public var initialOpacity : Float = 0.0;
    public var initialAngle : Int = 0;
    public final easing : String;
    public final start : haxe.Int64;
    public final duration : haxe.Int64;
    public final destroy : Bool;
    public var advanced : Int = 0;
    public var otherDistance : Float = 0.0;
    public var otherAdvanced : Int = 0;
    public function new(layer : GDGameLayer, name : String, horizontal : Bool, target : Float, easing : String, start : haxe.Int64, duration : haxe.Int64, destroy : Bool) {
        this.layer = layer;
        this.owner = layer.gdObject;
        this.name = name;
        this.horizontal = horizontal;
        this.distance = target - ((horizontal ? layer.getXP() : layer.getYP()));
        this.easing = easing;
        this.start = start;
        this.duration = duration;
        this.destroy = destroy;
    }

    public function progress(now : haxe.Int64) : Float {
        return (this.duration <= 0 ? 1.0 : jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat((now - this.start))) /jre.lang.JavaNumber.toFloat(this.duration))));
    }

    // throws Exception
    public function update(now : haxe.Int64) : Bool {
        if (this.layer.gdObject != this.owner || this.layer.isDestroyed()) {
            return true;
        }
        final t : Float = this.progress(now);
        this.apply(GDPositionTweens.eased(t, this.easing));
        if (t >= 1.0 && this.destroy) {
            this.layer.setDestroyed(true);
        }
        return t >= 1.0;
    }

    // throws Exception
    public function apply(progress : Float) : Void {
        final amount : Int = (jre.lang.JavaMath.roundD(this.distance * progress)).low;
        final delta : Int = amount - this.advanced;
        this.advanced = amount;
        final otherAmount : Int = (jre.lang.JavaMath.roundD(this.otherDistance * progress)).low;
        final otherDelta : Int = otherAmount - this.otherAdvanced;
        this.otherAdvanced = otherAmount;
        if (this.scaling) {
            this.owner.scaleX = (this.initialScaleX + this.distance * progress);
            this.owner.scaleY = (this.initialScaleY + this.otherDistance * progress);
            this.layer.updateGDObject(0);
        } else if (this.resizing) {
            final dimension : Int = jre.lang.JavaMath.imax(0, this.initialSize + amount);
            this.layer.gdObject.updateSize((this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension));
            this.layer.updateSize();
        } else if (this.alpha) {
            this.layer.gdObject.opacity = (this.initialOpacity + this.distance * progress);
            this.layer.updateGDObject(0);
        } else if (this.angular) {
            if (delta != 0) {
                this.layer.gdObject.setAngle(((((this.initialAngle + amount)) << 16) >> 16), this.layer);
            }
        } else if (delta != 0 || otherDelta != 0) {
            this.layer.setPosition(this.layer.getXP() + ((this.horizontal ? delta : otherDelta)), this.layer.getYP() + ((this.horizontal ? otherDelta : delta)), this.layer.getZP());
            this.layer.updateGDObject(0);
        }
    }

}

