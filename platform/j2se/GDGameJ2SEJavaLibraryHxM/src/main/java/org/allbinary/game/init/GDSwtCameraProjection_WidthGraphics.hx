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

@:allow(org.allbinary.game.init) class GDSwtCameraProjection_WidthGraphics extends SwtDisplayGraphics {
    private final scale : Float;
    private final origin : Int;
    public function new(graphics : SwtDisplayGraphics, scale : Float, origin : Int) {
        super(graphics.g, graphics.getImage());
        this.scale = scale;
        this.origin = origin;
    }

    public override function drawImage(image : Image, x : Int, y : Int, anchor : Int) : Void {
        final sourceWidth : Int = image.getWidth();
        final height : Int = image.getHeight();
        final width : Int = jre.lang.JavaMath.roundF(sourceWidth * this.scale);
        if (width <= 0) {
            return;
        }
        final left : Int = this.origin + jre.lang.JavaMath.roundF((x - this.origin) * this.scale);
        final dx : Int = ((anchor & Graphics.RIGHT) != 0 ? width : ((anchor & Graphics.HCENTER) != 0 ? Std.int(width / 2) : 0));
        final dy : Int = ((anchor & Graphics.BOTTOM) != 0 ? height : ((anchor & Graphics.VCENTER) != 0 ? Std.int(height / 2) : 0));
        this.g.drawImage((cast image.getImage() : org.eclipse.swt.graphics.Image), 0, 0, sourceWidth, height, left - dx, y - dy, width, height);
    }

}

