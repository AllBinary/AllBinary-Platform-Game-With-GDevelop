/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** Unscaled single-frame scene images, projected around the sprite center. */
final class GDWorldImage private () {
    import _root_.org.allbinary.game.layer.GDWorldImage.{*}

    private var source : Image = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var original : Array[Int] = new Array[Int](0)

    private var suppliedFrame : Boolean = scala.compiletime.uninitialized

    private var rotated : Array[Int] = new Array[Int](0)

    private var lastWidth : Int = scala.compiletime.uninitialized

    private var lastHeight : Int = scala.compiletime.uninitialized

    private var lastAngle : Int = -1

    private var panelPixels : Array[Int] = new Array[Int](0)

    private var panelWidth : Int = scala.compiletime.uninitialized

    private var panelHeight : Int = scala.compiletime.uninitialized

    private var panelBorders : Array[Int] = new Array[Int](0)

    private var tiledPanel : Boolean = scala.compiletime.uninitialized

    private var lastAlpha : Int = 255

    private var translucent : Array[Image] = new Array[Image](0)

    private var repeated : Array[Image] = new Array[Image](0)

    private var lastTint : Int = 0xffffffff

    def this(resource : String) = {
        this()
        this.source = GDWorldImage.load(resource)
        this.width = this.source.getWidth()
        this.height = this.source.getHeight()
    }

    def this(image : Image) = {
        this()
        this.source = image
        this.width = image.getWidth()
        this.height = image.getHeight()
    }

    def setFrame(pixels : Array[Int]) : Unit = this.synchronized {
        if (pixels.length != (this.width * this.height)) {
            throw new IllegalArgumentException("Incorrect frame dimensions")
        }
        // The producer clears its raster for the next pose while Android may still paint this one.
        if (this.original.length != pixels.length) {
            this.original = new Array[Int](pixels.length)
        }
        System.arraycopy(pixels, 0, this.original, 0, pixels.length)
        this.suppliedFrame = true
        this.lastAngle = -1
    }

    def getSource() : Image = {
        return this.source
    }

    def filter(`type` : String, amount : Int, color : Int) : GDWorldImage = {
        val pixels : Array[Int] = new Array[Int](this.width * this.height)
        val result : Array[Int] = new Array[Int](pixels.length)
        this.source.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height)
        val size : Int = Math.max(1, Math.min(amount, Math.max(this.width, this.height)))
        val pixelate : Boolean = `type`.equals("Pixelate")

