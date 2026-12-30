// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;

@:allow(org.allbinary.game.canvas) class GDSettingsDialog_Item {
    public final kind : Int;
    public final id : String;
    public final low : Float;
    public final high : Float;
    public final step : Float;
    public final initial : Float;
    public final choices : haxe.ds.Vector<String>;
    public final suffix : String;
    public var value : Float = 0.0;
    public function new(kind : Int, id : String, low : Float, high : Float, step : Float, initial : Float, choices : haxe.ds.Vector<String>, suffix : String) {
        this.kind = kind;
        this.id = id;
        this.low = low;
        this.high = jre.lang.JavaMath.dmax(low, high);
        this.step = (step > 0.0 ? step : 1);
        this.initial = initial;
        this.choices = choices;
        this.suffix = suffix;
        this.assign(initial);
    }

    public function assign(requested : Float) : Void {
        final snapped : Float = this.low + jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.roundD((requested - this.low) / this.step))) *this.step;
        this.value = jre.lang.JavaMath.dmax(this.low, jre.lang.JavaMath.dmin(this.high, jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.roundD(snapped * 1000000.0))) /1000000.0));
    }

    public function label() : String {
        if (this.kind == GDSettingsDialog.TOGGLE) {
            return (this.value >= 0.5 ? "On" : "Off");
        }
        if (this.kind == GDSettingsDialog.CHOICE && this.choices.length > 0) {
            return StringTools.trim(this.choices[jre.lang.JavaMath.d2i(this.value)]);
        }
        return ((this.value == jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.d2l(this.value)) ? Std.string(jre.lang.JavaMath.d2l(this.value)) : Std.string(this.value))) + this.suffix;
    }

}

