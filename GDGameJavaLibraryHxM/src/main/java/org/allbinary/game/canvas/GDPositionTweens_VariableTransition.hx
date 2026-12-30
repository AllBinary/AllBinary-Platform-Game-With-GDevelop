// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashSet;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDPositionTweens_VariableTransition extends GDPositionTweens_Transition {
    private final variables : GDInstructionVariables;
    private final path : String;
    private final initial : Float;
    private final target : Float;
    public function new(layer : GDGameLayer, name : String, path : String, variables : GDInstructionVariables, target : Float, easing : String, start : haxe.Int64, duration : haxe.Int64, destroy : Bool) {
        super(layer, name, true, layer.getXP(), easing, start, duration, destroy);
        this.variables = variables;
        this.path = path;
        this.target = target;
        final value : Any = variables.get(this.owner, path);
        this.initial = (jre.lang.JavaObject.isNumber(value) ? jre.lang.JavaObject.doubleValue(((cast value : Dynamic))) : 0.0);
    }

    // throws Exception
    public override function apply(progress : Float) : Void {
        this.variables.set(this.owner, this.path, (progress == 1.0 ? this.target : this.initial + (this.target - this.initial) * progress));
    }

}

