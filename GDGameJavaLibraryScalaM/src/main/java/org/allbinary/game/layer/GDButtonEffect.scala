/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** State transitions for built-in sprite button effects with a single idle frame. */
final class GDButtonEffect private() {
    import _root_.org.allbinary.game.layer.GDButtonEffect.{EMPTY as _, *}
    def EMPTY : GDButtonEffect = _root_.org.allbinary.game.layer.GDButtonEffect.EMPTY

    private var mode : String = ""

    private var state : String = ""

    private var target_GDButtonEffect : String = ""

    private var easing : String = ""

    private var start : Long = scala.compiletime.uninitialized

    private var duration : Long = scala.compiletime.uninitialized

    private var from : Double = scala.compiletime.uninitialized

    private var to : Double = scala.compiletime.uninitialized

    private var value_GDButtonEffect : Double = scala.compiletime.uninitialized

    private var color_GDButtonEffect : Int = 0xffffff

    private var fromColor : Int = scala.compiletime.uninitialized

    private var toColor : Int = scala.compiletime.uninitialized

    private var source : Array[Int] = new Array[Int](0)

    private var output : Array[Int] = new Array[Int](0)

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var drawWidth : Int = scala.compiletime.uninitialized

    private var drawHeight : Int = scala.compiletime.uninitialized

    private var thickness : Int = scala.compiletime.uninitialized

    private var edge : Int = scala.compiletime.uninitialized

    private var outlined : Boolean = scala.compiletime.uninitialized

    private var outline : Array[Int] = new Array[Int](0)

