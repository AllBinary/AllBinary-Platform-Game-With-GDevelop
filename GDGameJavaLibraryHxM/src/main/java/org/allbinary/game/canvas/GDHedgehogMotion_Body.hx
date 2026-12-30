// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDHedgehogMotion_Body {
    public var x : Float;
    public var y : Float;
    public var vx : Float = 0.0;
    public var vy : Float = 0.0;
    public var grounded : Bool = false;
    public var placed : Bool = false;
    public var left : Bool = false;
    public var right : Bool = false;
    public var jump : Bool = false;
    public var previousJump : Bool = false;
    public function new(layer : GDGameLayer) {
        this.x = jre.lang.JavaNumber.toFloat(layer.getXP());
        this.y = jre.lang.JavaNumber.toFloat(layer.getYP());
    }

}

