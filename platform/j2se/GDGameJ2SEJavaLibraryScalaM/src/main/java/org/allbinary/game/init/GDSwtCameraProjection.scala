/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image
import _root_.org.allbinary.game.layer.GDCameraProjection
import _root_.org.allbinary.game.layout.GDUtil
import _root_.org.eclipse.swt.graphics.Transform
import _root_.org.eclipse.swt.graphics.ImageData
import _root_.org.microemu.device.swt.SwtMutableImage
import _root_.org.eclipse.swt.widgets.Display
import _root_.org.microemu.device.swt.SwtDisplayGraphics

final class GDSwtCameraProjection extends GDCameraProjection {
    import _root_.org.allbinary.game.init.GDSwtCameraProjection.{*}

    override def readFrame(graphics : Graphics, pixels : Array[Int], width : Int, height : Int) : Boolean = {
        if (!(graphics.isInstanceOf[SwtDisplayGraphics])) {
            return false
        }
        val display : SwtDisplayGraphics = graphics.asInstanceOf[SwtDisplayGraphics]
        if (!(display.getImage().isInstanceOf[SwtMutableImage])) {
            return false
        }
        val image : SwtMutableImage = display.getImage().asInstanceOf[SwtMutableImage]
        if ((image.getWidth() < width) || (image.getHeight() < height)) {
            return false
        }
        // javax.microedition.lcdui.Image and org.eclipse.swt.graphics.Image share the simple name Image.
        val data : ImageData = (image.getImage().asInstanceOf[_root_.org.eclipse.swt.graphics.Image]).getImageData()
        if (!data.palette.isDirect) {
            return false
        }

        {
            var y : Int = 0
            while (y < height) {
                data.getPixels(0, y, width, pixels, y * width)
                y += 1
            }
        }
        val red : Int = data.palette.redMask
        val green : Int = data.palette.greenMask
        val blue : Int = data.palette.blueMask
        if (((red != 0xff0000) || (green != 0xff00)) || (blue != 0xff)) {
            val r : Int = Integer.numberOfTrailingZeros(red)
            val g : Int = Integer.numberOfTrailingZeros(green)
            val b : Int = Integer.numberOfTrailingZeros(blue)

            {
                var i : Int = 0
                while (i < (width * height)) {
                    val pixel : Int = pixels(i)
                    pixels(i) = ((((pixel & red) >>> r) << 16) | (((pixel & green) >>> g) << 8)) | ((pixel & blue) >>> b)
                    i += 1
                }
            }
        }
        return true
    }

    override def viewport(graphics : Graphics, x : Int, y : Int, scaleX : Float, scaleY : Float) : Boolean = {
        if (!(graphics.isInstanceOf[SwtDisplayGraphics])) {
            return false
        }
        val transform : Transform = new Transform(Display.getDefault())
        try {
            transform.setElements(scaleX, 0, 0, scaleY, x, y)
            (graphics.asInstanceOf[SwtDisplayGraphics]).g.setTransform(transform)
        } finally {
            transform.dispose()
        }
        return true
    }

    override def supportsSliderRotation() : Boolean = {
        return true
    }

    override def rotateSlider(graphics : Graphics, zoom : Double, angle : Int, centerX : Int, centerY : Int) : Unit = {
        if (!(graphics.isInstanceOf[SwtDisplayGraphics])) {
            return
        }
        val matrix : Transform = new Transform(Display.getDefault())
        try {
            val swt : SwtDisplayGraphics = graphics.asInstanceOf[SwtDisplayGraphics]
            val util : GDUtil = GDUtil.getInstance()
            val scale : Float = zoom.toFloat
            matrix.setElements(scale, 0, 0, scale, (util.SceneWindowWidth() * (1 - scale)) / 2, (util.SceneWindowHeight() * (1 - scale)) / 2)
            matrix.translate(centerX, centerY)
            matrix.rotate(angle)
            matrix.translate(-centerX, -centerY)
            swt.g.setTransform(matrix)
        } finally {
            matrix.dispose()
        }
    }

    override def supportsWidthScale() : Boolean = {
        return true
    }

    override def scaleWidth(graphics : Graphics, widthScale : Float, originX : Int) : Graphics = {
        if (!(graphics.isInstanceOf[SwtDisplayGraphics])) {
            return graphics
        }
        return new WidthGraphics(graphics.asInstanceOf[SwtDisplayGraphics], widthScale, originX)
    }

    override def reflect(graphics : Graphics, zoom : Double, y : Int, height : Int) : Unit = {
        if (!(graphics.isInstanceOf[SwtDisplayGraphics])) {
            return
        }
        val matrix : Transform = new Transform(Display.getDefault())
        try {
            val util : GDUtil = GDUtil.getInstance()
            val scale : Float = zoom.toFloat
            matrix.setElements(scale, 0, 0, -scale, (util.SceneWindowWidth() * (1 - scale)) / 2, ((util.SceneWindowHeight() * (1 - scale)) / 2) + (((2 * y) + height) * scale))
            (graphics.asInstanceOf[SwtDisplayGraphics]).g.setTransform(matrix)
        } finally {
            matrix.dispose()
        }
    }

    override def transform(graphics : Graphics, zoom : Double) : Unit = {
        if (!(graphics.isInstanceOf[SwtDisplayGraphics])) {
            return
        }
        val matrix : Transform = new Transform(Display.getDefault())
        try {
            val util : GDUtil = GDUtil.getInstance()
            val scale : Float = zoom.toFloat
            matrix.setElements(scale, 0, 0, scale, (util.SceneWindowWidth() * (1 - scale)) / 2, (util.SceneWindowHeight() * (1 - scale)) / 2)
            (graphics.asInstanceOf[SwtDisplayGraphics]).g.setTransform(matrix)
        } finally {
            matrix.dispose()
        }
    }

}

object GDSwtCameraProjection {
    export GDCameraProjection.{*}
    final class WidthGraphics(param_graphics : SwtDisplayGraphics, param_scale : Float, param_origin : Int) extends SwtDisplayGraphics(param_graphics.g, param_graphics.getImage()) {

        private[GDSwtCameraProjection] var scale : Float = scala.compiletime.uninitialized

        private[GDSwtCameraProjection] var origin : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val graphics : SwtDisplayGraphics = param_graphics
            val scale : Float = param_scale
            val origin : Int = param_origin
            this.scale = scale
            this.origin = origin
        }

        override def drawImage(image : Image, x : Int, y : Int, anchor : Int) : Unit = {
            val sourceWidth : Int = image.getWidth()
            val height : Int = image.getHeight()
            val width : Int = Math.round(sourceWidth * this.scale)
            if (width <= 0) {
                return
            }
            val left : Int = this.origin + Math.round((x - this.origin) * this.scale)
            val dx : Int = (if ((anchor & Graphics.RIGHT) != 0) width else (if ((anchor & Graphics.HCENTER) != 0) width / 2 else 0))
            val dy : Int = (if ((anchor & Graphics.BOTTOM) != 0) height else (if ((anchor & Graphics.VCENTER) != 0) height / 2 else 0))
            // javax.microedition.lcdui.Image wraps an org.eclipse.swt.graphics.Image.
            this.g.drawImage(image.getImage().asInstanceOf[_root_.org.eclipse.swt.graphics.Image], 0, 0, sourceWidth, height, left - dx, y - dy, width, height)
        }

    }

}