    def this(mode : String, asset : String, thickness : Int, outline : String) = {
        this()
        this.mode = mode
        this.thickness = thickness
        if (!outline.isEmpty()) {
            this.edge = GDRichText.rgb(outline)
        }
        if (mode.endsWith("ButtonAnimationName") || mode.endsWith("ButtonAngleTween")) {
            return
        }
        val image : Image = GDWorldImage.load(asset)
        this.width = image.getWidth()
        this.height = image.getHeight()
        this.source = new Array[Int](this.width * this.height)
        image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height)
    }

    def target() : String = {
        return this.target_GDButtonEffect
    }

    def value() : Double = {
        return this.value_GDButtonEffect
    }

    def color() : Int = {
        return this.color_GDButtonEffect
    }

    private def ease(t : Double) : Double = {
        if ("easeOutQuad".equals(this.easing)) {
            return t * (2 - t)
        }
        if ("easeInOutQuad".equals(this.easing)) {
            return (if (t < 0.5) (2 * t) * t else 1 - ((2 * (1 - t)) * (1 - t)))
        }
        if ("easeOutBounce".equals(this.easing)) {
            if (t < (1 / 2.75)) {
                return (7.5625 * t) * t
            }
            val shift : Double = (if (t < (2 / 2.75)) 1.5 else (if (t < (2.5 / 2.75)) 2.25 else 2.625))
            val bump : Double = t - (shift / 2.75)
            return ((7.5625 * bump) * bump) + ((if (shift == 1.5) 0.75 else (if (shift == 2.25) 0.9375 else 0.984375)))
        }
        return t
    }

    def update(layer : GDGameLayer, next : String, requested : String, now : Long, easing : String, millis : Long) : Unit = {
        val changed : Boolean = !next.equals(this.state)
        if (changed) {
            this.duration = (if (this.state.isEmpty()) 0 else millis)
            this.state = next
            this.start = now
            this.easing = easing
            this.target_GDButtonEffect = requested
            if (this.mode.endsWith("ButtonAnimationName")) {
                if (!requested.isEmpty() && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation()
                }
                return
            }
            if (this.mode.endsWith("ButtonColorTintTween")) {
                this.fromColor = this.color_GDButtonEffect
                this.toColor = GDRichText.rgb(requested)
            } else if (!this.mode.endsWith("ButtonObjectEffects")) {
                this.from = this.value_GDButtonEffect
                this.to = _root_.java.lang.Double.parseDouble(requested)
            }
        } else if (this.duration == 0) {
            return
        }
        val elapsed : Long = Math.max(0, now - this.start)
        if (elapsed >= this.duration) {
            this.duration = 0
        }
        val progress : Double = (if (this.duration == 0) 1 else this.ease(elapsed.toDouble / this.duration))
        this.value_GDButtonEffect = this.from + ((this.to - this.from) * progress)
        if (this.mode.endsWith("ButtonAngleTween")) {
            layer.gdObject.setAngle(Math.round(this.value_GDButtonEffect).toShort, layer)
            return
        }
        if (this.mode.endsWith("ButtonScaleTween")) {
            layer.gdObject.scaleX = this.value_GDButtonEffect.toFloat
            layer.gdObject.scaleY = this.value_GDButtonEffect.toFloat
        }
        if (this.mode.endsWith("ButtonColorTintTween")) {
            this.color_GDButtonEffect = 0

            {
                var shift : Int = 0
                while (shift <= 16) {
                    val a : Int = (this.fromColor >>> shift) & 255
                    val b : Int = (this.toColor >>> shift) & 255
                    this.color_GDButtonEffect |= Math.round(a + ((b - a) * progress)).toInt << shift
                    shift += 8
                }
            }
        }
        this.rasterize(layer)
    }

    private def rasterize(layer : GDGameLayer) : Unit = {
        if (this.source.length == 0) {
            return
        }
        val scale : Boolean = this.mode.endsWith("ButtonScaleTween")
        this.drawWidth = Math.max(1, (if (scale) Math.round(this.width * this.value_GDButtonEffect).toInt else layer.gdObject.width))
        this.drawHeight = Math.max(1, (if (scale) Math.round(this.height * this.value_GDButtonEffect).toInt else layer.gdObject.height))
        val count : Int = this.drawWidth * this.drawHeight
        if (this.output.length < count) {
            this.output = new Array[Int](count)
        }
        val grey : Boolean = "BlackAndWhite".equals(this.target_GDButtonEffect)
        val brightness : Double = (if (this.mode.endsWith("ButtonObjectEffectTween")) this.value_GDButtonEffect else 1)
        val red : Double = (((this.color_GDButtonEffect >> 16) & 255) * brightness) / 255
        val green : Double = (((this.color_GDButtonEffect >> 8) & 255) * brightness) / 255
        val blue : Double = ((this.color_GDButtonEffect & 255) * brightness) / 255

        {
            var y : Int = 0
            while (y < this.drawHeight) {
                val row : Int = ((y * this.height) / this.drawHeight) * this.width

                {
                    var x : Int = 0
                    while (x < this.drawWidth) {
                        val px : Int = this.source(row + ((x * this.width) / this.drawWidth))
                        val r : Int = Math.min(255, (((px >> 16) & 255) * red).toInt)
                        val g : Int = Math.min(255, (((px >> 8) & 255) * green).toInt)
                        val b : Int = Math.min(255, ((px & 255) * blue).toInt)
                        val rgb : Int = (if (grey) ((((r * 299) + (g * 587)) + (b * 114)) / 1000) * 0x010101 else ((r << 16) | (g << 8)) | b)
                        this.output((y * this.drawWidth) + x) = (px & 0xff000000) | rgb
                        x += 1
                    }
                }
                y += 1
            }
        }
        this.outlined = "Outline".equals(this.target_GDButtonEffect)
        if (this.outlined) {
            if (this.outline.length != count) {
                this.outline = new Array[Int](count)
            }

            {
                var i : Int = 0
                while (i < count) {
                    this.outline(i) = (this.output(i) & 0xff000000) | this.edge
                    i += 1
                }
            }
        }
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Boolean = {
        if (this.output.length == 0) {
            return false
        }
        if (this.outlined) {

            {
                var step : Int = 0
                while (step < 16) {
                    val dx : Int = Math.round(this.thickness * Math.cos((step * Math.PI) / 8)).toInt
                    val dy : Int = Math.round(this.thickness * Math.sin((step * Math.PI) / 8)).toInt
                    graphics.drawRGB(this.outline, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true)
                    step += 1
                }
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true)
        return true
    }

}

object GDButtonEffect {
    val EMPTY : GDButtonEffect = new GDButtonEffect()

}


