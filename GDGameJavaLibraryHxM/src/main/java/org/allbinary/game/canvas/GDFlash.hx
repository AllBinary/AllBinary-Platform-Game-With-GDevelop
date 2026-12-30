// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.color.BasicColor;

// One running flash per behavior and object, advanced in layer time. 
class GDFlash {
    private final kind : String;
    private var halfPeriod : Float;
    private var elapsed : haxe.Int64 = haxe.Int64.ofInt(0);
    private var duration : haxe.Int64 = haxe.Int64.ofInt(0);
    private var runningField : Bool = false;
    private var original : Bool = false;
    private var opacity : Float = 0.0;
    private var target : Float = 0.0;
    private var color : BasicColor = null;
    private var tint : BasicColor = null;
    private var effect : String = "";
    public function new(kind : String, period : Float) {
        this.kind = kind;
        this.halfPeriod = period;
    }

    public function running() : Bool {
        return this.runningField;
    }

    public function period(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.period_();
        }
        if (args.length == 1) {
            this.period_double(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: period");
    }

    public function period_() : Float {
        return this.halfPeriod;
    }

    public function period_double(seconds : Float) : Void {
        this.halfPeriod = jre.lang.JavaMath.dmax(0.001, seconds);
    }

    // throws Exception
    public function start(layer : GDGameLayer, state : GDInstructionState, seconds : Float, tint : BasicColor, target : Float, effect : String) : Void {
        if (this.runningField && !(this.effect == effect)) {
            this.stop(layer, state);
        }
        if (!this.runningField) {
            this.color = layer.gdObject.basicColor;
            this.opacity = jre.lang.JavaNumber.toFloat(layer.gdObject.opacity);
            this.original = ((this.kind == "FlashEffect") ? (state.effects(layer).getOrDefault(effect, "false").toLowerCase() == "true") : layer.isVisible());
            this.runningField = true;
            this.elapsed = 0;
        }
        this.tint = tint;
        this.effect = effect;
        this.target = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(255, target));
        this.duration = (seconds > 0.0 ? this.elapsed + jre.lang.JavaMath.max(haxe.Int64.ofInt(1), jre.lang.JavaMath.roundD(seconds * 1000.0)) : 0);
        this.step(layer, state, 0);
    }

    // throws Exception
    public function stop(layer : GDGameLayer, state : GDInstructionState) : Void {
        if (this.runningField) {
            this.runningField = false;
            this.apply(layer, state, false, 0);
        }
    }

    // throws Exception
    public function step(layer : GDGameLayer, state : GDInstructionState, delta : haxe.Int64) : Void {
        if (!this.runningField) {
            return;
        }
        this.elapsed += delta;
        if (this.duration > 0 && this.elapsed >= this.duration) {
            this.stop(layer, state);
            return;
        }
        final phase : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(this.elapsed)) /jre.lang.JavaMath.dmax(1.0, 1000.0 * this.halfPeriod) % 2.0;
        final t : Float = (phase <= 1.0 ? phase : 2.0 - phase);
        final ease : Float = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        this.apply(layer, state, phase < 1.0, ease);
    }

    // throws Exception
    private function apply(layer : GDGameLayer, state : GDInstructionState, on : Bool, ease : Float) : Void {
        switch (this.kind) {
            case switchValue if (switchValue == "Flash"):
                layer.setVisible(on != this.original);
                
            case switchValue if (switchValue == "FlashColor"):
                layer.gdObject.basicColor = (on ? this.tint : this.color);
                layer.setBasicColor(layer.gdObject.basicColor);
                
            case switchValue if (switchValue == "FlashOpacity"):
                layer.gdObject.opacity = (this.opacity + (this.target - this.opacity) * ease);
                layer.updateGDObject(0);
                
            case switchValue if (switchValue == "FlashEffect"):
                state.effects(layer).put(this.effect, Std.string(on != this.original));
                
        }
    }

}

