// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;

// Score and retry controls for the GameOverDialog extension. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDGameOverDialog {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDGameOverDialog("", "", "", 0, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]));
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDGameOverDialog;
    private static function get_EMPTY() : GDGameOverDialog { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDGameOverDialog
    #else
    public static final EMPTY : GDGameOverDialog = new GDGameOverDialog("", "", "", 0, haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]))
    #end
    ;
    private final header : String;
    private final highScore : String;
    private final retry : String;
    private final maximum : Int;
    private final bounds : haxe.ds.Vector<Int>;
    private var ready : Bool = false;
    private var scoreLabel : String = "";
    private var challenge : String = "";
    public function new(header : String, highScore : String, retry : String, maximum : Int, bounds : haxe.ds.Vector<Int>) {
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
    }

    public function reset() : Void {
        this.ready = false;
    }

    public function setScore(score : Int) : Void {
        this.scoreLabel = "You got " + score + " points!";
        this.challenge = (score < this.maximum ? "Can you get " + this.maximum + " points?" : this.highScore);
        this.ready = true;
    }

    public function retryClicked(state : GDInstructionState, layer : GDGameLayer) : Bool {
        return this.ready && layer.isVisible() && state.titleHit(layer, this.bounds) == 0;
    }

    public function paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Void {
        if (!this.ready || width <= 0 || height <= 0 || this.bounds[0] <= 0 || this.bounds[1] <= 0) {
            return;
        }
        final font : Font = graphics.getFont();
        final color : Int = graphics.getColor();
        var jfin_N66944 : Int = 0; var jfinExc_N66944 : Dynamic = null;
        do {
            try {
            {
            final center : Int = x + Std.int(width / 2);
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, jre.lang.JavaMath.imax(12, Std.int(height / 11))));
            GDSettingsDialog.center(graphics, this.header, center, y + Std.int(height / 4));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, jre.lang.JavaMath.imax(10, Std.int(height / 16))));
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + Std.int(height * 2 / 5));
            GDSettingsDialog.center(graphics, this.challenge, center, y + Std.int(height * 3 / 5));
            final left : Int = x + jre.lang.JavaMath.idiv(this.bounds[2] * width, this.bounds[0]);
            final top : Int = y + jre.lang.JavaMath.idiv(this.bounds[3] * height, this.bounds[1]);
            final w : Int = jre.lang.JavaMath.idiv(this.bounds[4] * width, this.bounds[0]);
            final h : Int = jre.lang.JavaMath.idiv(this.bounds[5] * height, this.bounds[1]);
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2);
            GDSettingsDialog.center(graphics, this.retry, left + Std.int(w / 2), top + Std.int(h / 2));
        }
            } catch (jfinx_N66944 : Dynamic) { jfin_N66944 = 1; jfinExc_N66944 = jfinx_N66944; }
        } while (false);
        {
            graphics.setFont(font);
            graphics.setColor(color);
        }
        if (jfin_N66944 == 1) throw jfinExc_N66944;
    }

}