        {
            var y : Int = 0
            while (y < this.height) {

                {
                    var x : Int = 0
                    while (x < this.width) {
                        scala.util.boundary { (continue_N71332 : scala.util.boundary.Label[Unit]) ?=>
                            val index : Int = (y * this.width) + x
                            if (pixelate) {
                                val sx : Int = Math.min(this.width - 1, ((x / size) * size) + (size / 2))
                                val sy : Int = Math.min(this.height - 1, ((y / size) * size) + (size / 2))
                                result(index) = pixels((sy * this.width) + sx)
                            } else {
                                result(index) = pixels(index)
                                if ((pixels(index) >>> 24) > 0) {
                                    scala.util.boundary.break()(using continue_N71332)
                                }

                                {
                                    var row : Int = Math.max(0, y - size)
                                    scala.util.boundary { (break_N71528 : scala.util.boundary.Label[Unit]) ?=>
                                        while (row <= Math.min(this.height - 1, y + size)) {

                                            {
                                                var col : Int = Math.max(0, x - size)
                                                scala.util.boundary { (break_N71536 : scala.util.boundary.Label[Unit]) ?=>
                                                    while (col <= Math.min(this.width - 1, x + size)) {
                                                        if (((((col - x) * (col - x)) + ((row - y) * (row - y))) <= (size * size)) && ((pixels((row * this.width) + col) >>> 24) > 0)) {
                                                            result(index) = color
                                                            scala.util.boundary.break()(using break_N71536)
                                                        }
                                                        col += 1
                                                    }
                                                }
                                            }
                                            if (result(index) == color) {
                                                scala.util.boundary.break()(using break_N71528)
                                            }
                                            row += 1
                                        }
                                    }
                                }
                            }
                        }
                        x += 1
                    }
                }
                y += 1
            }
        }
        return new GDWorldImage(Image.createRGBImage(result, this.width, this.height, true))
    }

    def panel(graphics : Graphics, x : Int, y : Int, w : Int, h : Int, borders : Array[Int], tiled : Boolean) : Unit = {
        if (((w <= 0) || (h <= 0)) || ((w.toLong * h) > 4194304L)) {
            return
        }
        if ((((this.panelWidth != w) || (this.panelHeight != h)) || (this.panelBorders ne borders)) || (this.tiledPanel != tiled)) {
            if (this.original.length == 0) {
                this.original = new Array[Int](this.width * this.height)
                this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height)
            }
            if (this.panelPixels.length != (w * h)) {
                this.panelPixels = new Array[Int](w * h)
            }

            {
                var row : Int = 0
                while (row < h) {
                    val sy : Int = GDWorldImage.panelCoordinate(row, h, this.height, borders(1), borders(3), tiled)

                    {
                        var col : Int = 0
                        while (col < w) {
                            val sx : Int = GDWorldImage.panelCoordinate(col, w, this.width, borders(0), borders(2), tiled)
                            this.panelPixels((row * w) + col) = this.original((sy * this.width) + sx)
                            col += 1
                        }
                    }
                    row += 1
                }
            }
            this.panelWidth = w
            this.panelHeight = h
            this.panelBorders = borders
            this.tiledPanel = tiled
        }
        graphics.drawRGB(this.panelPixels, 0, w, x, y, w, h, true)
    }

    private def tileImage(opacity : Int) : Image = {
        if (opacity >= 255) {
            return this.source
        }
        if (this.lastAlpha != opacity) {
            val tinted : Array[Int] = new Array[Int](this.width * this.height)
            this.source.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height)

            {
                var i : Int = 0
                while (i < tinted.length) {
                    val alpha : Int = ((tinted(i) >>> 24) * opacity) / 255
                    tinted(i) = (tinted(i) & 0xffffff) | (alpha << 24)
                    i += 1
                }
            }
            this.translucent = Array[Image](Image.createRGBImage(tinted, this.width, this.height, true))
            this.lastAlpha = opacity
        }
        return this.translucent(0)
    }

    private def repeatedTile() : Image = {
        if (this.repeated.length == 0) {
            // A whole number of repeats preserves the texture phase when scrolling.
            val width : Int = (256 / this.width) * this.width
            val height : Int = (256 / this.height) * this.height
            val sourcePixels : Array[Int] = new Array[Int](this.width * this.height)
            this.source.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height)
            val pixels : Array[Int] = new Array[Int](width * height)

            {
                var y : Int = 0
                while (y < height) {

                    {
                        var x : Int = 0
                        while (x < width) {
                            System.arraycopy(sourcePixels, (y % this.height) * this.width, pixels, (y * width) + x, this.width)
                            x += this.width
                        }
                    }
                    y += 1
                }
            }
            this.repeated = Array[Image](Image.createRGBImage(pixels, width, height, true))
        }
        return this.repeated(0)
    }

    def tile(graphics : Graphics, x : Int, y : Int, w : Int, h : Int, offsetX : Int, offsetY : Int, opacity : Int) : Unit = {
        if (opacity <= 0) {
            return
        }
        val repeat : Boolean = (((((!this.suppliedFrame && (opacity >= 255)) && (this.width > 0)) && (this.height > 0)) && (this.width <= 128)) && (this.height <= 128)) && ((w.toLong * h) > (256L * 256))
        val tile : Image = (if (this.suppliedFrame) this.source else (if (repeat) this.repeatedTile() else this.tileImage(opacity)))
        val tileWidth : Int = tile.getWidth()
        val tileHeight : Int = tile.getHeight()
        val left : Int = Math.max(x, graphics.getClipX())
        val top : Int = Math.max(y, graphics.getClipY())
        val right : Int = Math.min(x + w, graphics.getClipX() + graphics.getClipWidth())
        val bottom : Int = Math.min(y + h, graphics.getClipY() + graphics.getClipHeight())

        {
            var row : Int = top
            while (row < bottom) {
                val sy : Int = Math.floorMod((row - y) + offsetY, tileHeight)
                val rows : Int = Math.min(tileHeight - sy, bottom - row)

                {
                    var col : Int = left
                    while (col < right) {
                        val sx : Int = Math.floorMod((col - x) + offsetX, tileWidth)
                        val columns : Int = Math.min(tileWidth - sx, right - col)
                        if (this.suppliedFrame) {
                            graphics.drawRGB(this.original, (sy * tileWidth) + sx, tileWidth, col, row, columns, rows, true)
                        } else {
                            graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP)
                        }
                        col += columns
                    }
                }
                row += rows
            }
        }
    }

    def region(graphics : Graphics, x : Int, y : Int, maskX : Int, maskY : Int, maskWidth : Int, maskHeight : Int) : Unit = {
        val left : Int = Math.max(x, maskX)
        val top : Int = Math.max(y, maskY)
        val right : Int = Math.min(x + this.width, maskX + maskWidth)
        val bottom : Int = Math.min(y + this.height, maskY + maskHeight)
        if ((left < right) && (top < bottom)) {
            graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP)
        }
    }

    def draw(graphics : Graphics, x : Int, y : Int, angle : Int, w : Int, h : Int) : Unit = {
        this.draw(graphics, x, y, angle, w, h, 0xffffffff)
    }

    def draw(graphics : Graphics, x : Int, y : Int, angle : Int, w : Int, h : Int, tint : Int) : Unit = this.synchronized {
        if ((w <= 0) || (h <= 0)) {
            return
        }
        val heading : Int = Math.floorMod(angle, 360)
        if ((((this.suppliedFrame && (heading == 0)) && (w == this.width)) && (h == this.height)) && (tint == 0xffffffff)) {
            graphics.drawRGB(this.original, 0, w, x, y, w, h, true)
            return
        }
        if (!this.suppliedFrame && (((((tint == 0xffffffff) && (heading == 0)) && (w == this.width)) && (h == this.height)) || ((w.toLong * h) > 1048576))) {
            val left : Int = Math.max(x, graphics.getClipX())
            val top : Int = Math.max(y, graphics.getClipY())
            val right : Int = Math.min(x + this.width, graphics.getClipX() + graphics.getClipWidth())
            val bottom : Int = Math.min(y + this.height, graphics.getClipY() + graphics.getClipHeight())
            if ((left < right) && (top < bottom)) {
                graphics.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP)
            }
            return
        }
        val columns : Int = (if (heading == 0) w else Math.ceil(Math.hypot(w, h)).toInt)
        val rows : Int = (if (heading == 0) h else columns)
        val drawX : Int = x + ((w - columns) / 2)
        val drawY : Int = y + ((h - rows) / 2)
        if (((((drawX + columns) <= graphics.getClipX()) || ((drawY + rows) <= graphics.getClipY())) || (drawX >= (graphics.getClipX() + graphics.getClipWidth()))) || (drawY >= (graphics.getClipY() + graphics.getClipHeight()))) {
            return
        }
        if (this.original.length == 0) {
            this.original = new Array[Int](this.width * this.height)
            this.source.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height)
        }
        if (this.rotated.length != (columns * rows)) {
            this.rotated = new Array[Int](columns * rows)
        }
        if ((((this.lastAngle != heading) || (this.lastWidth != w)) || (this.lastHeight != h)) || (this.lastTint != tint)) {
            val cos : Double = Math.cos(Math.toRadians(heading))
            val sin : Double = Math.sin(Math.toRadians(heading))

            {
                var row : Int = 0
                while (row < rows) {
                    val dy : Double = (row + 0.5) - (rows * 0.5)

                    {
                        var col : Int = 0
                        while (col < columns) {
                            val dx : Double = (col + 0.5) - (columns * 0.5)
                            val sx : Int = Math.floor((this.width * 0.5) + ((((cos * dx) + (sin * dy)) * this.width) / w)).toInt
                            val sy : Int = Math.floor((this.height * 0.5) + ((((-sin * dx) + (cos * dy)) * this.height) / h)).toInt
                            this.rotated((row * columns) + col) = (if ((((sx < 0) || (sy < 0)) || (sx >= this.width)) || (sy >= this.height)) 0 else GDWorldImage.tint(this.original((sy * this.width) + sx), tint))
                            col += 1
                        }
                    }
                    row += 1
                }
            }
            this.lastWidth = w
            this.lastHeight = h
            this.lastAngle = heading
            this.lastTint = tint
        }
        graphics.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true)
    }

}

