// Generated Code Do Not Modify
package org.allbinary.game.init;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layout.GDUtil;
import org.eclipse.swt.graphics.Transform;
import org.eclipse.swt.graphics.ImageData;
import org.microemu.device.swt.SwtMutableImage;
import org.eclipse.swt.widgets.Display;
import org.microemu.device.swt.SwtDisplayGraphics;

@:allow(org.allbinary.game.init) class GDSwtCameraProjection extends GDCameraProjection {
    public override function readFrame(graphics : Graphics, pixels : haxe.ds.Vector<Int>, width : Int, height : Int) : Bool {
        if (!(Std.isOfType(graphics, SwtDisplayGraphics))) {
            return false;
        }
        final display : SwtDisplayGraphics = (cast graphics : SwtDisplayGraphics);
        if (!(Std.isOfType(display.getImage(), SwtMutableImage))) {
            return false;
        }
        final image : SwtMutableImage = (cast display.getImage() : SwtMutableImage);
        if (image.getWidth() < width || image.getHeight() < height) {
            return false;
        }
        final data : ImageData = ((cast image.getImage() : org.eclipse.swt.graphics.Image)).getImageData();
        if (!data.palette.isDirect) {
            return false;
        }
        for (y in 0...height) {
            data.getPixels(0, y, width, pixels, y * width);
        }
        final red : Int = data.palette.redMask;
        final green : Int = data.palette.greenMask;
        final blue : Int = data.palette.blueMask;
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            final r : Int = Integer.numberOfTrailingZeros(red);
            final g : Int = Integer.numberOfTrailingZeros(green);
            final b : Int = Integer.numberOfTrailingZeros(blue);
            for (i in 0...Std.int(width * height)) {
                final pixel : Int = pixels[i];
                pixels[i] = (((pixel & red) >>> r) << 16) | (((pixel & green) >>> g) << 8) | ((pixel & blue) >>> b);
            }
        }
        return true;
    }

    public override function viewport(graphics : Graphics, x : Int, y : Int, scaleX : Float, scaleY : Float) : Bool {
        if (!(Std.isOfType(graphics, SwtDisplayGraphics))) {
            return false;
        }
        final transform : Transform = new Transform(Display.getDefault());
        var jfin_N67447 : Int = 0; var jfinExc_N67447 : Dynamic = null;
        do {
            try {
            {
            transform.setElements(scaleX, 0, 0, scaleY, x, y);
            ((cast graphics : SwtDisplayGraphics)).g.setTransform(transform);
        }
            } catch (jfinx_N67447 : Dynamic) { jfin_N67447 = 1; jfinExc_N67447 = jfinx_N67447; }
        } while (false);
        {
            transform.dispose();
        }
        if (jfin_N67447 == 1) throw jfinExc_N67447;
        return true;
    }

    public override function supportsSliderRotation() : Bool {
        return true;
    }

    public override function rotateSlider(graphics : Graphics, zoom : Float, angle : Int, centerX : Int, centerY : Int) : Void {
        if (!(Std.isOfType(graphics, SwtDisplayGraphics))) {
            return;
        }
        final matrix : Transform = new Transform(Display.getDefault());
        var jfin_N67908 : Int = 0; var jfinExc_N67908 : Dynamic = null;
        do {
            try {
            {
            final swt : SwtDisplayGraphics = (cast graphics : SwtDisplayGraphics);
            final util : GDUtil = GDUtil.getInstance();
            final scale : Float = zoom;
            matrix.setElements(scale, 0, 0, scale, jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(util.SceneWindowWidth()) *(1.0 - scale), 2), jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(util.SceneWindowHeight()) *(1.0 - scale), 2));
            matrix.translate(centerX, centerY);
            matrix.rotate(angle);
            matrix.translate(-centerX, -centerY);
            swt.g.setTransform(matrix);
        }
            } catch (jfinx_N67908 : Dynamic) { jfin_N67908 = 1; jfinExc_N67908 = jfinx_N67908; }
        } while (false);
        {
            matrix.dispose();
        }
        if (jfin_N67908 == 1) throw jfinExc_N67908;
    }

    public override function supportsWidthScale() : Bool {
        return true;
    }

    public override function scaleWidth(graphics : Graphics, widthScale : Float, originX : Int) : Graphics {
        if (!(Std.isOfType(graphics, SwtDisplayGraphics))) {
            return graphics;
        }
        return new GDSwtCameraProjection_WidthGraphics((cast graphics : SwtDisplayGraphics), widthScale, originX);
    }

    public override function reflect(graphics : Graphics, zoom : Float, y : Int, height : Int) : Void {
        if (!(Std.isOfType(graphics, SwtDisplayGraphics))) {
            return;
        }
        final matrix : Transform = new Transform(Display.getDefault());
        var jfin_N70092 : Int = 0; var jfinExc_N70092 : Dynamic = null;
        do {
            try {
            {
            final util : GDUtil = GDUtil.getInstance();
            final scale : Float = zoom;
            matrix.setElements(scale, 0, 0, -scale, jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(util.SceneWindowWidth()) *(1.0 - scale), 2), jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(util.SceneWindowHeight()) *(1.0 - scale), 2) + (2 * y + height) * scale);
            ((cast graphics : SwtDisplayGraphics)).g.setTransform(matrix);
        }
            } catch (jfinx_N70092 : Dynamic) { jfin_N70092 = 1; jfinExc_N70092 = jfinx_N70092; }
        } while (false);
        {
            matrix.dispose();
        }
        if (jfin_N70092 == 1) throw jfinExc_N70092;
    }

    public override function transform(graphics : Graphics, zoom : Float) : Void {
        if (!(Std.isOfType(graphics, SwtDisplayGraphics))) {
            return;
        }
        final matrix : Transform = new Transform(Display.getDefault());
        var jfin_N70718 : Int = 0; var jfinExc_N70718 : Dynamic = null;
        do {
            try {
            {
            final util : GDUtil = GDUtil.getInstance();
            final scale : Float = zoom;
            matrix.setElements(scale, 0, 0, scale, jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(util.SceneWindowWidth()) *(1.0 - scale), 2), jre.lang.JavaNumber.divide(jre.lang.JavaNumber.toFloat(util.SceneWindowHeight()) *(1.0 - scale), 2));
            ((cast graphics : SwtDisplayGraphics)).g.setTransform(matrix);
        }
            } catch (jfinx_N70718 : Dynamic) { jfin_N70718 = 1; jfinExc_N70718 = jfinx_N70718; }
        } while (false);
        {
            matrix.dispose();
        }
        if (jfin_N70718 == 1) throw jfinExc_N70718;
    }

    public function new() {
        super();
    }
}

