
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.game.layer.GDWorldImage
import java.util.HashMap
import javax.microedition.lcdui.Image

open class GDRecolorizer : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDRecolorizer = GDRecolorizer()

        fun apply(pixels: IntArray?, rules: Array<GDRecolorizer.Rule?>?) {
            val pixel: GDRecolorizer.Hsl = GDRecolorizer.Hsl(0)
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < pixels!!.size)) {
                    break
                }
                val color: Int = pixels!![i]
                if (color ushr 24 == 0) {
                    continue
                }
                pixel.set(color)
                var j: Int = rules!!.size - 1
                while (j >= 0) {
                    if (rules!![j]!!.matches(pixel)) {
                        pixels!![i] = (color and -16777216) or rules!![j]!!.rgb(pixel)
                        break
                    }
                    j--
                }
            }
        }

    }

    private var rules: Array<GDRecolorizer.Rule?>? = null

    private var sources: Array<Array<GDWorldImage?>?>? = null

    private val rendered: HashMap<GDWorldImage?, GDWorldImage?> = HashMap<GDWorldImage?, GDWorldImage?>()

    private constructor() : super() {
        this.rules = arrayOfNulls<GDRecolorizer.Rule>(0)
        this.sources = Array<Array<GDWorldImage?>?>(0) { arrayOfNulls<GDWorldImage>(0) }
    }

    constructor(previous: GDRecolorizer?, sources: Array<Array<GDWorldImage?>?>?, rule: GDRecolorizer.Rule?) : super() {
        this.sources = sources
        this.rules = arrayOfNulls<GDRecolorizer.Rule>(previous!!.rules!!.size + 1)
        System.arraycopy(previous!!.rules, 0, this.rules, 0, previous!!.rules!!.size)
        this.rules!![previous!!.rules!!.size] = rule
    }

    open class Hsl : java.lang.Object {
        @JvmField var hue: Double = 0.0

        @JvmField var saturation: Double = 0.0

        @JvmField var lightness: Double = 0.0

        constructor(color: Int) : super() {
            this.set(color)
        }

        open fun set(color: Int) {
            val r: Double = ((color shr 16) and 255).toDouble() / 255.0
            val g: Double = ((color shr 8) and 255).toDouble() / 255.0
            val b: Double = (color and 255).toDouble() / 255.0
            val high: Double = Math.max(r, Math.max(g, b))
            val low: Double = Math.min(r, Math.min(g, b))
            val range: Double = high - low
            this.lightness = (high + low) / 2.0
            if (range == 0.0) {
                this.hue = 0.0
                this.saturation = 0.0
            } else {
                this.saturation = range / (if (this.lightness > 0.5) 2.0 - high - low else high + low)
                if (high == r) {
                    this.hue = (g - b) / range + (if (g < b) 6 else 0).toDouble()
                } else if (high == g) {
                    this.hue = (b - r) / range + 2.0
                } else {
                    this.hue = (r - g) / range + 4.0
                }
                this.hue /= 6.toDouble()
            }
        }

    }

    open class Rule : java.lang.Object {
        companion object {
            private fun clamp(value: Double): Double {
                return Math.max(0.0, Math.min(1.0, value))
            }

            private fun wrap(value: Double): Double {
                return value - Math.floor(value)
            }

        }

        private var from: GDRecolorizer.Hsl? = null

        private var to: GDRecolorizer.Hsl? = null

        private var hueScope: Double = 0.0

        private var saturationScope: Double = 0.0

        private var lightnessScope: Double = 0.0

        constructor(from: Int, to: Int, hue: Double, saturation: Double, lightness: Double) : super() {
            this.from = GDRecolorizer.Hsl(from)
            this.to = GDRecolorizer.Hsl(to)
            this.hueScope = Math.max(0.0, hue / 360.0)
            this.saturationScope = Math.max(0.0, saturation / 100.0)
            this.lightnessScope = Math.max(0.0, lightness / 100.0)
        }

        open fun matches(pixel: GDRecolorizer.Hsl?): Boolean {
            val difference: Double = GDRecolorizer.Rule.wrap(pixel!!.hue - this.from!!.hue + 0.5) - 0.5
            return (this.hueScope >= 0.5 || Math.abs(difference) <= this.hueScope) && Math.abs(pixel!!.saturation - this.from!!.saturation) <= this.saturationScope && Math.abs(pixel!!.lightness - this.from!!.lightness) <= this.lightnessScope
        }

        open fun rgb(pixel: GDRecolorizer.Hsl?): Int {
            val hue: Double = 360.0 * (if (pixel!!.saturation == 0.0) this.to!!.hue else GDRecolorizer.Rule.wrap(pixel!!.hue - this.from!!.hue + this.to!!.hue))
            val saturation: Double = if (pixel!!.lightness > 0.999) this.to!!.saturation else GDRecolorizer.Rule.clamp(pixel!!.saturation + this.to!!.saturation - this.from!!.saturation)
            val lightness: Double = GDRecolorizer.Rule.clamp(pixel!!.lightness + this.to!!.lightness - this.from!!.lightness)
            return ((GDInstructionOperands.channel(hue, saturation, lightness, 0) shl 16) or (GDInstructionOperands.channel(hue, saturation, lightness, 8) shl 8)) or GDInstructionOperands.channel(hue, saturation, lightness, 4)
        }

    }

    open fun frame(animation: Int, frame: Int): GDWorldImage? {
        val frames: Array<GDWorldImage?>? = this.sources!![Math.max(0, Math.min(animation, this.sources!!.size - 1))]
        val source: GDWorldImage? = frames!![Math.floorMod(frame, frames!!.size)]
        if (!this.rendered.containsKey(source)) {
            val image: Image? = source!!.getSource()
            val width: Int = image!!.getWidth()
            val height: Int = image!!.getHeight()
            val pixels: IntArray = IntArray(width * height)
            image!!.getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, this.rules)
            val mapped: GDWorldImage = GDWorldImage(image)
            mapped.setFrame(pixels)
            this.rendered.put(source, mapped)
        }
        return this.rendered.get(source)
    }

}


