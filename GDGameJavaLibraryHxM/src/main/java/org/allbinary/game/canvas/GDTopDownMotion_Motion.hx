// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;

@:allow(org.allbinary.game.canvas) class GDTopDownMotion_Motion {
    public var vx : Float = 0.0;
    public var vy : Float = 0.0;
    public var remainderX : Float = 0.0;
    public var remainderY : Float = 0.0;
    public var remainderAngle : Float = 0.0;
    public var movementAngle : Float = 0.0;
    public var speedSetting : Float = -1;
    public var decelerationSetting : Float = -1;
    public var defaultControls : Int = -1;
    public var controls : Int = 0;
    public var cellSize : Int = 0;
    public var offsetX : Int = 0;
    public var offsetY : Int = 0;
    public var brakingX : Bool = false;
    public var brakingY : Bool = false;
    public var pixelIsometric : Bool = false;
    public var navigationCollision : Bool = false;
    public var targetX : Int = 0;
    public var targetY : Int = 0;
    public final barriers : ArrayList<GDGameLayer> = new ArrayList();
    public function new() {
    }
}

