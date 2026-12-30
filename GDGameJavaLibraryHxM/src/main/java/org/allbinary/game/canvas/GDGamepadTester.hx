// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
using StringTools;
using jre.lang.JavaStringMethods;

// Passive GamepadTester row. Only the local input adapter updates controller state. 
@:allow(org.allbinary.game.canvas) class GDGamepadTester {
    public static final NONE : haxe.ds.Vector<GDGamepadTester> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private static final CELL : Int = 100;
    private static final MARKER : Int = 16;
    private static final TRAVEL : Int = 34;
    private static final WHITE : Int = 0xffffff;
    private final state : GDInstructionState;
    private final controls : ArrayList<GDGamepadTester_Control> = new ArrayList();
    private final sceneWidth : Int;
    private final sceneHeight : Int;
    private final width : Int;
    private final height : Int;
    public final player : Int;
    public function new(state : GDInstructionState, player : Int, specs : haxe.ds.Vector<haxe.ds.Vector<String>>, width : Int, height : Int, sceneWidth : Int, sceneHeight : Int) {
        this.state = state;
        this.player = player;
        this.width = width;
        this.height = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        for (jforeachN67159 in jre.lang.JavaIterable.of(specs)) {
            var spec : haxe.ds.Vector<String> = jforeachN67159;
            if (spec.length == 5 && !spec[2].isEmpty()) {
                this.controls.add(new GDGamepadTester_Control(state, spec));
            }
        }
    }

    public function connected() : Bool {
        return !this.state.gamepadType(this.player).isEmpty();
    }

    public function direction() : String {
        if (this.state.buttonHeld(this.player, "Right")) {
            return "Right";
        }
        if (this.state.buttonHeld(this.player, "Left")) {
            return "Left";
        }
        if (this.state.buttonHeld(this.player, "Down")) {
            return "Down";
        }
        if (this.state.buttonHeld(this.player, "Up")) {
            return "Up";
        }
        return "Default";
    }

    public function offset(right : Bool, vertical : Bool) : Int {
        return jre.lang.JavaMath.roundF(GDGamepadTester.TRAVEL * this.state.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")));
    }

    private function draw(graphics : Graphics, control : GDGamepadTester_Control, left : Int, top : Int, scale : Float, alpha : Int, direction : String) : Void {
        if (("Dpad" == control.name) && !(direction == control.frame)) {
            return;
        }
        final down : Bool = this.state.buttonHeld(this.player, control.button);
        var x : Int = control.x;
        var y : Int = control.y;
        var w : Int = GDGamepadTester.CELL;
        var h : Int = GDGamepadTester.CELL;
        if (("Cursor" == control.frame)) {
            final right : Bool = ("RightStick" == control.name);
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            x += jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((GDGamepadTester.CELL - w), 2) + this.offset(right, false));
            y += jre.lang.JavaNumber.toInt(jre.lang.JavaNumber.divide((GDGamepadTester.CELL - h), 2) + this.offset(right, true));
        } else if (("Bar" == control.frame)) {
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        }
        final screenX : Int = left + (jre.lang.JavaMath.roundD(x * scale)).low;
        final screenY : Int = top + (jre.lang.JavaMath.roundD(y * scale)).low;
        final screenW : Int = (jre.lang.JavaMath.roundD(w * scale)).low;
        final screenH : Int = (jre.lang.JavaMath.roundD(h * scale)).low;
        if (down && !("Bar" == control.frame)) {
            graphics.setColor(0xfff7bd53);
            graphics.fillRect(screenX, screenY, screenW, screenH);
        }
        if (alpha == 255 && screenW == control.image.getSource().getWidth() && screenH == control.image.getSource().getHeight()) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP);
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester.WHITE);
        }
    }

    public function paint(graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Void {
        final alpha : Int = jre.lang.JavaNumber.toInt(layer.gdObject.opacity);
        if (alpha <= 0) {
            return;
        }
        final availableWidth : Int = graphics.getClipWidth();
        final availableHeight : Int = graphics.getClipHeight();
        final scale : Float = (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? jre.lang.JavaMath.dmin(1.0, jre.lang.JavaMath.dmin(availableWidth / this.sceneWidth, availableHeight / this.sceneHeight)) : 1);
        final left : Int = (jre.lang.JavaMath.roundD(x * scale)).low;
        final top : Int = (jre.lang.JavaMath.roundD(y * scale)).low;
        final oldColor : Int = graphics.getColor();
        final oldFont : Font = graphics.getFont();
        var jfin_N70539 : Int = 0; var jfinExc_N70539 : Dynamic = null;
        do {
            try {
            {
            final online : Bool = this.connected();
            graphics.setColor((online ? 0xff404040 : 0xff292929));
            graphics.fillRect(left, top, (jre.lang.JavaMath.roundD(this.width * scale)).low, (jre.lang.JavaMath.roundD(this.height * scale)).low);
            final direction : String = this.direction();
            for (jforeachN70890 in jre.lang.JavaIterable.of(this.controls)) {
                var control : GDGamepadTester_Control = jforeachN70890;
                this.draw(graphics, control, left, top, scale, alpha, direction);
            }
            final center : Int = left + (jre.lang.JavaMath.roundD(65.0 * scale)).low;
            graphics.setColor((online ? 0xffe4e4e4 : 0xff989898));
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, jre.lang.JavaMath.imax(12, jre.lang.JavaMath.d2i((46.0 * scale)))));
            graphics.drawString("P" + this.player, center, top + jre.lang.JavaMath.d2i((53.0 * scale)), Graphics.HCENTER | Graphics.TOP);
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, jre.lang.JavaMath.imax(9, jre.lang.JavaMath.d2i((16.0 * scale)))));
            graphics.drawString((online ? "Connected" : "Disconnected"), center, top + jre.lang.JavaMath.d2i((123.0 * scale)), Graphics.HCENTER | Graphics.TOP);
        }
            } catch (jfinx_N70539 : Dynamic) { jfin_N70539 = 1; jfinExc_N70539 = jfinx_N70539; }
        } while (false);
        {
            graphics.setFont(oldFont);
            graphics.setColor(oldColor);
        }
        if (jfin_N70539 == 1) throw jfinExc_N70539;
    }

}

