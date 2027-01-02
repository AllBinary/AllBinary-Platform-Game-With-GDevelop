
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import org.eclipse.swt.widgets.Display
import org.allbinary.game.layer.GDCameraProjection
import org.allbinary.game.layout.GDUtil
import javax.microedition.lcdui.Graphics
import org.eclipse.swt.graphics.Image
import org.eclipse.swt.graphics.ImageData
import org.microemu.device.MutableImage
import org.microemu.device.swt.SwtDisplayGraphics
import org.microemu.app.ui.swt.SwtGraphics
import org.microemu.device.swt.SwtMutableImage
import org.eclipse.swt.graphics.Transform

open class GDSwtCameraProjection : GDCameraProjection {
    constructor() : super()

    public override fun readFrame(graphics: Graphics?, pixels: IntArray?, width: Int, height: Int): Boolean {
        if (!(graphics is SwtDisplayGraphics)) {
            return false
        }
        val display: SwtDisplayGraphics? = graphics as SwtDisplayGraphics?
        if (!(display!!.getImage() is SwtMutableImage)) {
            return false
        }
        val image: SwtMutableImage? = display!!.getImage() as SwtMutableImage?
        if (image!!.getWidth() < width || image!!.getHeight() < height) {
            return false
        }
        val data: ImageData? = (image!!.getImage() as Image?)!!.getImageData()
        if (!data!!.palette!!.isDirect) {
            return false
        }
        var y: Int = 0
        while (y < height) {
            data!!.getPixels(0, y, width, pixels, y * width)
            y++
        }
        val red: Int = data!!.palette!!.redMask
        val green: Int = data!!.palette!!.greenMask
        val blue: Int = data!!.palette!!.blueMask
        if (red != 16711680 || green != 65280 || blue != 255) {
            val r: Int = java.lang.Integer.numberOfTrailingZeros(red)
            val g: Int = java.lang.Integer.numberOfTrailingZeros(green)
            val b: Int = java.lang.Integer.numberOfTrailingZeros(blue)
            var i: Int = 0
            while (i < width * height) {
                val pixel: Int = pixels!![i]
                pixels!![i] = ((((pixel and red) ushr r) shl 16) or (((pixel and green) ushr g) shl 8)) or ((pixel and blue) ushr b)
                i++
            }
        }
        return true
    }

    public override fun viewport(graphics: Graphics?, x: Int, y: Int, scaleX: Float, scaleY: Float): Boolean {
        if (!(graphics is SwtDisplayGraphics)) {
            return false
        }
        val transform: Transform = Transform(Display.getDefault())
        try {
            transform.setElements(scaleX, 0.0f, 0.0f, scaleY, x.toFloat(), y.toFloat())
            (graphics as SwtDisplayGraphics?)!!.g!!.setTransform(transform)
        } finally {
            transform.dispose()
        }
        return true
    }

    public override fun supportsSliderRotation(): Boolean {
        return true
    }

    public override fun rotateSlider(graphics: Graphics?, zoom: Double, angle: Int, centerX: Int, centerY: Int) {
        if (!(graphics is SwtDisplayGraphics)) {
            return
        }
        val matrix: Transform = Transform(Display.getDefault())
        try {
            val swt: SwtDisplayGraphics? = graphics as SwtDisplayGraphics?
            val util: GDUtil? = GDUtil.getInstance()
            val scale: Float = zoom.toFloat()
            matrix.setElements(scale, 0.0f, 0.0f, scale, util!!.SceneWindowWidth().toFloat() * (1.0f - scale) / 2.0f, util!!.SceneWindowHeight().toFloat() * (1.0f - scale) / 2.0f)
            matrix.translate(centerX.toFloat(), centerY.toFloat())
            matrix.rotate(angle.toFloat())
            matrix.translate((-centerX).toFloat(), (-centerY).toFloat())
            swt!!.g!!.setTransform(matrix)
        } finally {
            matrix.dispose()
        }
    }

    public override fun supportsWidthScale(): Boolean {
        return true
    }

    open class WidthGraphics : SwtDisplayGraphics {
        private var scale: Float = 0.0f

        private var origin: Int = 0

        constructor(graphics: SwtDisplayGraphics?, scale: Float, origin: Int) : super(graphics!!.g, graphics!!.getImage()) {
            this.scale = scale
            this.origin = origin
        }

        public override fun drawImage(image: javax.microedition.lcdui.Image, x: Int, y: Int, anchor: Int) {
            val sourceWidth: Int = image.getWidth()
            val height: Int = image.getHeight()
            val width: Int = Math.round(sourceWidth.toFloat() * this.scale)
            if (width <= 0) {
                return
            }
            val left: Int = this.origin + Math.round((x - this.origin).toFloat() * this.scale)
            val dx: Int = if (anchor and Graphics.RIGHT != 0) width else if (anchor and Graphics.HCENTER != 0) width / 2 else 0
            val dy: Int = if (anchor and Graphics.BOTTOM != 0) height else if (anchor and Graphics.VCENTER != 0) height / 2 else 0
            this.g!!.drawImage(image.getImage() as Image?, 0, 0, sourceWidth, height, left - dx, y - dy, width, height)
        }

    }

    public override fun scaleWidth(graphics: Graphics?, widthScale: Float, originX: Int): Graphics? {
        if (!(graphics is SwtDisplayGraphics)) {
            return graphics
        }
        return GDSwtCameraProjection.WidthGraphics(graphics as SwtDisplayGraphics?, widthScale, originX)
    }

    public override fun reflect(graphics: Graphics?, zoom: Double, y: Int, height: Int) {
        if (!(graphics is SwtDisplayGraphics)) {
            return
        }
        val matrix: Transform = Transform(Display.getDefault())
        try {
            val util: GDUtil? = GDUtil.getInstance()
            val scale: Float = zoom.toFloat()
            matrix.setElements(scale, 0.0f, 0.0f, -scale, util!!.SceneWindowWidth().toFloat() * (1.0f - scale) / 2.0f, util!!.SceneWindowHeight().toFloat() * (1.0f - scale) / 2.0f + (2 * y + height).toFloat() * scale)
            (graphics as SwtDisplayGraphics?)!!.g!!.setTransform(matrix)
        } finally {
            matrix.dispose()
        }
    }

    public override fun transform(graphics: Graphics?, zoom: Double) {
        if (!(graphics is SwtDisplayGraphics)) {
            return
        }
        val matrix: Transform = Transform(Display.getDefault())
        try {
            val util: GDUtil? = GDUtil.getInstance()
            val scale: Float = zoom.toFloat()
            matrix.setElements(scale, 0.0f, 0.0f, scale, util!!.SceneWindowWidth().toFloat() * (1.0f - scale) / 2.0f, util!!.SceneWindowHeight().toFloat() * (1.0f - scale) / 2.0f)
            (graphics as SwtDisplayGraphics?)!!.g!!.setTransform(matrix)
        } finally {
            matrix.dispose()
        }
    }

}


