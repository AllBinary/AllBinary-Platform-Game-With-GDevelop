
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Graphics
import java.util.HashMap
import javax.microedition.lcdui.Image

open class GDBitmapText : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDBitmapText = GDBitmapText()

    }

    private val glyphs: HashMap<Int?, IntArray?> = HashMap<Int?, IntArray?>()

    private var lineHeight: Int = 0

    private var wrap: Int = 0

    private var atlasWidth: Int = 0

    private var scale: Double = 0.0

    private var atlas: IntArray? = IntArray(0)

    private var pixels: IntArray? = IntArray(0)

    private var mask: IntArray? = IntArray(0)

    private var width: Int = 0

    private var height: Int = 0

    private var tint: Int = 0

    private var text: String? = ""

    private var recolor: Boolean = true

    private var outlined: String? = ""

    private var buttonThickness: Int = 0

    private var buttonColor: Int = 0

    private var buttonPixels: IntArray? = IntArray(0)

    open fun buttonOutline(thickness: Int, color: String?) {
        if (this === GDBitmapText.EMPTY) {
            return
        }
        val edge: Int = if (thickness > 0 && !color!!.isEmpty()) GDRichText.rgb(color) else 0
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return
        }
        this.buttonThickness = thickness
        this.buttonColor = edge
        this.recolor = true
    }

    private constructor() : super() {
    }

    constructor(asset: String?, metrics: String?, scale: Double, wrap: Int, tint: Int, initial: String?) : super() {
        val image: Image? = GDWorldImage.load(asset)
        this.atlasWidth = image!!.getWidth()
        this.atlas = IntArray(this.atlasWidth * image!!.getHeight())
        image!!.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image!!.getHeight())
        this.scale = scale
        this.wrap = wrap
        this.tint = tint
        val fields: Array<String?> = (metrics!! as java.lang.String).split(",")
        this.lineHeight = java.lang.Integer.parseInt(fields[0])
        var i: Int = 1
        while (i + 7 < fields.size) {
            val glyph: IntArray = IntArray(7)
            var k: Int = 0
            while (k < 7) {
                glyph[k] = java.lang.Integer.parseInt(fields[i + k + 1])
                k++
            }
            this.glyphs.put(java.lang.Integer.parseInt(fields[i]), glyph)
            i += 8
        }
        val value: StringBuilder = StringBuilder()
        if (!initial!!.isEmpty()) {
            for (code in (initial!! as java.lang.String).split(",")) {
                value.append(java.lang.Integer.parseInt(code).toChar())
            }
        }
        this.setText(value.toString())
    }

    open fun text(): String? {
        return this.text
    }

    open fun tint(): Int {
        return this.tint
    }

    open fun width(): Int {
        return this.width
    }

    open fun height(): Int {
        return this.height
    }

    open fun setTint(color: Int) {
        if (this !== GDBitmapText.EMPTY && this.tint != color) {
            this.tint = color
            this.recolor = true
        }
    }

    private fun wordWidth(start: Int): Int {
        var length: Int = 0
        var i: Int = start
        while (i < this.text!!.length && !java.lang.Character.isWhitespace(this.text!![i])) {
            val glyph: IntArray? = this.glyphs.get(this.text!![i].code)
            if (glyph != null) {
                length += glyph!![6]
            }
            i++
        }
        return length
    }

    open fun colorGlyphs(symbols: String?, rgb: Int) {
        this.outlined = if (rgb and 16777215 == 16777215) symbols else ""
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < symbols!!.length)) {
                break
            }
            val glyph: IntArray? = this.glyphs.get(symbols!![i].code)
            if (glyph == null) {
                continue
            }
            var y: Int = 0
            while (y < glyph!![3]) {
                val start: Int = (glyph!![1] + y) * this.atlasWidth + glyph!![0]
                var x: Int = 0
                while (x < glyph!![2]) {
                    this.atlas!![start + x] = (this.atlas!![start + x] and -16777216) or (rgb and 16777215)
                    x++
                }
                y++
            }
        }
    }

    open fun setText(value: String?) {
        if (this === GDBitmapText.EMPTY || this.text!!.equals(value)) {
            return
        }
        this.text = value
        var maxWidth: Int = 0
        var pass: Int = 0
        while (pass < 2) {
            var x: Int = 0
            var y: Int = 0
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < value!!.length)) {
                    break
                }
                val letter: Char = value!![i]
                if (letter.code == 10) {
                    x = 0
                    y += this.lineHeight
                    continue
                }
                val glyph: IntArray? = this.glyphs.get(letter.code)
                if (glyph == null) {
                    continue
                }
                if (this.wrap > 0 && x > 0 && i > 0 && java.lang.Character.isWhitespace(value!![i - 1]) && (x + this.wordWidth(i)).toDouble() * this.scale > this.wrap.toDouble()) {
                    x = 0
                    y += this.lineHeight
                }
                if (pass == 1) {
                    if ((this.outlined!! as java.lang.String).indexOf(letter.code) >= 0) {
                        this.outline(glyph, x + glyph!![4], y + glyph!![5])
                    }
                    this.drawGlyph(glyph, x + glyph!![4], y + glyph!![5])
                }
                maxWidth = Math.max(maxWidth, x + glyph!![4] + glyph!![2])
                x += glyph!![6]
            }
            if (pass == 0) {
                this.width = Math.max(1, Math.ceil(maxWidth.toDouble() * this.scale).toInt())
                this.height = Math.max(1, Math.ceil((y + this.lineHeight).toDouble() * this.scale).toInt())
                this.mask = IntArray(this.width * this.height)
                this.pixels = IntArray(this.mask!!.size)
            }
            pass++
        }
        this.recolor = true
    }

    private fun drawGlyph(glyph: IntArray?, dx: Int, dy: Int) {
        val left: Int = Math.round(dx.toDouble() * this.scale).toInt()
        val top: Int = Math.round(dy.toDouble() * this.scale).toInt()
        var y: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                y++
            }
            if (!(y.toDouble() < glyph!![3].toDouble() * this.scale && top + y < this.height)) {
                break
            }
            if (top + y < 0) {
                continue
            }
            var x: Int = 0
            var first_1 = true
            while (true) {
                if (first_1) {
                    first_1 = false
                } else {
                    x++
                }
                if (!(x.toDouble() < glyph!![2].toDouble() * this.scale && left + x < this.width)) {
                    break
                }
                if (left + x < 0) {
                    continue
                }
                val pixel: Int = this.atlas!![(glyph!![1] + (y.toDouble() / this.scale).toInt()) * this.atlasWidth + glyph!![0] + (x.toDouble() / this.scale).toInt()]
                if (pixel ushr 24 != 0) {
                    this.mask!![(top + y) * this.width + left + x] = pixel
                }
            }
        }
    }

    private fun outline(glyph: IntArray?, dx: Int, dy: Int) {
        val left: Int = (dx.toDouble() * this.scale).toInt()
        val top: Int = (dy.toDouble() * this.scale).toInt()
        var y: Int = 0
        while (y.toDouble() < glyph!![3].toDouble() * this.scale) {
            var x: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    x++
                }
                if (!(x.toDouble() < glyph!![2].toDouble() * this.scale)) {
                    break
                }
                val pixel: Int = this.atlas!![(glyph!![1] + (y.toDouble() / this.scale).toInt()) * this.atlasWidth + glyph!![0] + (x.toDouble() / this.scale).toInt()]
                if (pixel ushr 24 < 128) {
                    continue
                }
                var row: Int = Math.max(0, top + y - 1)
                while (row <= Math.min(this.height - 1, top + y + 1)) {
                    var col: Int = Math.max(0, left + x - 1)
                    while (col <= Math.min(this.width - 1, left + x + 1)) {
                        val index: Int = row * this.width + col
                        if (this.mask!![index] == 0) {
                            this.mask!![index] = -14671840
                        }
                        col++
                    }
                    row++
                }
            }
            y++
        }
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        if (this.pixels!!.size == 0) {
            return
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels!!.size != this.mask!!.size) {
                this.buttonPixels = IntArray(this.mask!!.size)
            }
            var i: Int = 0
            while (i < this.mask!!.size) {
                val pixel: Int = this.mask!![i]
                if (this.buttonThickness > 0) {
                    this.buttonPixels!![i] = (pixel and -16777216) or (this.buttonColor and 16777215)
                }
                val red: Int = ((pixel ushr 16) and 255) * ((this.tint ushr 16) and 255) / 255
                val green: Int = ((pixel ushr 8) and 255) * ((this.tint ushr 8) and 255) / 255
                val blue: Int = (pixel and 255) * (this.tint and 255) / 255
                this.pixels!![i] = (((pixel and -16777216) or (red shl 16)) or (green shl 8)) or blue
                i++
            }
            this.recolor = false
        }
        if (this.buttonThickness > 0) {
            var step: Int = 0
            while (step < 16) {
                val dx: Int = Math.round(this.buttonThickness.toDouble() * Math.cos(step.toDouble() * Math.PI / 8.0)).toInt()
                val dy: Int = Math.round(this.buttonThickness.toDouble() * Math.sin(step.toDouble() * Math.PI / 8.0)).toInt()
                graphics!!.drawRGB(this.buttonPixels!!, 0, this.width, x + dx, y + dy, this.width, this.height, true)
                step++
            }
        }
        graphics!!.drawRGB(this.pixels!!, 0, this.width, x, y, this.width, this.height, true)
    }

}


