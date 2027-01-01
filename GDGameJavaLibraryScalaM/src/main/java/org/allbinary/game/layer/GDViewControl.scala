/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics

/** Screen controls and outline for a primitive drawing object. */
final class GDViewControl {
    import _root_.org.allbinary.game.layer.GDViewControl.{EMPTY as _, *}
    def EMPTY : GDViewControl = _root_.org.allbinary.game.layer.GDViewControl.EMPTY

    private var width : Int = scala.compiletime.uninitialized

    private var size : Int = scala.compiletime.uninitialized

    private var color : Int = scala.compiletime.uninitialized

    private var trackHeight : Int = scala.compiletime.uninitialized

    private var low : Double = scala.compiletime.uninitialized

    private var high : Double = scala.compiletime.uninitialized

    private var spacing : Double = scala.compiletime.uninitialized

    private var value_GDViewControl : Double = scala.compiletime.uninitialized

    private var checkbox_GDViewControl : Boolean = scala.compiletime.uninitialized

    private var checked_GDViewControl : Boolean = scala.compiletime.uninitialized

    private var readOnly : Boolean = scala.compiletime.uninitialized

    private var topAligned : Boolean = scala.compiletime.uninitialized

    private var border : Boolean = scala.compiletime.uninitialized

    private var left : Int = scala.compiletime.uninitialized

    private var top : Int = scala.compiletime.uninitialized

    private var right : Int = scala.compiletime.uninitialized

    private var bottom : Int = scala.compiletime.uninitialized

    var outline : Int = scala.compiletime.uninitialized

    var thickness : Int = 1

    private var drawBorder : Boolean = scala.compiletime.uninitialized

    private var pixels : Array[Int] = new Array[Int](0)

    private var lineColor : Int = scala.compiletime.uninitialized

    private var filledWidth : Int = -1

