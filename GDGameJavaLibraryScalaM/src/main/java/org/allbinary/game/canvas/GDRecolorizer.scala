/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.HashMap
import _root_.javax.microedition.lcdui.Image
import _root_.org.allbinary.game.layer.GDWorldImage

/** Recolor each source texture independently. Later matches take precedence, without changing the shared asset. */
final class GDRecolorizer private() {
    import _root_.org.allbinary.game.canvas.GDRecolorizer.{EMPTY as _, *}
    def EMPTY : GDRecolorizer = _root_.org.allbinary.game.canvas.GDRecolorizer.EMPTY

    private var rules : Array[Rule] = scala.compiletime.uninitialized

    private var sources : Array[Array[GDWorldImage]] = scala.compiletime.uninitialized

    private val rendered : HashMap[GDWorldImage, GDWorldImage] = new HashMap()

    //Constructor
    {
        this.rules = new Array[Rule](0)
        this.sources = Array.ofDim[GDWorldImage](0, 0)
    }

    def this(previous : GDRecolorizer, sources : Array[Array[GDWorldImage]], rule : GDRecolorizer.Rule) = {
        this()
        this.sources = sources
        this.rules = new Array[Rule](previous.rules.length + 1)
        System.arraycopy(previous.rules, 0, this.rules, 0, previous.rules.length)
        this.rules(previous.rules.length) = rule
    }

    def frame(animation : Int, frame : Int) : GDWorldImage = {
        val frames : Array[GDWorldImage] = this.sources(Math.max(0, Math.min(animation, this.sources.length - 1)))
        val source : GDWorldImage = frames(Math.floorMod(frame, frames.length))
        if (!this.rendered.containsKey(source)) {
            val image : Image = source.getSource()
            val width : Int = image.getWidth()
            val height : Int = image.getHeight()
            val pixels : Array[Int] = new Array[Int](width * height)
            image.getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, this.rules)
            val mapped : GDWorldImage = new GDWorldImage(image)
            mapped.setFrame(pixels)
            this.rendered.put(source, mapped)
        }
        return this.rendered.get(source)
    }

}

object GDRecolorizer {
    val EMPTY : GDRecolorizer = new GDRecolorizer()

    final class Hsl(param_color : Int) {

        var hue : Double = scala.compiletime.uninitialized

        var saturation : Double = scala.compiletime.uninitialized

        var lightness : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val color : Int = param_color
            this.set(color)
        }

        def set(color : Int) : Unit = {
            val r : Double = ((color >> 16) & 255) / 255.0
            val g : Double = ((color >> 8) & 255) / 255.0
            val b : Double = (color & 255) / 255.0
            val high : Double = Math.max(r, Math.max(g, b))
            val low : Double = Math.min(r, Math.min(g, b))
            val range : Double = high - low
            this.lightness = (high + low) / 2
            if (range == 0) {
                this.hue = 0
                this.saturation = 0
            } else {
                this.saturation = range / ((if (this.lightness > 0.5) (2 - high) - low else high + low))
                if (high == r) {
                    this.hue = ((g - b) / range) + ((if (g < b) 6 else 0))
                } else if (high == g) {
                    this.hue = ((b - r) / range) + 2
                } else {
                    this.hue = ((r - g) / range) + 4
                }
                this.hue /= 6
            }
        }

    }

    final class Rule(param_from : Int, param_to : Int, param_hue : Double, param_saturation : Double, param_lightness : Double) {
        import _root_.org.allbinary.game.canvas.GDRecolorizer.Rule.{*}

        private[GDRecolorizer] var from : Hsl = scala.compiletime.uninitialized

        private[GDRecolorizer] var to : Hsl = scala.compiletime.uninitialized

        private[GDRecolorizer] var hueScope : Double = scala.compiletime.uninitialized

        private[GDRecolorizer] var saturationScope : Double = scala.compiletime.uninitialized

        private[GDRecolorizer] var lightnessScope : Double = scala.compiletime.uninitialized

        //Constructor
        {
            val from : Int = param_from
            val to : Int = param_to
            val hue : Double = param_hue
            val saturation : Double = param_saturation
            val lightness : Double = param_lightness
            this.from = new Hsl(from)
            this.to = new Hsl(to)
            this.hueScope = Math.max(0, hue / 360)
            this.saturationScope = Math.max(0, saturation / 100)
            this.lightnessScope = Math.max(0, lightness / 100)
        }

        def matches(pixel : Hsl) : Boolean = {
            val difference : Double = Rule.wrap((pixel.hue - this.from.hue) + 0.5) - 0.5
            return (((this.hueScope >= 0.5) || (Math.abs(difference) <= this.hueScope)) && (Math.abs(pixel.saturation - this.from.saturation) <= this.saturationScope)) && (Math.abs(pixel.lightness - this.from.lightness) <= this.lightnessScope)
        }

        def rgb(pixel : Hsl) : Int = {
            val hue : Double = 360 * ((if (pixel.saturation == 0) this.to.hue else Rule.wrap((pixel.hue - this.from.hue) + this.to.hue)))
            val saturation : Double = (if (pixel.lightness > 0.999) this.to.saturation else Rule.clamp((pixel.saturation + this.to.saturation) - this.from.saturation))
            val lightness : Double = Rule.clamp((pixel.lightness + this.to.lightness) - this.from.lightness)
            return ((GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16) | (GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8)) | GDInstructionOperands.channel(hue, saturation, lightness, 4)
        }

    }

    object Rule {
        private[GDRecolorizer] def clamp(value : Double) : Double = {
            return Math.max(0, Math.min(1, value))
        }

        private[GDRecolorizer] def wrap(value : Double) : Double = {
            return value - Math.floor(value)
        }

    }

    def apply(pixels : Array[Int], rules : Array[Rule]) : Unit = {
        val pixel : Hsl = new Hsl(0)

        {
            var i : Int = 0
            while (i < pixels.length) {
                scala.util.boundary { (continue_N80255 : scala.util.boundary.Label[Unit]) ?=>
                    val color : Int = pixels(i)
                    if ((color >>> 24) == 0) {
                        scala.util.boundary.break()(using continue_N80255)
                    }
                    pixel.set(color)

                    {
                        var j : Int = rules.length - 1
                        scala.util.boundary { (break_N80388 : scala.util.boundary.Label[Unit]) ?=>
                            while (j >= 0) {
                                if (rules(j).matches(pixel)) {
                                    pixels(i) = (color & 0xff000000) | rules(j).rgb(pixel)
                                    scala.util.boundary.break()(using break_N80388)
                                }
                                j -= 1
                            }
                        }
                    }
                }
                i += 1
            }
        }
    }

}


