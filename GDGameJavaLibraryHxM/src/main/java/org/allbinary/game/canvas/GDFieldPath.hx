// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.Arrays;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDMarchingField;
import org.allbinary.game.layer.GDPrimitiveDrawing;
using StringTools;
using jre.lang.JavaStringMethods;

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath {
    private final width : Float;
    private final height : Float;
    private final minimumLength : Float;
    private var x : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...32) 0.0]);
    private var y : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...32) 0.0]);
    private var count : Int = 0;
    private var frame : haxe.Int64 = haxe.Int64.ofInt(-1);
    private var length : Float = 0.0;
    private var start : Bool = false;
    private var vertex : Bool = false;
    private var done : Bool = false;
    private var drawing : Bool = false;
    public var hitX : Float = 0.0;
    public var hitY : Float = 0.0;
    public function new(width : Float, height : Float, minimumLength : Float) {
        this.width = jre.lang.JavaMath.dmax(1, width);
        this.height = jre.lang.JavaMath.dmax(1, height);
        this.minimumLength = minimumLength;
    }

    private function append(x : Float, y : Float) : Void {
        if (this.count == this.x.length) {
            this.x = Arrays.copyOf(this.x, this.count * 2);
            this.y = Arrays.copyOf(this.y, this.count * 2);
        }
        if (this.count > 0) {
            this.length += jre.lang.JavaNumber.toInt(jre.lang.JavaMath.hypot(this.x[this.count - 1] - x, this.y[this.count - 1] - y)
            );
        }
        this.x[this.count] = x;
        this.y[this.count] = y;
        this.count++;
    }

    public function reset(down : Bool, x : Float, y : Float) : Void {
        this.start = false;
        this.vertex = false;
        this.done = false;
        this.drawing = down;
        this.count = 0;
        this.length = 0;
        if (down) {
            this.append(x, y);
        }
    }

    public function step(frame : haxe.Int64, down : Bool, x : Float, y : Float) : Bool {
        if (this.frame == frame) {
            return false;
        }
        this.frame = frame;
        this.start = false;
        this.vertex = false;
        this.done = false;
        if (!this.drawing && down) {
            this.reset(true, x, y);
            this.start = true;
        } else if (this.drawing) {
            final last : Int = this.count - 1;
            if (Math.ffloor(x / this.width) != Math.ffloor(this.x[last] / this.width) || Math.ffloor(y / this.height) != Math.ffloor(this.y[last] / this.height)) {
                this.append(x, y);
                this.vertex = true;
            }
            if (!down) {
                this.drawing = false;
                this.done = this.length >= this.minimumLength;
                this.vertex = false;
            }
        }
        return true;
    }

    public function condition(type : String) : Bool {
        if (StringTools.endsWith(type, "::PathIsStarted")) {
            return this.start;
        }
        if (StringTools.endsWith(type, "::VertexIsAdded")) {
            return this.vertex;
        }
        if (StringTools.endsWith(type, "::PathIsDone")) {
            return this.done;
        }
        if (StringTools.endsWith(type, "::IsDrawingPath")) {
            return this.drawing;
        }
        if (StringTools.endsWith(type, "::PathIsLongEnough")) {
            return this.length >= this.minimumLength;
        }
        if (StringTools.endsWith(type, "::HasIntersection")) {
            return this.crossed();
        }
        return false;
    }

    private function crossed() : Bool {
        final last : Int = this.count - 1;
        if (last < 3) {
            return false;
        }
        final ax : Float = this.x[last - 1];
        final ay : Float = this.y[last - 1];
        final dx : Float = this.x[last] - ax;
        final dy : Float = this.y[last] - ay;
        for (i in 1...Std.int(last - 1)) {
            final ex : Float = this.x[i] - this.x[i - 1];
            final ey : Float = this.y[i] - this.y[i - 1];
            final divisor : Float = dx * ey - dy * ex;
            if (divisor == 0.0) {
                continue;
            }
            final ux : Float = this.x[i - 1] - ax;
            final uy : Float = this.y[i - 1] - ay;
            final t : Float = (ux * ey - uy * ex) / divisor;
            final u : Float = (ux * dy - uy * dx) / divisor;
            if (t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0) {
                this.hitX = ax + t * dx;
                this.hitY = ay + t * dy;
                return true;
            }
        }
        return false;
    }

    public function intersects(field : GDMarchingField, x : Float, y : Float) : Bool {
        for (i in 0...this.count + 1) {
            final px : Float = (i == this.count ? x : this.x[i]);
            final py : Float = (i == this.count ? y : this.y[i]);
            if (field.contains(px, py)) {
                this.hitX = px;
                this.hitY = py;
                return true;
            }
        }
        return false;
    }

    public function deposit(field : GDMarchingField) : Void {
        for (i in 1...this.count) {
            field.stroke_double_double_double_double_double_double_boolean(this.x[i - 1], this.y[i - 1], this.x[i], this.y[i], 10, 1.5, false);
        }
    }

    public function display(layer : GDGameLayer, x : Float, y : Float) : Void {
        if (!(Std.isOfType(layer.primitiveDrawing, GDPrimitiveDrawing))) {
            return;
        }
        final painter : GDPrimitiveDrawing = (cast layer.primitiveDrawing : GDPrimitiveDrawing);
        painter.clearShapes();
        if (!this.drawing) {
            return;
        }
        for (i in 1...this.count + 1) {
            final px : Float = (i == this.count ? x : this.x[i]);
            final py : Float = (i == this.count ? y : this.y[i]);
            painter.draw(false, jre.lang.JavaMath.d2i(this.x[i - 1]) - layer.getXP(), jre.lang.JavaMath.d2i(this.y[i - 1]) - layer.getYP(), jre.lang.JavaMath.d2i(px) - layer.getXP(), jre.lang.JavaMath.d2i(py) - layer.getYP(), 4);
        }
    }

}

