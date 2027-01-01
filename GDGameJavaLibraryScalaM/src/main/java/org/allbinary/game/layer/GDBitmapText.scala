/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.HashMap
import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. */
final class GDBitmapText private() {
    import _root_.org.allbinary.game.layer.GDBitmapText.{EMPTY as _, *}
    def EMPTY : GDBitmapText = _root_.org.allbinary.game.layer.GDBitmapText.EMPTY

    private val glyphs : HashMap[Integer, Array[Int]] = new HashMap()

    private var lineHeight : Int = scala.compiletime.uninitialized

    private var wrap : Int = scala.compiletime.uninitialized

    private var atlasWidth : Int = scala.compiletime.uninitialized

    private var scale : Double = scala.compiletime.uninitialized

    private var atlas : Array[Int] = new Array[Int](0)

    private var pixels : Array[Int] = new Array[Int](0)

    private var mask : Array[Int] = new Array[Int](0)

    private var width_GDBitmapText : Int = scala.compiletime.uninitialized

    private var height_GDBitmapText : Int = scala.compiletime.uninitialized

    private var tint_GDBitmapText : Int = scala.compiletime.uninitialized

    private var text_GDBitmapText : String = ""

    private var recolor : Boolean = true

    private var outlined : String = ""

    private var buttonThickness : Int = scala.compiletime.uninitialized

    private var buttonColor : Int = scala.compiletime.uninitialized

    private var buttonPixels : Array[Int] = new Array[Int](0)

    def this(asset : String, metrics : String, scale : Double, wrap : Int, tint : Int, initial : String) = {
        this()
        val image : Image = GDWorldImage.load(asset)
        this.atlasWidth = image.getWidth()
        this.atlas = new Array[Int](this.atlasWidth * image.getHeight())
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight())
        this.scale = scale
        this.wrap = wrap
        this.tint_GDBitmapText = tint
        val fields : Array[String] = metrics.split(",")
        this.lineHeight = Integer.parseInt(fields(0))

