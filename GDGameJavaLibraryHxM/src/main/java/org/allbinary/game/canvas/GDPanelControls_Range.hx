// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDPanelControls_Range {
    public final min : Float;
    public final max : Float;
    public final step : Float;
    public var value : Float = 0.0;
    public var percent : Int = 0;
    public function new(min : Float, max : Float, step : Float) {
        this.min = min;
        this.max = max;
        this.step = step;
    }

    public function assign(layer : GDGameLayer, input : Float) : Void {
        final normalized : Float = (this.step > 0.0 ? this.min + jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.roundD((input - this.min) / this.step))) *this.step : input);
        this.value = jre.lang.JavaMath.dmax(this.min, jre.lang.JavaMath.dmin(this.max, normalized));
        this.percent = (this.max > this.min ? (jre.lang.JavaMath.roundD((this.value - this.min) * 100.0 / (this.max - this.min))).low : 0);
        layer.setValue(this.percent);
    }

}

