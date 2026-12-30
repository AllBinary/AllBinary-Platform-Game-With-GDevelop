// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;

@:allow(org.allbinary.game.canvas) class GDGamepadTester_Control {
    public final name : String;
    public final frame : String;
    public final button : String = null;
    public final x : Int;
    public final y : Int;
    public final image : GDWorldImage;
    public function new(state : GDInstructionState, spec : haxe.ds.Vector<String>) {
        this.name = spec[0];
        this.frame = spec[1];
        this.image = state.worldImage(spec[2])[0];
        this.x = jre.lang.JavaNumber.toInt(Std.parseFloat(spec[3]));
        this.y = jre.lang.JavaNumber.toInt(Std.parseFloat(spec[4]));
        if (StringTools.endsWith(this.name, "_Button")) {
            this.button = this.name.substring(0, this.name.length - 7);
        } else if (("LeftTrigger" == this.name)) {
            this.button = "LT";
        } else if (("RightTrigger" == this.name)) {
            this.button = "RT";
        } else {
            this.button = this.name;
        }
    }

}