        {
            var i : Int = 1
            while ((i + 7) < fields.length) {
                val glyph : Array[Int] = new Array[Int](7)

                {
                    var k : Int = 0
                    while (k < 7) {
                        glyph(k) = Integer.parseInt(fields((i + k) + 1))
                        k += 1
                    }
                }
                this.glyphs.put(Integer.valueOf(Integer.parseInt(fields(i))), glyph)
                i += 8
            }
        }
        val value : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
        if (!initial.isEmpty()) {

            {
                val array_N72960 = initial.split(",")
                var index_N72960 : Int = 0
                while (index_N72960 < array_N72960.length) {
                    val code : String = array_N72960(index_N72960)
                    index_N72960 += 1
                    value.append(Integer.parseInt(code).toChar)
                }
            }
        }
        this.setText(value.toString())
    }

    def buttonOutline(thickness : Int, color : String) : Unit = {
        if (this eq GDBitmapText.EMPTY) {
            return
        }
        val edge : Int = (if ((thickness > 0) && !color.isEmpty()) GDRichText.rgb(color) else 0)
        if ((this.buttonThickness == thickness) && (this.buttonColor == edge)) {
            return
        }
        this.buttonThickness = thickness
        this.buttonColor = edge
        this.recolor = true
    }

    def text() : String = {
        return this.text_GDBitmapText
    }

    def tint() : Int = {
        return this.tint_GDBitmapText
    }

    def width() : Int = {
        return this.width_GDBitmapText
    }

    def height() : Int = {
        return this.height_GDBitmapText
    }

    def setTint(color : Int) : Unit = {
        if ((this ne GDBitmapText.EMPTY) && (this.tint_GDBitmapText != color)) {
            this.tint_GDBitmapText = color
            this.recolor = true
        }
    }

    private def wordWidth(start : Int) : Int = {
        var length : Int = 0

        {
            var i : Int = start
            while ((i < this.text_GDBitmapText.length()) && !Character.isWhitespace(this.text_GDBitmapText.charAt(i))) {
                val glyph : Array[Int] = this.glyphs.get(Integer.valueOf(this.text_GDBitmapText.charAt(i).toInt))
                if (glyph != null) {
                    length += glyph(6)
                }
                i += 1
            }
        }
        return length
    }

    /** Restore the authored font color after the device palette converts white glyphs to its background. */
    def colorGlyphs(symbols : String, rgb : Int) : Unit = {
        // A white score can sit over transparent artwork on a white scene.
        this.outlined = (if ((rgb & 0xffffff) == 0xffffff) symbols else "")

        {
            var i : Int = 0
            while (i < symbols.length()) {
                scala.util.boundary { (continue_N74080 : scala.util.boundary.Label[Unit]) ?=>
                    val glyph : Array[Int] = this.glyphs.get(Integer.valueOf(symbols.charAt(i).toInt))
                    if (glyph == null) {
                        scala.util.boundary.break()(using continue_N74080)
                    }

                    {
                        var y : Int = 0
                        while (y < glyph(3)) {
                            val start : Int = ((glyph(1) + y) * this.atlasWidth) + glyph(0)

                            {
                                var x : Int = 0
                                while (x < glyph(2)) {
                                    this.atlas(start + x) = (this.atlas(start + x) & 0xff000000) | (rgb & 0xffffff)
                                    x += 1
                                }
                            }
                            y += 1
                        }
                    }
                }
                i += 1
            }
        }
    }

    def setText(value : String) : Unit = {
        if ((this eq GDBitmapText.EMPTY) || this.text_GDBitmapText.equals(value)) {
            return
        }
        this.text_GDBitmapText = value
        var maxWidth : Int = 0

        {
            var pass : Int = 0
            while (pass < 2) {
                var x : Int = 0
                var y : Int = 0

                {
                    var i : Int = 0
                    while (i < value.length()) {
                        scala.util.boundary { (continue_N74934 : scala.util.boundary.Label[Unit]) ?=>
                            val letter : Char = value.charAt(i)
                            if (letter == '\n') {
                                x = 0
                                y += this.lineHeight
                                scala.util.boundary.break()(using continue_N74934)
                            }
                            val glyph : Array[Int] = this.glyphs.get(Integer.valueOf(letter.toInt))
                            if (glyph == null) {
                                scala.util.boundary.break()(using continue_N74934)
                            }
                            if (((((this.wrap > 0) && (x > 0)) && (i > 0)) && Character.isWhitespace(value.charAt(i - 1))) && (((x + this.wordWidth(i)) * this.scale) > this.wrap)) {
                                x = 0
                                y += this.lineHeight
                            }
                            if (pass == 1) {
                                if (this.outlined.indexOf(letter) >= 0) {
                                    this.outline(glyph, x + glyph(4), y + glyph(5))
                                }
                                this.drawGlyph(glyph, x + glyph(4), y + glyph(5))
                            }
                            maxWidth = Math.max(maxWidth, (x + glyph(4)) + glyph(2))
                            x += glyph(6)
                        }
                        i += 1
                    }
                }
                if (pass == 0) {
                    this.width_GDBitmapText = Math.max(1, Math.ceil(maxWidth * this.scale).toInt)
                    this.height_GDBitmapText = Math.max(1, Math.ceil((y + this.lineHeight) * this.scale).toInt)
                    this.mask = new Array[Int](this.width_GDBitmapText * this.height_GDBitmapText)
                    this.pixels = new Array[Int](this.mask.length)
                }
                pass += 1
            }
        }
        this.recolor = true
    }

    private def drawGlyph(glyph : Array[Int], dx : Int, dy : Int) : Unit = {
        val left : Int = Math.round(dx * this.scale).toInt
        val top : Int = Math.round(dy * this.scale).toInt

        {
            var y : Int = 0
            while ((y < (glyph(3) * this.scale)) && ((top + y) < this.height_GDBitmapText)) {
                scala.util.boundary { (continue_N76541 : scala.util.boundary.Label[Unit]) ?=>
                    if ((top + y) < 0) {
                        scala.util.boundary.break()(using continue_N76541)
                    }

                    {
                        var x : Int = 0
                        while ((x < (glyph(2) * this.scale)) && ((left + x) < this.width_GDBitmapText)) {
                            scala.util.boundary { (continue_N76593 : scala.util.boundary.Label[Unit]) ?=>
                                if ((left + x) < 0) {
                                    scala.util.boundary.break()(using continue_N76593)
                                }
                                val pixel : Int = this.atlas((((glyph(1) + (y / this.scale).toInt) * this.atlasWidth) + glyph(0)) + (x / this.scale).toInt)
                                if ((pixel >>> 24) != 0) {
                                    this.mask((((top + y) * this.width_GDBitmapText) + left) + x) = pixel
                                }
                            }
                            x += 1
                        }
                    }
                }
                y += 1
            }
        }
    }

    private def outline(glyph : Array[Int], dx : Int, dy : Int) : Unit = {
        val left : Int = (dx * this.scale).toInt
        val top : Int = (dy * this.scale).toInt

        {
            var y : Int = 0
            while (y < (glyph(3) * this.scale)) {

                {
                    var x : Int = 0
                    while (x < (glyph(2) * this.scale)) {
                        scala.util.boundary { (continue_N77466 : scala.util.boundary.Label[Unit]) ?=>
                            val pixel : Int = this.atlas((((glyph(1) + (y / this.scale).toInt) * this.atlasWidth) + glyph(0)) + (x / this.scale).toInt)
                            if ((pixel >>> 24) < 128) {
                                scala.util.boundary.break()(using continue_N77466)
                            }

                            {
                                var row : Int = Math.max(0, (top + y) - 1)
                                while (row <= Math.min(this.height_GDBitmapText - 1, (top + y) + 1)) {

                                    {
                                        var col : Int = Math.max(0, (left + x) - 1)
                                        while (col <= Math.min(this.width_GDBitmapText - 1, (left + x) + 1)) {
                                            val index : Int = (row * this.width_GDBitmapText) + col
                                            if (this.mask(index) == 0) {
                                                this.mask(index) = 0xff202020
                                            }
                                            col += 1
                                        }
                                    }
                                    row += 1
                                }
                            }
                        }
                        x += 1
                    }
                }
                y += 1
            }
        }
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        if (this.pixels.length == 0) {
            return
        }
        if (this.recolor) {
            if ((this.buttonThickness > 0) && (this.buttonPixels.length != this.mask.length)) {
                this.buttonPixels = new Array[Int](this.mask.length)
            }

            {
                var i : Int = 0
                while (i < this.mask.length) {
                    val pixel : Int = this.mask(i)
                    if (this.buttonThickness > 0) {
                        this.buttonPixels(i) = (pixel & 0xff000000) | (this.buttonColor & 0xffffff)
                    }
                    val red : Int = (((pixel >>> 16) & 255) * ((this.tint_GDBitmapText >>> 16) & 255)) / 255
                    val green : Int = (((pixel >>> 8) & 255) * ((this.tint_GDBitmapText >>> 8) & 255)) / 255
                    val blue : Int = ((pixel & 255) * (this.tint_GDBitmapText & 255)) / 255
                    this.pixels(i) = (((pixel & 0xff000000) | (red << 16)) | (green << 8)) | blue
                    i += 1
                }
            }
            this.recolor = false
        }
        if (this.buttonThickness > 0) {

            {
                var step : Int = 0
                while (step < 16) {
                    val dx : Int = Math.round(this.buttonThickness * Math.cos((step * Math.PI) / 8)).toInt
                    val dy : Int = Math.round(this.buttonThickness * Math.sin((step * Math.PI) / 8)).toInt
                    graphics.drawRGB(this.buttonPixels, 0, this.width_GDBitmapText, x + dx, y + dy, this.width_GDBitmapText, this.height_GDBitmapText, true)
                    step += 1
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width_GDBitmapText, x, y, this.width_GDBitmapText, this.height_GDBitmapText, true)
    }

}

object GDBitmapText {
    val EMPTY : GDBitmapText = new GDBitmapText()

}


