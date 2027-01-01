/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.Image

/** Grid and map buttons use the authored tile order, including snake layouts. */
final class GDLevelSelector private() {
    import _root_.org.allbinary.game.layer.GDLevelSelector.{NONE as _, *}
    def NONE : GDLevelSelector = _root_.org.allbinary.game.layer.GDLevelSelector.NONE

    private var positions : Array[Int] = scala.compiletime.uninitialized

    private var total : Int = scala.compiletime.uninitialized

    private var slots : Int = scala.compiletime.uninitialized

    private var atlas : Array[Image] = scala.compiletime.uninitialized

    private var showStars : Boolean = scala.compiletime.uninitialized

    private var stars : Array[Object] = new Array[Object](0)

    var unlocked : Int = scala.compiletime.uninitialized

    var chosen : Int = scala.compiletime.uninitialized

    var page : Int = scala.compiletime.uninitialized

    //Constructor
    {
        this.positions = new Array[Int](0)
        this.total = 0
        this.slots = 0
        this.atlas = new Array[Image](0)
        this.showStars = false
    }

    def this(resource : String, count : Int, available : Int, showStars : Boolean, positions : Array[Int]) = {
        this()
        this.positions = positions
        this.total = count
        this.unlocked = available
        this.slots = (positions.length / 2) - 3
        this.showStars = showStars
        this.atlas = Array[Image](GDWorldImage.load(resource))
    }

    def setStars(values : Array[Object]) : Unit = {
        this.stars = values
    }

    def goToLevel(level : Int) : Unit = {
        if (this.slots > 0) {
            this.page = Math.max(0, Math.min(level, this.total) - 1) / this.slots
        }
    }

    def click(x : Int, y : Int) : Unit = {

        {
            var i : Int = 0
            while (i < (this.slots + 2)) {
                scala.util.boundary { (continue_N70349 : scala.util.boundary.Label[Unit]) ?=>
                    val dx : Int = x - this.positions(i * 2)
                    val dy : Int = y - this.positions((i * 2) + 1)
                    val size : Int = (if (i < this.slots) 96 else 64)
                    if ((((dx < 0) || (dy < 0)) || (dx >= size)) || (dy >= size)) {
                        scala.util.boundary.break()(using continue_N70349)
                    }
                    if (i == this.slots) {
                        this.page = Math.max(0, this.page - 1)
                    } else if (i > this.slots) {
                        if (((this.page + 1) * this.slots) < this.total) {
                            this.page += 1
                        }
                    } else {
                        val level : Int = ((this.page * this.slots) + i) + 1
                        if ((level <= this.unlocked) && (level <= this.total)) {
                            this.chosen = level
                        }
                    }
                    return
                }
                i += 1
            }
        }
    }

    private def region(graphics : Graphics, index : Int, width : Int, height : Int, x : Int, y : Int) : Unit = {
        graphics.drawRegion(this.atlas(0), (index % 10) * 96, (index / 10) * 96, width, height, 0, x, y, Graphics.TOP | Graphics.LEFT)
    }

    def paint(graphics : Graphics, x : Int, y : Int) : Unit = {

        {
            var i : Int = 0
            scala.util.boundary { (break_N71553 : scala.util.boundary.Label[Unit]) ?=>
                while (i < this.slots) {
                    val level : Int = ((this.page * this.slots) + i) + 1
                    if (level > this.total) {
                        scala.util.boundary.break()(using break_N71553)
                    }
                    val left : Int = x + this.positions(2 * i)
                    val top : Int = y + this.positions((2 * i) + 1)
                    this.region(graphics, (if (level <= this.unlocked) level else 0), 96, 96, left, top)
                    if (this.showStars) {
                        val score : Int = (if ((level <= this.stars.length) && this.stars(level - 1).isInstanceOf[Number]) (this.stars(level - 1).asInstanceOf[Number]).intValue() else 0)
                        this.region(graphics, (this.total + 1) + Math.max(0, Math.min(3, score)), 91, 35, left + 2, top + 98)
                    }
                    i += 1
                }
            }
        }
        if (this.total > this.slots) {
            this.region(graphics, (this.total + 7) + this.page, 96, 40, x + this.positions(this.positions.length - 2), y + this.positions(this.positions.length - 1))

            {
                var i : Int = 0
                while (i < 2) {
                    val offset : Int = 2 * (this.slots + i)
                    this.region(graphics, (this.total + 5) + i, 64, 64, x + this.positions(offset), y + this.positions(offset + 1))
                    i += 1
                }
            }
        }
    }

}

object GDLevelSelector {
    val NONE : GDLevelSelector = new GDLevelSelector()

}


