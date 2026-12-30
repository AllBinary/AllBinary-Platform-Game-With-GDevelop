// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.HashMap;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDWorldImage;

@:allow(org.allbinary.game.canvas) class GDRecolorizer_Rule {
    private final from : GDRecolorizer_Hsl;
    private final to : GDRecolorizer_Hsl;
    private final hueScope : Float;
    private final saturationScope : Float;
    private final lightnessScope : Float;
    public function new(from : Int, to : Int, hue : Float, saturation : Float, lightness : Float) {
        this.from = new GDRecolorizer_Hsl(from);
        this.to = new GDRecolorizer_Hsl(to);
        this.hueScope = jre.lang.JavaMath.dmax(0, hue / 360.0);
        this.saturationScope = jre.lang.JavaMath.dmax(0, saturation / 100.0);
        this.lightnessScope = jre.lang.JavaMath.dmax(0, lightness / 100.0);
    }

    private static function clamp(value : Float) : Float {
        return jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, value));
    }

    private static function wrap(value : Float) : Float {
        return value - Math.ffloor(value);
    }

    public function matches(pixel : GDRecolorizer_Hsl) : Bool {
        final difference : Float = jre.lang.JavaNumber.toFloat(GDRecolorizer_Rule.wrap(pixel.hue - this.from.hue + 0.5)) -0.5;
        return (this.hueScope >= 0.5 || jre.lang.JavaMath.dabs(difference) <= this.hueScope) && jre.lang.JavaMath.abs(pixel.saturation - this.from.saturation) <= this.saturationScope && jre.lang.JavaMath.abs(pixel.lightness - this.from.lightness) <= this.lightnessScope;
    }

    public function rgb(pixel : GDRecolorizer_Hsl) : Int {
        final hue : Float = 360 * ((pixel.saturation == 0 ? this.to.hue : GDRecolorizer_Rule.wrap(pixel.hue - this.from.hue + this.to.hue)));
        final saturation : Float = (pixel.lightness > 0.999 ? this.to.saturation : GDRecolorizer_Rule.clamp(pixel.saturation + this.to.saturation - this.from.saturation));
        final lightness : Float = jre.lang.JavaNumber.toFloat(GDRecolorizer_Rule.clamp(pixel.lightness + this.to.lightness - this.from.lightness));
        return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4);
    }

}

