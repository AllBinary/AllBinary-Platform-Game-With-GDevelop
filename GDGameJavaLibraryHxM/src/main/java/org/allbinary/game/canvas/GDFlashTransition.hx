// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
using StringTools;
using jre.lang.JavaStringMethods;

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition {
    public static final NONE : haxe.ds.Vector<GDFlashTransition> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private final clock : GDInstructionState;
    private final start : haxe.Int64;
    private final duration : haxe.Int64;
    private final color : Int;
    private final opacity : Int;
    private final type : String;
    private final direction : String;
    private var row : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function new(clock : GDInstructionState, color : Int, seconds : Float, type : String, direction : String, opacity : Int) {
        this.clock = clock;
        this.start = clock.sceneTime();
        this.duration = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), jre.lang.JavaMath.roundD(seconds * 1000.0));
        this.color = color & 0xffffff;
        this.opacity = (opacity <= 0 ? 255 : jre.lang.JavaMath.imin(255, opacity));
        this.type = ((type.length == 0) ? "Flash" : type);
        this.direction = direction;
    }

    public function ended() : Bool {
        return this.clock.sceneTime() - this.start >= this.duration;
    }

    public function progress() : Float {
        final elapsed : haxe.Int64 = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), this.clock.sceneTime() - this.start);
        final t : Float = (this.duration == 0 ? 1 : jre.lang.JavaMath.dmin(1.0, jre.lang.JavaNumber.toFloat(elapsed)/ jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(this.duration))));
        if ((this.direction == "Backward")) {
            return 1.0 - t;
        }
        if ((this.direction == "Both")) {
            return jre.lang.JavaMath.dmin(2.0 * t, 2.0 * (1.0 - t));
        }
        return t;
    }

    public function paint(graphics : Graphics) : Void {
        final progress : Float = this.progress();
        if (progress <= 0.0) {
            return;
        }
        final left : Int = graphics.getClipX();
        final top : Int = graphics.getClipY();
        final width : Int = graphics.getClipWidth();
        final height : Int = graphics.getClipHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        final alpha : Int = ((this.type == "Flash") ? (jre.lang.JavaMath.roundD(progress * this.opacity)).low : this.opacity);
        if (alpha == 0) {
            return;
        }
        final w : Int = ((this.type == "Horizontal") ? (jre.lang.JavaMath.roundD(progress * width)).low : width);
        final h : Int = ((this.type == "Vertical") ? (jre.lang.JavaMath.roundD(progress * height)).low : height);
        if (w == 0 || h == 0) {
            return;
        }
        final circle : Bool = (this.type == "Circular") && progress < 1.0;
        final radius : Int = jre.lang.JavaMath.d2i(Math.fceil((jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(width, height)
            ) *0.5 + 1.0) * progress));
        if (alpha == 255) {
            final original : Int = graphics.getColor();
            var jfin_N67954 : Int = 0; var jfinExc_N67954 : Dynamic = null;
            do {
                try {
                {
                graphics.setColor(0xff000000 | this.color);
                if (circle) {
                    graphics.fillArc(left + Std.int(width / 2) - radius, top + Std.int(height / 2) - radius, radius * 2, radius * 2, 0, 360);
                } else {
                    graphics.fillRect(left, top, w, h);
                }
            }
                } catch (jfinx_N67954 : Dynamic) { jfin_N67954 = 1; jfinExc_N67954 = jfinx_N67954; }
            } while (false);
            {
                graphics.setColor(original);
            }
            if (jfin_N67954 == 1) throw jfinExc_N67954;
            return;
        }
        if (this.row.length < w) {
            this.row = haxe.ds.Vector.fromArrayCopy([for (index in 0...w) 0]);
        }
        Arrays.fill(this.row, (alpha << 24) | this.color);
        for (y in 0...h) {
            var inset : Int = 0;
            if (circle) {
                final dy : Int = y - Std.int(height / 2);
                if (jre.lang.JavaMath.iabs(dy) >= radius) {
                    continue;
                }
                final half : Int = jre.lang.JavaMath.d2i(Math.sqrt(radius * radius - dy * dy));
                inset = jre.lang.JavaMath.imax(0, Std.int(width / 2) - half);
            }
            graphics.drawRGB(this.row, 0, w, left + inset, top + y, w - 2 * inset, 1, true);
        }
    }

}

