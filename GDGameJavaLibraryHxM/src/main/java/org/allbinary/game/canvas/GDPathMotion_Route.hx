// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import jre.util.ArrayList;
import jre.util.Collections;
import jre.util.PriorityQueue;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDPathMotion_Route {
    public final points : ArrayList<haxe.ds.Vector<Int>> = new ArrayList();
    public var x : Float;
    public var y : Float;
    public var speed : Float = 0.0;
    public var angle : Float;
    public var heading : Float = 0.0;
    public var targetX : Int;
    public var targetY : Int;
    public var next : Int = 0;
    public var pending : Bool = true;
    public var failedRefresh : Bool = false;
    public function new(anyType : GDObject, x : Int, y : Int) {
        this.x = jre.lang.JavaNumber.toFloat(anyType.X());
        this.y = jre.lang.JavaNumber.toFloat(anyType.Y());
        this.angle = jre.lang.JavaNumber.toFloat(anyType.Angle());
        this.targetX = x;
        this.targetY = y;
    }

}

