
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDWorldImage : java.lang.Object {
    companion object {
        private var loader: GDWorldImage.Source? = GDWorldImage.Source()

        fun install(loader: GDWorldImage.Source?) {
            GDWorldImage.loader = loader
        }

        fun load(resource: String?): Image? {
            return GDWorldImage.loader!!.load(resource)
        }

        private fun panelCoordinate(position: Int, span: Int, sourceSpan: Int, start: Int, end: Int, tiled: Boolean): Int {
            val first: Int = Math.max(0, Math.min(start, Math.min(sourceSpan, span)))
            val last: Int = Math.max(0, Math.min(end, Math.min(sourceSpan, span) - first))
            if (position < first) {
                return position
            }
            if (position >= span - last) {
                return sourceSpan - (span - position)
            }
            val center: Int = sourceSpan - first - last
            if (center <= 0) {
                return Math.min(first, sourceSpan - 1)
            }
            return first + (if (tiled) (position - first) % center else (position - first) * center / (span - first - last))
        }

        private fun tint(pixel: Int, tint: Int): Int {
            if (tint == -1) {
                return pixel
            }
            val alpha: Int = (pixel ushr 24) * (tint ushr 24) / 255
            val red: Int = ((pixel shr 16) and 255) * ((tint shr 16) and 255) / 255
            val green: Int = ((pixel shr 8) and 255) * ((tint shr 8) and 255) / 255
            val blue: Int = (pixel and 255) * (tint and 255) / 255
            return (((alpha shl 24) or (red shl 16)) or (green shl 8)) or blue
        }

    }

    private var source: Image? = null

    private var width: Int = 0

    private var height: Int = 0

    private var original: IntArray? = IntArray(0)

    private var suppliedFrame: Boolean = false

    @Synchronized open fun setFrame(pixels: IntArray?) {
        if (pixels!!.size != this.width * this.height) {
            throw IllegalArgumentException("Incorrect frame dimensions")
        }
        if (this.original!!.size != pixels!!.size) {
            this.original = IntArray(pixels!!.size)
        }
        System.arraycopy(pixels, 0, this.original, 0, pixels!!.size)
        this.suppliedFrame = true
        this.lastAngle = -1
    }

    private var rotated: IntArray? = IntArray(0)

    private var lastWidth: Int = 0

    private var lastHeight: Int = 0

    private var lastAngle: Int = -1

    open class Source : java.lang.Object {
        constructor() : super()

        open fun load(resource: String?): Image? {
            return Image.createImage("/" + resource)
        }

    }

    constructor(resource: String?) : super() {
        this.source = GDWorldImage.load(resource)
        this.width = this.source!!.getWidth()
        this.height = this.source!!.getHeight()
    }

    open fun getSource(): Image? {
        return this.source
    }

    constructor(image: Image?) : super() {
        this.source = image
        this.width = image!!.getWidth()
        this.height = image!!.getHeight()
    }

    open fun filter(type: String?, amount: Int, color: Int): GDWorldImage? {
        val pixels: IntArray = IntArray(this.width * this.height)
        val result: IntArray = IntArray(pixels.size)
        this.source!!.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height)
        val size: Int = Math.max(1, Math.min(amount, Math.max(this.width, this.height)))
        val pixelate: Boolean = type!!.equals("Pixelate")
        var y: Int = 0
        while (y < this.height) {
            var x: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    x++
                }
                if (!(x < this.width)) {
                    break
                }
                val index: Int = y * this.width + x
                if (pixelate) {
                    val sx: Int = Math.min(this.width - 1, x / size * size + size / 2)
                    val sy: Int = Math.min(this.height - 1, y / size * size + size / 2)
                    result[index] = pixels[sy * this.width + sx]
                } else {
                    result[index] = pixels[index]
                    if (pixels[index] ushr 24 > 0) {
                        continue
                    }
                    var row: Int = Math.max(0, y - size)
                    while (row <= Math.min(this.height - 1, y + size)) {
                        var col: Int = Math.max(0, x - size)
                        while (col <= Math.min(this.width - 1, x + size)) {
                            if ((col - x) * (col - x) + (row - y) * (row - y) <= size * size && pixels[row * this.width + col] ushr 24 > 0) {
                                result[index] = color
                                break
                            }
                            col++
                        }
                        if (result[index] == color) {
                            break
                        }
                        row++
                    }
                }
            }
            y++
        }
        return GDWorldImage(Image.createRGBImage(result, this.width, this.height, true))
    }

    private var panelPixels: IntArray? = IntArray(0)

    private var panelWidth: Int = 0

    private var panelHeight: Int = 0

    private var panelBorders: IntArray? = IntArray(0)

    private var tiledPanel: Boolean = false

    open fun panel(graphics: Graphics?, x: Int, y: Int, w: Int, h: Int, borders: IntArray?, tiled: Boolean) {
        if (w <= 0 || h <= 0 || w.toLong() * h.toLong() > 4194304L) {
            return
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders !== borders || this.tiledPanel != tiled) {
            if (this.original!!.size == 0) {
                this.original = IntArray(this.width * this.height)
                this.source!!.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height)
            }
            if (this.panelPixels!!.size != w * h) {
                this.panelPixels = IntArray(w * h)
            }
            var row: Int = 0
            while (row < h) {
                val sy: Int = GDWorldImage.panelCoordinate(row, h, this.height, borders!![1], borders!![3], tiled)
                var col: Int = 0
                while (col < w) {
                    val sx: Int = GDWorldImage.panelCoordinate(col, w, this.width, borders!![0], borders!![2], tiled)
                    this.panelPixels!![row * w + col] = this.original!![sy * this.width + sx]
                    col++
                }
                row++
            }
            this.panelWidth = w
            this.panelHeight = h
            this.panelBorders = borders
            this.tiledPanel = tiled
        }
        graphics!!.drawRGB(this.panelPixels!!, 0, w, x, y, w, h, true)
    }

    private var lastAlpha: Int = 255

    private var translucent: Array<Image?>? = arrayOfNulls<Image>(0)

    private fun tileImage(opacity: Int): Image? {
        if (opacity >= 255) {
            return this.source
        }
        if (this.lastAlpha != opacity) {
            val tinted: IntArray = IntArray(this.width * this.height)
            this.source!!.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height)
            var i: Int = 0
            while (i < tinted.size) {
                val alpha: Int = (tinted[i] ushr 24) * opacity / 255
                tinted[i] = (tinted[i] and 16777215) or (alpha shl 24)
                i++
            }
            this.translucent = arrayOf<Image?>(Image.createRGBImage(tinted, this.width, this.height, true))
            this.lastAlpha = opacity
        }
        return this.translucent!![0]
    }

    private var repeated: Array<Image?>? = arrayOfNulls<Image>(0)

    private fun repeatedTile(): Image? {
        if (this.repeated!!.size == 0) {
            val width: Int = 256 / this.width * this.width
            val height: Int = 256 / this.height * this.height
            val sourcePixels: IntArray = IntArray(this.width * this.height)
            this.source!!.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height)
            val pixels: IntArray = IntArray(width * height)
            var y: Int = 0
            while (y < height) {
                var x: Int = 0
                while (x < width) {
                    System.arraycopy(sourcePixels, y % this.height * this.width, pixels, y * width + x, this.width)
                    x += this.width
                }
                y++
            }
            this.repeated = arrayOf<Image?>(Image.createRGBImage(pixels, width, height, true))
        }
        return this.repeated!![0]
    }

    open fun tile(graphics: Graphics?, x: Int, y: Int, w: Int, h: Int, offsetX: Int, offsetY: Int, opacity: Int) {
        if (opacity <= 0) {
            return
        }
        val repeat: Boolean = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && w.toLong() * h.toLong() > 256L * 256L
        val tile: Image? = if (this.suppliedFrame) this.source else if (repeat) this.repeatedTile() else this.tileImage(opacity)
        val tileWidth: Int = tile!!.getWidth()
        val tileHeight: Int = tile!!.getHeight()
        val left: Int = Math.max(x, graphics!!.getClipX())
        val top: Int = Math.max(y, graphics!!.getClipY())
        val right: Int = Math.min(x + w, graphics!!.getClipX() + graphics!!.getClipWidth())
        val bottom: Int = Math.min(y + h, graphics!!.getClipY() + graphics!!.getClipHeight())
        var row: Int = top
        while (row < bottom) {
            val sy: Int = Math.floorMod(row - y + offsetY, tileHeight)
            val rows: Int = Math.min(tileHeight - sy, bottom - row)
            var col: Int = left
            while (col < right) {
                val sx: Int = Math.floorMod(col - x + offsetX, tileWidth)
                val columns: Int = Math.min(tileWidth - sx, right - col)
                if (this.suppliedFrame) {
                    graphics!!.drawRGB(this.original!!, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true)
                } else {
                    graphics!!.drawRegion(tile!!, sx, sy, columns, rows, 0, col, row, Graphics.LEFT or Graphics.TOP)
                }
                col += columns
            }
            row += rows
        }
    }

    open fun region(graphics: Graphics?, x: Int, y: Int, maskX: Int, maskY: Int, maskWidth: Int, maskHeight: Int) {
        val left: Int = Math.max(x, maskX)
        val top: Int = Math.max(y, maskY)
        val right: Int = Math.min(x + this.width, maskX + maskWidth)
        val bottom: Int = Math.min(y + this.height, maskY + maskHeight)
        if (left < right && top < bottom) {
            graphics!!.drawRegion(this.source!!, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT or Graphics.TOP)
        }
    }

    private var lastTint: Int = -1

    open fun draw(graphics: Graphics?, x: Int, y: Int, angle: Int, w: Int, h: Int) {
        this.draw(graphics, x, y, angle, w, h, -1)
    }

    @Synchronized open fun draw(graphics: Graphics?, x: Int, y: Int, angle: Int, w: Int, h: Int, tint: Int) {
        if (w <= 0 || h <= 0) {
            return
        }
        val heading: Int = Math.floorMod(angle, 360)
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == -1) {
            graphics!!.drawRGB(this.original!!, 0, w, x, y, w, h, true)
            return
        }
        if (!this.suppliedFrame && (tint == -1 && heading == 0 && w == this.width && h == this.height || w.toLong() * h.toLong() > 1048576L)) {
            val left: Int = Math.max(x, graphics!!.getClipX())
            val top: Int = Math.max(y, graphics!!.getClipY())
            val right: Int = Math.min(x + this.width, graphics!!.getClipX() + graphics!!.getClipWidth())
            val bottom: Int = Math.min(y + this.height, graphics!!.getClipY() + graphics!!.getClipHeight())
            if (left < right && top < bottom) {
                graphics!!.drawRegion(this.source!!, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT or Graphics.TOP)
            }
            return
        }
        val columns: Int = if (heading == 0) w else Math.ceil(Math.hypot(w.toDouble(), h.toDouble())).toInt()
        val rows: Int = if (heading == 0) h else columns
        val drawX: Int = x + (w - columns) / 2
        val drawY: Int = y + (h - rows) / 2
        if (drawX + columns <= graphics!!.getClipX() || drawY + rows <= graphics!!.getClipY() || drawX >= graphics!!.getClipX() + graphics!!.getClipWidth() || drawY >= graphics!!.getClipY() + graphics!!.getClipHeight()) {
            return
        }
        if (this.original!!.size == 0) {
            this.original = IntArray(this.width * this.height)
            this.source!!.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height)
        }
        if (this.rotated!!.size != columns * rows) {
            this.rotated = IntArray(columns * rows)
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            val cos: Double = Math.cos(Math.toRadians(heading.toDouble()))
            val sin: Double = Math.sin(Math.toRadians(heading.toDouble()))
            var row: Int = 0
            while (row < rows) {
                val dy: Double = row.toDouble() + 0.5 - rows.toDouble() * 0.5
                var col: Int = 0
                while (col < columns) {
                    val dx: Double = col.toDouble() + 0.5 - columns.toDouble() * 0.5
                    val sx: Int = Math.floor(this.width.toDouble() * 0.5 + (cos * dx + sin * dy) * this.width.toDouble() / w.toDouble()).toInt()
                    val sy: Int = Math.floor(this.height.toDouble() * 0.5 + (-sin * dx + cos * dy) * this.height.toDouble() / h.toDouble()).toInt()
                    this.rotated!![row * columns + col] = if (sx < 0 || sy < 0 || sx >= this.width || sy >= this.height) 0 else GDWorldImage.tint(this.original!![sy * this.width + sx], tint)
                    col++
                }
                row++
            }
            this.lastWidth = w
            this.lastHeight = h
            this.lastAngle = heading
            this.lastTint = tint
        }
        graphics!!.drawRGB(this.rotated!!, 0, columns, drawX, drawY, columns, rows, true)
    }

}


