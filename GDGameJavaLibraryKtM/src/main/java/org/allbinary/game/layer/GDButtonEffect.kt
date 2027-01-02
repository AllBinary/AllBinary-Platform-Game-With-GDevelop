
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDButtonEffect : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDButtonEffect = GDButtonEffect()

    }

    private var mode: String? = ""

    private var state: String? = ""

    private var target: String? = ""

    private var easing: String? = ""

    private var start: Long = 0L

    private var duration: Long = 0L

    private var from: Double = 0.0

    private var to: Double = 0.0

    private var value: Double = 0.0

    private var color: Int = 16777215

    private var fromColor: Int = 0

    private var toColor: Int = 0

    private var source: IntArray? = IntArray(0)

    private var output: IntArray? = IntArray(0)

    private var width: Int = 0

    private var height: Int = 0

    private var drawWidth: Int = 0

    private var drawHeight: Int = 0

    private var thickness: Int = 0

    private var edge: Int = 0

    private var outlined: Boolean = false

    private var outline: IntArray? = IntArray(0)

    private constructor() : super() {
    }

    constructor(mode: String?, asset: String?, thickness: Int, outline: String?) : super() {
        this.mode = mode
        this.thickness = thickness
        if (!outline!!.isEmpty()) {
            this.edge = GDRichText.rgb(outline)
        }
        if (mode!!.endsWith("ButtonAnimationName") || mode!!.endsWith("ButtonAngleTween")) {
            return
        }
        val image: Image? = GDWorldImage.load(asset)
        this.width = image!!.getWidth()
        this.height = image!!.getHeight()
        this.source = IntArray(this.width * this.height)
        image!!.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height)
    }

    open fun target(): String? {
        return this.target
    }

    open fun value(): Double {
        return this.value
    }

    open fun color(): Int {
        return this.color
    }

    private fun ease(t: Double): Double {
        if ("easeOutQuad".equals(this.easing)) {
            return t * (2.0 - t)
        }
        if ("easeInOutQuad".equals(this.easing)) {
            return if (t < 0.5) 2.0 * t * t else 1.0 - 2.0 * (1.0 - t) * (1.0 - t)
        }
        if ("easeOutBounce".equals(this.easing)) {
            if (t < 1.0 / 2.75) {
                return 7.5625 * t * t
            }
            val shift: Double = if (t < 2.0 / 2.75) 1.5 else if (t < 2.5 / 2.75) 2.25 else 2.625
            val bump: Double = t - shift / 2.75
            return 7.5625 * bump * bump + (if (shift == 1.5) 0.75 else if (shift == 2.25) 0.9375 else 0.984375)
        }
        return t
    }

    open fun update(layer: GDGameLayer?, next: String?, requested: String?, now: Long, easing: String?, millis: Long) {
        val changed: Boolean = !next!!.equals(this.state)
        if (changed) {
            this.duration = if (this.state!!.isEmpty()) 0L else millis
            this.state = next
            this.start = now
            this.easing = easing
            this.target = requested
            if (this.mode!!.endsWith("ButtonAnimationName")) {
                if (!requested!!.isEmpty() && layer!!.gdObject.setAnimation(layer!!.gdObject.getAnimation(requested!!))) {
                    layer!!.resetAnimation()
                }
                return
            }
            if (this.mode!!.endsWith("ButtonColorTintTween")) {
                this.fromColor = this.color
                this.toColor = GDRichText.rgb(requested)
            } else if (!this.mode!!.endsWith("ButtonObjectEffects")) {
                this.from = this.value
                this.to = java.lang.Double.parseDouble(requested)
            }
        } else if (this.duration == 0L) {
            return
        }
        val elapsed: Long = Math.max(0L, now - this.start)
        if (elapsed >= this.duration) {
            this.duration = 0L
        }
        val progress: Double = if (this.duration == 0L) 1.0 else this.ease(elapsed.toDouble() / this.duration.toDouble())
        this.value = this.from + (this.to - this.from) * progress
        if (this.mode!!.endsWith("ButtonAngleTween")) {
            layer!!.gdObject.setAngle(Math.round(this.value).toShort(), layer)
            return
        }
        if (this.mode!!.endsWith("ButtonScaleTween")) {
            layer!!.gdObject.scaleX = this.value.toFloat()
            layer!!.gdObject.scaleY = this.value.toFloat()
        }
        if (this.mode!!.endsWith("ButtonColorTintTween")) {
            this.color = 0
            var shift: Int = 0
            while (shift <= 16) {
                val a: Int = (this.fromColor ushr shift) and 255
                val b: Int = (this.toColor ushr shift) and 255
                this.color = this.color or (Math.round(a.toDouble() + (b - a).toDouble() * progress).toInt() shl shift)
                shift += 8
            }
        }
        this.rasterize(layer)
    }

    private fun rasterize(layer: GDGameLayer?) {
        if (this.source!!.size == 0) {
            return
        }
        val scale: Boolean = this.mode!!.endsWith("ButtonScaleTween")
        this.drawWidth = Math.max(1, if (scale) Math.round(this.width.toDouble() * this.value).toInt() else layer!!.gdObject.width)
        this.drawHeight = Math.max(1, if (scale) Math.round(this.height.toDouble() * this.value).toInt() else layer!!.gdObject.height)
        val count: Int = this.drawWidth * this.drawHeight
        if (this.output!!.size < count) {
            this.output = IntArray(count)
        }
        val grey: Boolean = "BlackAndWhite".equals(this.target)
        val brightness: Double = if (this.mode!!.endsWith("ButtonObjectEffectTween")) this.value else 1.0
        val red: Double = ((this.color shr 16) and 255).toDouble() * brightness / 255.0
        val green: Double = ((this.color shr 8) and 255).toDouble() * brightness / 255.0
        val blue: Double = (this.color and 255).toDouble() * brightness / 255.0
        var y: Int = 0
        while (y < this.drawHeight) {
            val row: Int = y * this.height / this.drawHeight * this.width
            var x: Int = 0
            while (x < this.drawWidth) {
                val px: Int = this.source!![row + x * this.width / this.drawWidth]
                val r: Int = Math.min(255, (((px shr 16) and 255).toDouble() * red).toInt())
                val g: Int = Math.min(255, (((px shr 8) and 255).toDouble() * green).toInt())
                val b: Int = Math.min(255, ((px and 255).toDouble() * blue).toInt())
                val rgb: Int = if (grey) (r * 299 + g * 587 + b * 114) / 1000 * 65793 else ((r shl 16) or (g shl 8)) or b
                this.output!![y * this.drawWidth + x] = (px and -16777216) or rgb
                x++
            }
            y++
        }
        this.outlined = "Outline".equals(this.target)
        if (this.outlined) {
            if (this.outline!!.size != count) {
                this.outline = IntArray(count)
            }
            var i: Int = 0
            while (i < count) {
                this.outline!![i] = (this.output!![i] and -16777216) or this.edge
                i++
            }
        }
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int): Boolean {
        if (this.output!!.size == 0) {
            return false
        }
        if (this.outlined) {
            var step: Int = 0
            while (step < 16) {
                val dx: Int = Math.round(this.thickness.toDouble() * Math.cos(step.toDouble() * Math.PI / 8.0)).toInt()
                val dy: Int = Math.round(this.thickness.toDouble() * Math.sin(step.toDouble() * Math.PI / 8.0)).toInt()
                graphics!!.drawRGB(this.outline!!, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true)
                step++
            }
        }
        graphics!!.drawRGB(this.output!!, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true)
        return true
    }

}


