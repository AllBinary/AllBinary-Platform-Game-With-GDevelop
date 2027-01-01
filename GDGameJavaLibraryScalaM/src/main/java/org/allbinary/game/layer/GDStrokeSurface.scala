/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics

/** Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. */
final class GDStrokeSurface(param_width : Int, param_height : Int) {
    import _root_.org.allbinary.game.layer.GDStrokeSurface.{EMPTY as _, *}
    def EMPTY : GDStrokeSurface = _root_.org.allbinary.game.layer.GDStrokeSurface.EMPTY

    private var stride : Int = scala.compiletime.uninitialized

    private var rows : Int = scala.compiletime.uninitialized

    private var pixels : Array[Int] = scala.compiletime.uninitialized

    private var left_GDStrokeSurface : Int = scala.compiletime.uninitialized

    private var top_GDStrokeSurface : Int = scala.compiletime.uninitialized

    private var right : Int = scala.compiletime.uninitialized

    private var bottom : Int = scala.compiletime.uninitialized

    private var color : Int = 0xff000000

    //Constructor
    {
        val width : Int = param_width
        val height : Int = param_height
        this.stride = width
        this.rows = height
        this.pixels = new Array[Int](width * height)
        this.left_GDStrokeSurface = width
        this.top_GDStrokeSurface = height
    }

    def width() : Int = {
        return Math.max(0, this.right - this.left_GDStrokeSurface)
    }

    def height() : Int = {
        return Math.max(0, this.bottom - this.top_GDStrokeSurface)
    }

    def left() : Int = {
        return this.left_GDStrokeSurface
    }

    def top() : Int = {
        return this.top_GDStrokeSurface
    }

    def setColor(rgb : Int) : Unit = {
        if (this ne GDStrokeSurface.EMPTY) {
            this.color = 0xff000000 | rgb
        }
    }

    def clear() : Unit = {
        if (this.width() == 0) {
            return
        }

        {
            var y : Int = this.top_GDStrokeSurface
            while (y < this.bottom) {
                Arrays.fill(this.pixels, (y * this.stride) + this.left_GDStrokeSurface, (y * this.stride) + this.right, Integer.valueOf(0))
                y += 1
            }
        }
        this.left_GDStrokeSurface = this.stride
        this.right = 0
        this.top_GDStrokeSurface = this.rows
        this.bottom = 0
    }

    def stroke(x1 : Double, y1 : Double, x2 : Double, y2 : Double, diameter : Double) : Unit = {
        if ((diameter <= 0) || (this eq GDStrokeSurface.EMPTY)) {
            return
        }
        val radius : Double = Math.max(0.5, diameter / 2)
        val minX : Int = Math.max(0, Math.floor(Math.min(x1, x2) - radius).toInt)
        val minY : Int = Math.max(0, Math.floor(Math.min(y1, y2) - radius).toInt)
        val maxX : Int = Math.min(this.stride - 1, Math.ceil(Math.max(x1, x2) + radius).toInt)
        val maxY : Int = Math.min(this.rows - 1, Math.ceil(Math.max(y1, y2) + radius).toInt)
        val dx : Double = x2 - x1
        val dy : Double = y2 - y1
        val squared : Double = (dx * dx) + (dy * dy)

        {
            var y : Int = minY
            while (y <= maxY) {

                {
                    var x : Int = minX
                    while (x <= maxX) {
                        val t : Double = (if (squared == 0) 0 else Math.max(0, Math.min(1, (((x - x1) * dx) + ((y - y1) * dy)) / squared)))
                        val rx : Double = (x - x1) - (t * dx)
                        val ry : Double = (y - y1) - (t * dy)
                        if (((rx * rx) + (ry * ry)) <= (radius * radius)) {
                            this.pixels((y * this.stride) + x) = this.color
                            this.left_GDStrokeSurface = Math.min(this.left_GDStrokeSurface, x)
                            this.top_GDStrokeSurface = Math.min(this.top_GDStrokeSurface, y)
                            this.right = Math.max(this.right, x + 1)
                            this.bottom = Math.max(this.bottom, y + 1)
                        }
                        x += 1
                    }
                }
                y += 1
            }
        }
    }

    def pixel(x : Int, y : Int) : Int = {
        if ((((x < this.left_GDStrokeSurface) || (x >= this.right)) || (y < this.top_GDStrokeSurface)) || (y >= this.bottom)) {
            return 0
        }
        return this.pixels((y * this.stride) + x)
    }

    def snapshot() : GDStrokeSurface = {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY
        }
        val image : GDStrokeSurface = new GDStrokeSurface(this.width(), this.height())
        image.left_GDStrokeSurface = 0
        image.top_GDStrokeSurface = 0
        image.right = image.stride
        image.bottom = image.rows

        {
            var row : Int = 0
            while (row < image.rows) {
                System.arraycopy(this.pixels, ((row + this.top_GDStrokeSurface) * this.stride) + this.left_GDStrokeSurface, image.pixels, row * image.stride, image.stride)
                row += 1
            }
        }
        return image
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        if ((this.width() > 0) && (this.height() > 0)) {
            graphics.drawRGB(this.pixels, (this.top_GDStrokeSurface * this.stride) + this.left_GDStrokeSurface, this.stride, x + this.left_GDStrokeSurface, y + this.top_GDStrokeSurface, this.width(), this.height(), true)
        }
    }

}

object GDStrokeSurface {
    val EMPTY : GDStrokeSurface = new GDStrokeSurface(0, 0)

}


