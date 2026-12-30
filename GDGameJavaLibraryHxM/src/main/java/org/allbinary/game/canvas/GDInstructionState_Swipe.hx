// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.ByteArrayOutputStream;
import jre.io.InputStream;
import jre.io.OutputStream;
import jre.net.HttpURLConnection;
import jre.net.URL;
import jre.util.ArrayList;
import jre.util.ArrayDeque;
import jre.util.HashMap;
import jre.util.Iterator;
import jre.util.HashSet;
import jre.util.Random;
import jre.util.WeakHashMap;
import jre.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.lcdui.Canvas;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDStrokeSurface;
import org.allbinary.game.layer.GDLightMap;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.game.layer.GDViewControl;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layer.GDButtonEffect;
import org.allbinary.game.layer.GDBitmapText;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.graphics.GPoint;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
using StringTools;
using jre.lang.JavaStringMethods;

// The SwipeGesture extension tracks a single left button or touch in scene time.
@:allow(org.allbinary.game.canvas) class GDInstructionState_Swipe {
    public var enabled : Bool = false;
    public var active : Bool = false;
    public var pointer : Int = 0;
    public var start : haxe.Int64 = haxe.Int64.ofInt(0);
    public var end : haxe.Int64 = haxe.Int64.ofInt(0);
    public var endFrame : haxe.Int64 = haxe.Int64.ofInt(-1);
    public var x : Int = 0;
    public var y : Int = 0;
    public var lastX : Int = 0;
    public var lastY : Int = 0;
    public var layer : String = "";
    public function begin(pointer : Int, point : GPoint, now : haxe.Int64) : Void {
        if (!this.enabled || this.active) {
            return;
        }
        this.active = true;
        this.pointer = pointer;
        this.start = now;
        this.x = point.getX();
        this.y = point.getY();
        this.lastX = this.x;
        this.lastY = this.y;
    }

    public function move(pointer : Int, point : GPoint, ended : Bool, now : haxe.Int64, frame : haxe.Int64) : Void {
        if (!this.active || pointer != this.pointer) {
            return;
        }
        this.lastX = point.getX();
        this.lastY = point.getY();
        if (ended) {
            this.active = false;
            this.end = now;
            this.endFrame = frame;
        }
    }

    public function measure(expression : String) : Float {
        final dx : Int = this.lastX - this.x;
        final dy : Int = this.lastY - this.y;
        final length : Float = Math.fceil(jre.lang.JavaMath.hypot(dx, dy)
            );
        switch (StringTools.replace(StringTools.replace(expression.substring(expression.lastIndexOf(String.fromCharCode(":".code)) + 1), "this.gdUtil.", ""), "()", "")) {
            case switchValue if (switchValue == "StartPointX"):
                return this.x;
            case switchValue if (switchValue == "StartPointY"):
                return this.y;
            case switchValue if (switchValue == "EndPointX"):
                return this.lastX;
            case switchValue if (switchValue == "EndPointY"):
                return this.lastY;
            case switchValue if (switchValue == "DirectionX"):
                return dx;
            case switchValue if (switchValue == "DirectionY"):
                return dy;
            case switchValue if (switchValue == "DirectionNormX"):
                return (length == 0.0 ? 0 : dx / length);
            case switchValue if (switchValue == "DirectionNormY"):
                return (length == 0.0 ? 0 : dy / length);
            case switchValue if (switchValue == "Length"):
                return length;
            case switchValue if (switchValue == "Angle"):
                return ((Math.atan2(jre.lang.JavaNumber.toFloat(dy), jre.lang.JavaNumber.toFloat(dx))) * 180 / Math.PI);
            default:
                throw new IllegalArgumentException(expression);
        }
    }

    public function average(diagonal : Bool) : String {
        final index : Int = jre.lang.JavaMath.floorMod(jre.lang.JavaMath.d2i(Math.ffloor(this.measure("Angle") / ((diagonal ? 45 : 90)) + 0.5)), (diagonal ? 8 : 4))
            ;
        return (diagonal ? haxe.ds.Vector.fromArrayCopy((["RIGHT", "DOWN-RIGHT", "DOWN", "DOWN-LEFT", "LEFT", "UP-LEFT", "UP", "UP-RIGHT"] : Array<String>))[index] : haxe.ds.Vector.fromArrayCopy((["RIGHT", "DOWN", "LEFT", "UP"] : Array<String>))[index]);
    }

    public function value(function_ : String, now : haxe.Int64) : Float {
        final dx : Int = this.lastX - this.x;
        final dy : Int = this.lastY - this.y;
        switch (StringTools.replace(function_.substring(function_.lastIndexOf(String.fromCharCode(":".code)) + 1), "this.gdUtil.", "")) {
            case switchValue if (switchValue == "StartX"):
                return this.x;
            case switchValue if (switchValue == "StartY"):
                return this.y;
            case switchValue if (switchValue == "EndX"):
                return (this.active ? 0 : this.lastX);
            case switchValue if (switchValue == "EndY"):
                return (this.active ? 0 : this.lastY);
            case switchValue if (switchValue == "DistanceX"):
                return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.iabs(dx));
            case switchValue if (switchValue == "DistanceY"):
                return jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.iabs(dy));
            case switchValue if (switchValue == "Distance"):
                return Math.sqrt(dx * dx + dy * dy);
            case switchValue if (switchValue == "Angle"):
                return ((Math.atan2(jre.lang.JavaNumber.toFloat(dy), jre.lang.JavaNumber.toFloat(dx))) * 180 / Math.PI);
            case switchValue if (switchValue == "Duration"):
                return jre.lang.JavaNumber.promoted(jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat((((this.active ? now : this.end)) - this.start))) *0.001);
            default:
                throw new IllegalArgumentException(function_);
        }
    }

    public function direction(expected : String) : Bool {
        final dx : Int = this.lastX - this.x;
        final dy : Int = this.lastY - this.y;
        return (expected == (jre.lang.JavaMath.iabs(dx) > jre.lang.JavaMath.iabs(dy) ? ((dx < 0 ? "Left" : "Right")) : ((dy < 0 ? "Up" : "Down"))));
    }

    public function new() {
    }
}

