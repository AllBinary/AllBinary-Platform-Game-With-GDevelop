// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashSet;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDPositionTweens_CameraTransition {
    public final state : GDInstructionState;
    public final name : String;
    public final layer : String;
    public final easing : String;
    public final fromX : Int;
    public final fromY : Int;
    public final toX : Float;
    public final toY : Float;
    public final start : haxe.Int64;
    public final duration : haxe.Int64;
    public function new(state : GDInstructionState, name : String, layer : String, x : Float, y : Float, easing : String, duration : haxe.Int64) {
        this.state = state;
        this.name = name;
        this.layer = layer;
        this.easing = easing;
        this.fromX = state.cameraLeft(layer);
        this.fromY = state.cameraTop(layer);
        this.toX = x;
        this.toY = y;
        this.start = state.sceneTime();
        this.duration = duration;
    }

    public function update(now : haxe.Int64) : Bool {
        final t : Float = (this.duration <= 0 ? 1 : jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat((now - this.start))) /jre.lang.JavaNumber.toFloat(this.duration))));
        final progress : Float = (t >= 1.0 ? 1 : GDPositionTweens.eased(t, this.easing));
        this.state.centerWorldView(this.layer, (jre.lang.JavaMath.roundD(this.fromX + (this.toX - this.fromX) * progress)).low, (jre.lang.JavaMath.roundD(this.fromY + (this.toY - this.fromY) * progress)).low);
        return t >= 1.0;
    }

}

