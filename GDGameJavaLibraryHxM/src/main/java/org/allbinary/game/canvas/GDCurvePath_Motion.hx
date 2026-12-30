// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;

@:allow(org.allbinary.game.canvas) class GDCurvePath_Motion {
    public final track : GDCurvePath_Track;
    public final x : Float;
    public final y : Float;
    public final repeat : Bool;
    public var speed : Float = 0.0;
    public var target : Float = 0.0;
    public var acceleration : Float = 0.0;
    public var offset : Float = 0.0;
    public var angle : Float = 0.0;
    public function new(track : GDCurvePath_Track, layer : GDGameLayer, repeat : Bool) {
        this.track = track;
        this.x = layer.getXP() - track.points.get(0)[0];
        this.y = layer.getYP() - track.points.get(0)[1];
        this.repeat = repeat;
    }

}

