// Generated Code Do Not Modify
package org.allbinary.game.layer;

using StringTools;
using jre.lang.JavaStringMethods;

// Clockwise phase follows the four edge durations, with a movable origin. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDRectanglePath {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDRectanglePath();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDRectanglePath;
    private static function get_EMPTY() : GDRectanglePath { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDRectanglePath
    #else
    public static final EMPTY : GDRectanglePath = new GDRectanglePath()
    #end
    ;
    private var left : Float;
    private var right : Float;
    private var top : Float;
    private var bottom : Float;
    private var horizontal : Float;
    private var vertical : Float;
    private var progress : Float = 0.0;
    private var easing : String = "";
    private var previousX : Int;
    private var previousY : Int;
    private var clockwise : Bool;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDRectanglePath);
        if (args.length == 0) {
            this._newGDRectanglePath0();
        }
        else if (args.length == 8) {
            final layer : GDGameLayer = args[0];
            final width : Float = args[1];
            final height : Float = args[2];
            final horizontal : Float = args[3];
            final vertical : Float = args[4];
            final clockwise : Bool = args[5];
            final corner : String = args[6];
            final easing : String = args[7];
            this._newGDRectanglePath1(layer, width, height, horizontal, vertical, clockwise, corner, easing);
        }
    }

    private function _newGDRectanglePath0() : Void {
    }

    private function _newGDRectanglePath1(layer : GDGameLayer, width : Float, height : Float, horizontal : Float, vertical : Float, clockwise : Bool, corner : String, easing : String) : Void {
        this.previousX = layer.getXP();
        this.previousY = layer.getYP();
        this.left = this.previousX - ((StringTools.contains(corner, "right") ? width : 0));
        this.top = this.previousY - ((StringTools.startsWith(corner, "Bottom") ? height : 0));
        this.right = this.left + width;
        this.bottom = this.top + height;
        this.horizontal = jre.lang.JavaMath.dmax(0.001, horizontal);
        this.vertical = jre.lang.JavaMath.dmax(0.001, vertical);
        this.clockwise = clockwise;
        this.easing = easing;
        this.corner(corner);
    }

    private function duration() : Float {
        return 2.0 * (this.horizontal + this.vertical);
    }

    public function nearestCorner(x : Float, y : Float) : Void {
        final rightSide : Bool = jre.lang.JavaMath.dabs(this.right - x) < jre.lang.JavaMath.dabs(this.left - x);
        final bottomSide : Bool = jre.lang.JavaMath.dabs(this.bottom - y) < jre.lang.JavaMath.dabs(this.top - y);
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner"));
        }
    }

    public function corner(corner : String) : Void {
        switch (corner) {
            case switchValue if (switchValue == "Top-right corner"):
                this.progress = this.horizontal / this.duration();
                
            case switchValue if (switchValue == "Bottom-right corner"):
                this.progress = 0.5;
                
            case switchValue if (switchValue == "Bottom-left corner"):
                this.progress = 0.5 + this.horizontal / this.duration();
                
            default:
                this.progress = 0.0;
        }
    }

    private function edge() : Int {
        final t : Float = this.progress * this.duration();
        if (t < this.horizontal) {
            return 0;
        }
        if (t < this.horizontal + this.vertical) {
            return 1;
        }
        if (t < 2.0 * this.horizontal + this.vertical) {
            return 2;
        }
        return 3;
    }

    public function matches(condition : String) : Bool {
        final edge : Int = this.edge();
        final moving : Int = (edge + ((this.clockwise ? 0 : 2))) % 4;
        switch (condition) {
            case switchValue if (switchValue == "IsMovingClockwise"):
                return this.clockwise;
            case switchValue if (switchValue == "IsMovingRight"):
                return moving == 0;
            case switchValue if (switchValue == "IsMovingDown"):
                return moving == 1;
            case switchValue if (switchValue == "IsMovingLeft"):
                return moving == 2;
            case switchValue if (switchValue == "IsMovingUp"):
                return moving == 3;
            case switchValue if (switchValue == "IsOnTop"):
                return edge == 0;
            case switchValue if (switchValue == "IsOnRight"):
                return edge == 1;
            case switchValue if (switchValue == "IsOnBottom"):
                return edge == 2;
            case switchValue if (switchValue == "IsOnLeft"):
                return edge == 3;
            default:
                throw new IllegalArgumentException(condition);
        }
    }

    public function value(property : String) : Float {
        switch (property) {
            case switchValue if (switchValue == "HorizontalEdgeDuration"):
                return this.horizontal;
            case switchValue if (switchValue == "VerticalEdgeDuration"):
                return this.vertical;
            case switchValue if (switchValue == "Left"):
                return this.left;
            case switchValue if (switchValue == "Right"):
                return this.right;
            case switchValue if (switchValue == "Top"):
                return this.top;
            case switchValue if (switchValue == "Bottom"):
                return this.bottom;
            case switchValue if (switchValue == "Width"):
                return this.right - this.left;
            case switchValue if (switchValue == "Height"):
                return this.bottom - this.top;
            case switchValue if (switchValue == "LoopDuration"):
                return this.duration();
            case switchValue if (switchValue == "CurrentTime"):
                return this.progress * this.duration();
            default:
                throw new IllegalArgumentException(property);
        }
    }

    public function toggle() : Void {
        this.clockwise = !this.clockwise;
    }

    public function set(property : String, value : Float) : Void {
        switch (property) {
            case switchValue if (switchValue == "SetLeft"):
                this.left = value;
                
            case switchValue if (switchValue == "SetRight"):
                this.right = value;
                
            case switchValue if (switchValue == "SetTop"):
                this.top = value;
                
            case switchValue if (switchValue == "SetBottom"):
                this.bottom = value;
                
            case switchValue if (switchValue == "SetHorizontalEdgeDuration"):
                this.horizontal = jre.lang.JavaMath.dmax(0.001, value);
                
            case switchValue if (switchValue == "SetVerticalEdgeDuration"):
                this.vertical = jre.lang.JavaMath.dmax(0.001, value);
                
            default:
                throw new IllegalArgumentException(property);
        }
    }

    private function ease(t : Float) : Float {
        if (("easeInOutSine" == this.easing)) {
            return (1.0 - Math.cos(jre.lang.JavaNumber.toFloat(Math.PI) *t)) * 0.5;
        }
        if (("easeInOutBack" == this.easing)) {
            final s : Float = 1.70158 * 1.525;
            final x : Float = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        }
        if (("easeInOutQuad" == this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        return t;
    }

    // throws Exception
    public function step(layer : GDGameLayer, millis : haxe.Int64) : Void {
        if (this == GDRectanglePath.EMPTY) {
            return;
        }
        final dx : Int = jre.lang.JavaNumber.toInt(layer.getXP() - this.previousX);
        final dy : Int = jre.lang.JavaNumber.toInt(layer.getYP() - this.previousY);
        this.left += dx;
        this.right += dx;
        this.top += dy;
        this.bottom += dy;
        final time : Float = this.duration() * this.progress;
        final edge : Int = this.edge();
        var x : Float = this.left;
        var y : Float = this.top;
        final width : Float = this.right - this.left;
        final height : Float = this.bottom - this.top;
        switch (edge) {
            case switchValue if (switchValue == 0):
                x += width * this.ease(time / this.horizontal);
                
            case switchValue if (switchValue == 1):
                x = this.right;
                y += height * this.ease((time - this.horizontal) / this.vertical);
                
            case switchValue if (switchValue == 2):
                y = this.bottom;
                x = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal);
                
            case switchValue if (switchValue == 3):
                y = this.bottom - height * this.ease((time - 2.0 * this.horizontal - this.vertical) / this.vertical);
                
            default:
                throw new IllegalStateException();
        }
        this.previousX = (jre.lang.JavaMath.roundD(x)).low;
        this.previousY = (jre.lang.JavaMath.roundD(y)).low;
        layer.gdObject.setX(this.previousX);
        layer.gdObject.setY(this.previousY);
        layer.updatePosition();
        this.progress += jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(haxe.Int64.ofInt(((this.clockwise ? 1 : -1))) * millis)) /(1000.0 * this.duration());
        this.progress -= Math.ffloor(this.progress);
    }

}

