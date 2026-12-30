// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.HashMap;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDWorldImage;

@:allow(org.allbinary.game.canvas) class GDRecolorizer_Hsl {
    public var hue : Float = 0.0;
    public var saturation : Float = 0.0;
    public var lightness : Float = 0.0;
    public function new(color : Int) {
        this.set(color);
    }

    public function set(color : Int) : Void {
        final r : Float = (color >> 16 & 255) / 255.0;
        final g : Float = (color >> 8 & 255) / 255.0;
        final b : Float = (color & 255) / 255.0;
        final high : Float = jre.lang.JavaMath.dmax(r, jre.lang.JavaMath.dmax(g, b));
        final low : Float = jre.lang.JavaMath.dmin(r, jre.lang.JavaMath.dmin(g, b));
        final range : Float = high - low;
        this.lightness = (high + low) / 2.0;
        if (range == 0.0) {
            this.hue = 0.0;
            this.saturation = 0.0;
        } else {
            this.saturation = range / ((this.lightness > 0.5 ? 2.0 - high - low : high + low));
            if (high == r) {
                this.hue = (g - b) / range + ((g < b ? 6 : 0));
            } else if (high == g) {
                this.hue = (b - r) / range + 2.0;
            } else {
                this.hue = (r - g) / range + 4.0;
            }
            this.hue /= 6.0;
        }
    }

}

