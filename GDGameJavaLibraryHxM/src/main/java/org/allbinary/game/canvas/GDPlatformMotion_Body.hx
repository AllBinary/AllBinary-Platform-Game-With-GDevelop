// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMutableGrid;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDPlatformMotion_Body {
    private var controls : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public var vx : Float = 0.0;
    public var vy : Float = 0.0;
    public var remainderX : Float = 0.0;
    public var remainderY : Float = 0.0;
    public var grounded : Bool = false;
    public var footOrigin : Bool = false;
    public var graceMillis : haxe.Int64 = haxe.Int64.ofInt(-1);
    public var remainingMillis : haxe.Int64 = haxe.Int64.ofInt(0);
    public var initialStep : Bool = true;
    public var paused : Bool = false;
    public var canJump : Bool = true;
    public var jump : Bool = false;
    public var jumpHeld : Bool = false;
    public var touchJumpHeld : Bool = false;
    public var jumpSpeed : Float = 0.0;
    public var customJumpSpeed : Bool = false;
    public var evaluator : Bool = false;
    public var customSustain : Bool = false;
    public var gravity : Float = 1000.0;
    public var maxFall : Float = 700.0;
    public var customGravity : Bool = false;
    public var customMaxFall : Bool = false;
    public var flightTime : Float = 0.0;
    public var flightSpeed : Float = 0.0;
    public var flightSustain : Float = 0.0;
    public var sustainLeft : Float = 0.0;
    public var sustainDuration : Float = 0.0;
    public var diving : Bool = false;
    public var requestDive : Bool = false;
    public var dashHeld : Bool = false;
    public var dashing : Bool = false;
    public var dashReady : Bool = true;
    public var facing : Int = 1;
    public var dashTime : Float = 0.0;
    public var dashInitial : Float = 0.0;
    public var dashAcceleration : Float = 0.0;
    public var dashMax : Float = 0.0;
    public var dashGravity : Float = 0.0;
    public var minDuration : Float = 0.0;
    public var maxDuration : Float = 0.0;
    public var diveSpeed : Float = 0.0;
    public var diveGravity : Float = 0.0;
    public var diveLimit : Float = 0.0;
    public var move : Int = 0;
    public var speedLimit : Float = -1;
    public var maxSpeed : Float = 0.0;
    public var ignoreControls : Bool = false;
    public var jumpThrough : Bool = false;
    public var climbing : Bool = false;
    public var grabLadder : Bool = false;
    public var climb : Int = 0;
    public function new() {
    }
}

