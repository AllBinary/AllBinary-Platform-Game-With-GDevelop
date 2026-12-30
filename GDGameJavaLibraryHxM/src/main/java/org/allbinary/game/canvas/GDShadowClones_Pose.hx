// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

@:allow(org.allbinary.game.canvas) class GDShadowClones_Pose {
    private var x : Int = 0;
    private var y : Int = 0;
    @:jshort private var angle : Int = 0;
    private var scaleX : Float = 0.0;
    private var scaleY : Float = 0.0;
    private var animation : Int = 0;
    private var frame : Int = 0;
    public function read(owner : GDGameLayer) : Void {
        final anyType : GDObject = owner.gdObject;
        this.x = anyType.X();
        this.y = anyType.Y();
        this.angle = (((jre.lang.JavaNumber.toInt(anyType.Angle())) << 16) >> 16);
        this.scaleX = jre.lang.JavaNumber.toFloat(anyType.scaleX);
        this.scaleY = jre.lang.JavaNumber.toFloat(anyType.scaleY);
        this.animation = anyType.animation;
        this.frame = owner.getIndexedAnimationInterface().getFrame();
    }

    public function new() {
    }
}

