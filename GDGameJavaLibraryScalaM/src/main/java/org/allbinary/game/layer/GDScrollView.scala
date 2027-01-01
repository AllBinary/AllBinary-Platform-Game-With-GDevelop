/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** A vertical ScrollableText surface with a fixed track and a draggable thumb. */
final class GDScrollView private() {
    import _root_.org.allbinary.game.layer.GDScrollView.{EMPTY as _, *}
    def EMPTY : GDScrollView = _root_.org.allbinary.game.layer.GDScrollView.EMPTY

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var track : Int = scala.compiletime.uninitialized

    private var thumb : Int = scala.compiletime.uninitialized

    private var stride : Int = scala.compiletime.uninitialized

    private var limit : Int = scala.compiletime.uninitialized

    private var pixels : Array[Int] = new Array[Int](0)

    private var view : Array[Int] = new Array[Int](0)

    private var pointer : Int = -1

    private var start : Int = scala.compiletime.uninitialized

    private var initial : Int = scala.compiletime.uninitialized

    private var thumbDrag : Boolean = scala.compiletime.uninitialized

    private var page : Boolean = scala.compiletime.uninitialized

    @volatile
    private var offset : Int = scala.compiletime.uninitialized

    def this(asset : String, width : Int, height : Int, track : Int, thumb : Int) = {
        this()
        val atlas : Image = GDWorldImage.load(asset)
        this.width = width
        this.height = height
        this.track = track
        this.thumb = thumb
        this.stride = atlas.getWidth()
        this.limit = atlas.getHeight() - height
        if (((this.limit < 0) || (this.stride < (width + track))) || (thumb > height)) {
            throw new IllegalArgumentException(asset)
        }
        this.pixels = new Array[Int](this.stride * atlas.getHeight())
        this.view = new Array[Int](width * height)
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight())
    }

    def position() : Int = {
        return this.offset
    }

    def range() : Int = {
        return this.limit
    }

    private def thumbY(position : Int) : Int = {
        return (if (this.limit == 0) 0 else Math.round((position.toFloat * (this.height - this.thumb)) / this.limit))
    }

    def drag(id : Int, x : Int, y : Int, currentY : Int, released : Boolean) : Unit = {
        if (((((this.limit == 0) || (x < 0)) || (y < 0)) || (x >= this.width)) || (y >= this.height)) {
            return
        }
        if (this.pointer == -1) {
            this.pointer = id
            this.initial = this.offset
            this.start = y
            this.thumbDrag = (this.track > 0) && (x >= (this.width - this.track))
            val top : Int = this.thumbY(this.offset)
            this.page = this.thumbDrag && ((y < top) || (y >= (top + this.thumb)))
        }
        if (this.pointer != id) {
            return
        }
        if (this.page) {
            if (released) {
                this.offset = (if (currentY < this.thumbY(this.initial)) 0 else this.limit)
            }
        } else {
            val delta : Int = currentY - this.start
            val change : Int = (if (this.thumbDrag) Math.round((delta.toFloat * this.limit) / Math.max(1, this.height - this.thumb)) else -delta)
            this.offset = Math.max(0, Math.min(this.limit, this.initial + change))
        }
        if (released) {
            this.pointer = -1
        }
    }

    def end() : Unit = {
        this.pointer = -1
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {
        val position : Int = this.offset
        val top : Int = this.thumbY(position)
        val textWidth : Int = this.width - this.track

        {
            var row : Int = 0
            while (row < this.height) {
                scala.util.boundary { (continue_N72503 : scala.util.boundary.Label[Unit]) ?=>
                    val dest : Int = row * this.width
                    System.arraycopy(this.pixels, (position + row) * this.stride, this.view, dest, textWidth)
                    if (this.track == 0) {
                        scala.util.boundary.break()(using continue_N72503)
                    }
                    System.arraycopy(this.pixels, (row * this.stride) + textWidth, this.view, dest + textWidth, this.track)
                    if ((row >= top) && (row < (top + this.thumb))) {
                        val start : Int = ((row - top) * this.stride) + this.width

                        {
                            var col : Int = 0
                            while (col < this.track) {
                                val color : Int = this.pixels(start + col)
                                if ((color >>> 24) > 127) {
                                    this.view((dest + textWidth) + col) = color
                                }
                                col += 1
                            }
                        }
                    }
                }
                row += 1
            }
        }
        graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true)
    }

}

object GDScrollView {
    val EMPTY : GDScrollView = new GDScrollView()

}