object GDWorldImage {
    class Source {

        def load(resource : String) : Image = {
            return Image.createImage("/" + resource)
        }

    }

    private var loader : Source = new Source()

    def install(loader : Source) : Unit = {
        GDWorldImage.loader = loader
    }

    def load(resource : String) : Image = {
        return GDWorldImage.loader.load(resource)
    }

    private def panelCoordinate(position : Int, span : Int, sourceSpan : Int, start : Int, end : Int, tiled : Boolean) : Int = {
        val first : Int = Math.max(0, Math.min(start, Math.min(sourceSpan, span)))
        val last : Int = Math.max(0, Math.min(end, Math.min(sourceSpan, span) - first))
        if (position < first) {
            return position
        }
        if (position >= (span - last)) {
            return sourceSpan - (span - position)
        }
        val center : Int = (sourceSpan - first) - last
        if (center <= 0) {
            return Math.min(first, sourceSpan - 1)
        }
        return first + ((if (tiled) (position - first) % center else ((position - first) * center) / ((span - first) - last)))
    }

    private def tint(pixel : Int, tint : Int) : Int = {
        if (tint == 0xffffffff) {
            return pixel
        }
        val alpha : Int = ((pixel >>> 24) * (tint >>> 24)) / 255
        val red : Int = (((pixel >> 16) & 255) * ((tint >> 16) & 255)) / 255
        val green : Int = (((pixel >> 8) & 255) * ((tint >> 8) & 255)) / 255
        val blue : Int = ((pixel & 255) * (tint & 255)) / 255
        return (((alpha << 24) | (red << 16)) | (green << 8)) | blue
    }

}


