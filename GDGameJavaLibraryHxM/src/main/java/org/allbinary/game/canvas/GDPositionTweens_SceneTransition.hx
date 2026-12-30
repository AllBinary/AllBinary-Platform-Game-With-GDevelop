// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashSet;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDPositionTweens_SceneTransition {
    private final scene : GDSceneGlobals;
    private final variables : GDInstructionVariables;
    private final name : String;
    private final path : String;
    private final easing : String;
    private final initial : Float;
    private final target : Float;
    private final start : haxe.Int64;
    private final duration : haxe.Int64;
    public function new(scene : GDSceneGlobals, variables : GDInstructionVariables, name : String, path : String, target : Float, easing : String, start : haxe.Int64, duration : haxe.Int64) {
        this.scene = scene;
        this.variables = variables;
        this.name = name;
        this.path = path;
        this.target = target;
        this.easing = easing;
        this.start = start;
        this.duration = duration;
        final value : Any = variables.get(scene, path);
        this.initial = (jre.lang.JavaObject.isNumber(value) ? jre.lang.JavaObject.doubleValue(((cast value : Dynamic))) : 0);
    }

    // throws Exception
    public function update(now : haxe.Int64) : Bool {
        final t : Float = (this.duration <= 0 ? 1 : jre.lang.JavaMath.dmin(1, jre.lang.JavaMath.dmax(0, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat((now - this.start))) /jre.lang.JavaNumber.toFloat(this.duration))));
        final value : Float = (t >= 1.0 ? this.target : this.initial + (this.target - this.initial)* jre.lang.JavaNumber.toFloat(GDPositionTweens.eased(t, this.easing)));
        this.variables.set(this.scene, this.path, value);
        return t >= 1.0;
    }

}