    def meter(width : Int, height : Int, maximum : Double, value : Double) : Unit = {
        if (((((width < 1) || (height < 1)) || (width > 4096)) || (height > 4096)) || ((width * height) > 4194304)) {
            throw new IllegalArgumentException("Invalid continuous bar dimensions")
        }
        this.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value)
        this.readOnly = true
        this.topAligned = true
    }

    def maximum() : Double = {
        return this.high
    }

    def isMeter() : Boolean = {
        return this.topAligned
    }

    def parseColor(tint : String) : Int = {
        return GDRichText.rgb(tint.replace(" ", ""))
    }

    def slider(length : Int, height : Int, thumb : Int, tint : Int, minimum : Double, maximum : Double, interval : Double, initial : Double) : Unit = {
        this.width = Math.max(1, length)
        this.trackHeight = Math.max(1, height)
        this.size = Math.max(1, thumb)
        this.color = tint
        this.low = minimum
        this.high = maximum
        this.spacing = interval
        this.setValue(initial)
    }

    def checkbox(side : Int, tint : Int, initial : Boolean) : Unit = {
        this.checkbox_GDViewControl = true
        this.color = tint
        this.size = side
        this.checked_GDViewControl = initial
    }

    def setChecked(value : Boolean) : Unit = {
        this.checked_GDViewControl = value
    }

    def setReadOnly(readOnly : Boolean) : Unit = {
        this.readOnly = readOnly
    }

    def checked() : Boolean = {
        return this.checked_GDViewControl
    }

    def setValue(next : Double) : Unit = {
        this.value_GDViewControl = Math.min(this.high, Math.max(this.low, next))
    }

    def setMaximum(maximum : Double) : Unit = {
        this.high = Math.max(this.low, maximum)
        this.setValue(this.value_GDViewControl)
    }

    def value() : Double = {
        return this.value_GDViewControl
    }

    def contains(x : Int, y : Int) : Boolean = {
        if (this.readOnly) {
            return false
        }
        if (this.checkbox_GDViewControl) {
            return (((x >= 0) && (y >= 0)) && (x < this.size)) && (y < this.size)
        }
        return ((!this.border && (x >= (-this.size / 2))) && (x <= (this.width + (this.size / 2)))) && (Math.abs(y) <= this.size)
    }

    def input(x : Int, press : Boolean) : Unit = {
        if (this.readOnly) {
            return
        }
        if (this.checkbox_GDViewControl) {
            if (press) {
                this.checked_GDViewControl = !this.checked_GDViewControl
            }
            return
        }
        val offset : Double = (x * (this.high - this.low)) / this.width
        if (this.spacing > 0) {
            val ticks : Long = Math.round(offset / this.spacing)
            val inverse : Double = 1.0 / this.spacing
            // Divide by whole ticks per unit to avoid displaying 3.9000000000000004.
            this.setValue(this.low + ((if (inverse == Math.rint(inverse)) ticks / inverse else ticks * this.spacing)))
        } else {
            this.setValue(this.low + offset)
        }
    }

    def rectangle(x1 : Int, y1 : Int, x2 : Int, y2 : Int, tint : Int) : Unit = {
        this.border = true
        this.drawBorder = true
        this.left = x1
        this.top = y1
        this.right = x2
        this.bottom = y2
        this.color = tint
    }

    def beginFrame() : Unit = {
        this.drawBorder = false
    }

    private def paintMeter(graphics : Graphics, x : Int, y : Int) : Unit = {
        val filled : Int = (if (this.high > this.low) Math.round((this.width * (this.value_GDViewControl - this.low)) / (this.high - this.low)).toInt else 0)
        val length : Int = this.width * this.trackHeight
        if (((length != this.pixels.length) || (filled != this.filledWidth)) || (this.lineColor != this.color)) {
            if (this.pixels.length != length) {
                this.pixels = new Array[Int](length)
            }
            this.lineColor = this.color
            this.filledWidth = filled
            val paint : Int = 0xff000000 | this.color

            {
                var column : Int = 0
                while (column < this.width) {
                    this.pixels(column) = (if (column < filled) paint else 0x609ba9b8)
                    column += 1
                }
            }

            {
                var offset : Int = this.width
                while (offset < length) {
                    System.arraycopy(this.pixels, 0, this.pixels, offset, this.width)
                    offset += this.width
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, (if (this.topAligned) y else y - (this.trackHeight / 2)), this.width, this.trackHeight, true)
    }

    private def edge(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Unit = {
        val left : Int = Math.max(x, graphics.getClipX())
        val top : Int = Math.max(y, graphics.getClipY())
        val right : Int = Math.min(x + width, graphics.getClipX() + graphics.getClipWidth())
        val bottom : Int = Math.min(y + height, graphics.getClipY() + graphics.getClipHeight())
        if ((left >= right) || (top >= bottom)) {
            return
        }
        val length : Int = (right - left) * (bottom - top)
        if ((length > this.pixels.length) || (this.lineColor != this.color)) {
            this.pixels = new Array[Int](length)
            this.lineColor = this.color
            Arrays.fill(this.pixels, 0xff000000 | this.color)
        }
        graphics.drawRGB(this.pixels, 0, right - left, left, top, right - left, bottom - top, true)
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        if (this.border) {
            if (this.drawBorder) {
                val width : Int = this.right - this.left
                val height : Int = this.bottom - this.top
                this.edge(graphics, x + this.left, y + this.top, width, this.thickness)
                this.edge(graphics, x + this.left, (y + this.bottom) - this.thickness, width, this.thickness)
                this.edge(graphics, x + this.left, y + this.top, this.thickness, height)
                this.edge(graphics, (x + this.right) - this.thickness, y + this.top, this.thickness, height)
            }
            return
        }
        if ((this.readOnly && !this.checkbox_GDViewControl) && (this.topAligned || (this.trackHeight >= this.size))) {
            this.paintMeter(graphics, x, y)
            return
        }
        val radius : Int = this.size / 2
        val width : Int = (if (this.checkbox_GDViewControl) this.size else this.width + this.size)
        if ((width <= 0) || (this.size <= 0)) {
            return
        }
        if (this.pixels.length != (width * this.size)) {
            this.pixels = new Array[Int](width * this.size)
        }
        val thumb : Int = radius + ((if (this.high > this.low) Math.round((this.width * (this.value_GDViewControl - this.low)) / (this.high - this.low)).toInt else 0))
        val ink : Int = 0xff000000 | this.color

        {
            var row : Int = 0
            while (row < this.size) {

                {
                    var column : Int = 0
                    while (column < width) {
                        var pixel : Int = 0
                        if (this.checkbox_GDViewControl) {
                            val edge : Boolean = (((row < 2) || (column < 2)) || (row >= (this.size - 2))) || (column >= (this.size - 2))
                            val tick : Boolean = ((Math.abs((row + Math.abs(column - (this.size / 3))) - ((this.size * 2) / 3)) <= 1) && (column >= (this.size / 6))) && (column < ((this.size * 5) / 6))
                            pixel = (if (edge || (this.checked_GDViewControl && !tick)) ink else 0xffffffff)
                        } else {
                            val dx : Int = column - thumb
                            val dy : Int = row - radius
                            if (((dx * dx) + (dy * dy)) <= (radius * radius)) {
                                pixel = ink
                            } else if ((((column >= radius) && (column < (width - radius))) && (row >= (radius - (this.trackHeight / 2)))) && (row < ((radius - (this.trackHeight / 2)) + this.trackHeight))) {
                                pixel = (if (column < thumb) ink else 0xff9ba9b8)
                            }
                        }
                        this.pixels((row * width) + column) = pixel
                        column += 1
                    }
                }
                row += 1
            }
        }
        graphics.drawRGB(this.pixels, 0, width, (if (this.checkbox_GDViewControl) x else x - radius), (if (this.checkbox_GDViewControl) y else y - radius), width, this.size, true)
    }

}

object GDViewControl {
    val EMPTY : GDViewControl = new GDViewControl()

}


