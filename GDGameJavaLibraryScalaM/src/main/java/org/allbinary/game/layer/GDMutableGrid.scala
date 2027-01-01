/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Image

/** One editable square-tile layer, with shared visual and platform state. */
final class GDMutableGrid private() {
    import _root_.org.allbinary.game.layer.GDMutableGrid.{EMPTY as _, *}
    def EMPTY : GDMutableGrid = _root_.org.allbinary.game.layer.GDMutableGrid.EMPTY

    private var columns : Int = scala.compiletime.uninitialized

    private var rows : Int = scala.compiletime.uninitialized

    private var size : Int = scala.compiletime.uninitialized

    private var stride : Int = scala.compiletime.uninitialized

    private var ids : Array[Int] = new Array[Int](0)

    private var source : Array[Int] = new Array[Int](0)

    private var picture : Array[Int] = new Array[Int](0)

    private var solid : Array[Boolean] = new Array[Boolean](0)

    var bounds : Array[Int] = new Array[Int](0)

    def this(map : GDGameLayer, resource : String, columns : Int, rows : Int, size : Int, cells : String, collision : String) = {
        this()
        this.columns = columns
        this.rows = rows
        this.size = size
        val image : Image = GDWorldImage.load(resource)
        this.stride = image.getWidth()
        this.source = new Array[Int](this.stride * image.getHeight())
        image.getRGB(this.source, 0, this.stride, 0, 0, this.stride, image.getHeight())
        this.solid = new Array[Boolean]((this.stride / size) * (image.getHeight() / size))

        {
            val array_N82684 = collision.split(",")
            var index_N82684 : Int = 0
            while (index_N82684 < array_N82684.length) {
                val token : String = array_N82684(index_N82684)
                index_N82684 += 1
                if (!token.trim().isEmpty()) {
                    this.solid(Integer.parseInt(token.trim())) = true
                }
            }
        }
        this.picture = new Array[Int](((columns * rows) * size) * size)
        val tokens : Array[String] = cells.split(",")
        if (tokens.length != (columns * rows)) {
            throw new IllegalArgumentException("Bad grid length")
        }
        this.ids = new Array[Int](tokens.length)

        {
            var i : Int = 0
            while (i < this.ids.length) {
                this.ids(i) = Integer.parseInt(tokens(i))
                this.copyCell(i)
                i += 1
            }
        }
        this.rebuild(map)
    }

    private def copyCell(at : Int) : Unit = {
        val id : Int = this.ids(at)
        val across : Int = this.stride / this.size
        val from : Int = (((id / across) * this.stride) + (id % across)) * this.size
        val width : Int = this.columns * this.size
        val to : Int = (((at / this.columns) * width) + (at % this.columns)) * this.size

        {
            var y : Int = 0
            while (y < this.size) {
                if (id < 0) {
                    Arrays.fill(this.picture, to + (y * width), (to + (y * width)) + this.size, Integer.valueOf(0))
                } else {
                    System.arraycopy(this.source, from + (y * this.stride), this.picture, to + (y * width), this.size)
                }
                y += 1
            }
        }
    }

    private def rebuild(map : GDGameLayer) : Unit = {
        map.worldImage(0).setFrame(this.picture)
        val rectangles : Array[Int] = new Array[Int](this.ids.length * 4)
        var used : Int = 0

        {
            var i : Int = 0
            while (i < this.ids.length) {
                scala.util.boundary { (continue_N84482 : scala.util.boundary.Label[Unit]) ?=>
                    val id : Int = this.ids(i)
                    if ((id < 0) || !this.solid(id)) {
                        scala.util.boundary.break()(using continue_N84482)
                    }
                    val x : Int = i % this.columns
                    val y : Int = i / this.columns
                    val left : Int = (x * map.gdObject.width) / this.columns
                    val top : Int = (y * map.gdObject.height) / this.rows
                    rectangles({ val value_N84891 = used; used += 1; value_N84891 }) = left
                    rectangles({ val value_N84933 = used; used += 1; value_N84933 }) = top
                    rectangles({ val value_N84975 = used; used += 1; value_N84975 }) = (((x + 1) * map.gdObject.width) / this.columns) - left
                    rectangles({ val value_N85088 = used; used += 1; value_N85088 }) = (((y + 1) * map.gdObject.height) / this.rows) - top
                }
                i += 1
            }
        }
        this.bounds = Arrays.copyOf(rectangles, used)
        map.tileSurfaces = Arrays.copyOf(this.bounds, this.bounds.length)

        {
            var r : Int = 0
            while (r < used) {
                map.tileSurfaces(r + 2) += map.tileSurfaces(r)
                map.tileSurfaces(r + 3) += map.tileSurfaces(r + 1)
                r += 4
            }
        }
    }

    def at(map : GDGameLayer, cursor : GDGameLayer) : Int = {
        val x : Int = cursor.gdObject.CenterX() - map.gdObject.X()
        val y : Int = cursor.gdObject.CenterY() - map.gdObject.Y()
        if ((((x < 0) || (y < 0)) || (x >= map.gdObject.width)) || (y >= map.gdObject.height)) {
            return -1
        }
        return (((y * this.rows) / map.gdObject.height) * this.columns) + ((x * this.columns) / map.gdObject.width)
    }

    def id(cell : Int) : Int = {
        return (if ((cell < 0) || (cell >= this.ids.length)) -1 else this.ids(cell))
    }

    def set(map : GDGameLayer, cell : Int, value : Int) : Unit = {
        if (((((cell < 0) || (cell >= this.ids.length)) || (value < -1)) || (value >= this.solid.length)) || (this.ids(cell) == value)) {
            return
        }
        this.ids(cell) = value
        this.copyCell(cell)
        this.rebuild(map)
    }

    def snap(map : GDGameLayer, cursor : GDGameLayer, cell : Int) : Unit = {
        if (cell < 0) {
            return
        }
        val x : Int = map.gdObject.X() + ((((2 * (cell % this.columns)) + 1) * map.gdObject.width) / (2 * this.columns))
        val y : Int = map.gdObject.Y() + ((((2 * (cell / this.columns)) + 1) * map.gdObject.height) / (2 * this.rows))
        cursor.setPosition(x - (cursor.gdObject.width / 2), y - (cursor.gdObject.height / 2), cursor.getZP())
        cursor.updateGDObject(0)
    }

}

object GDMutableGrid {
    val EMPTY : GDMutableGrid = new GDMutableGrid()

}


