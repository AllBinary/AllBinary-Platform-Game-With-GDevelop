/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.ArrayList
import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.util.BasicArrayList

/** Projects live layer positions into a fixed map or a player-relative radar. */
final class GDMinimap {
    import _root_.org.allbinary.game.layer.GDMinimap.{NONE as _, *}
    def NONE : GDMinimap = _root_.org.allbinary.game.layer.GDMinimap.NONE

    private val dots : ArrayList[Array[Int]] = new ArrayList()

    private var pixels : Array[Int] = new Array[Int](0)

    private var used : Int = scala.compiletime.uninitialized

    private var count : Int = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var shiftX : Int = scala.compiletime.uninitialized

    private var shiftY : Int = scala.compiletime.uninitialized

    private var follow : Boolean = scala.compiletime.uninitialized

    private var round : Boolean = scala.compiletime.uninitialized

    private var rotate : Boolean = scala.compiletime.uninitialized

    private var sweep : Double = scala.compiletime.uninitialized

    private var speed : Double = scala.compiletime.uninitialized

    private var focusX : Double = scala.compiletime.uninitialized

    private var focusY : Double = scala.compiletime.uninitialized

    private var angle : Double = scala.compiletime.uninitialized

    private var radiusX : Double = scala.compiletime.uninitialized

    private var radiusY : Double = scala.compiletime.uninitialized

    private var scaleX : Double = scala.compiletime.uninitialized

    private var scaleY : Double = scala.compiletime.uninitialized

    def begin(map : GDGameLayer, follow : Boolean, round : Boolean, rotate : Boolean, padding : Double, range : Double, speed : Double, left : Double, top : Double, areaWidth : Double, areaHeight : Double, shiftX : Int, shiftY : Int, elapsed : Long) : Unit = {
        this.used = 0
        this.width = map.gdObject.width
        this.height = map.gdObject.height
        this.shiftX = shiftX
        this.shiftY = shiftY
        this.follow = follow
        this.round = round
        this.rotate = rotate
        this.speed = speed
        this.sweep = (this.sweep + ((elapsed * speed) * 0.001)) % 360
        this.focusX = left + (areaWidth / 2)
        this.focusY = top + (areaHeight / 2)
        this.angle = 0
        this.radiusX = Math.max(1, (this.width / 2.0) - padding)
        this.radiusY = Math.max(1, (this.height / 2.0) - padding)
        this.scaleX = this.radiusX / Math.max(1, (if (follow) range else areaWidth / 2))
        this.scaleY = this.radiusY / Math.max(1, (if (follow) range else areaHeight / 2))
    }

    def focus(candidates : BasicArrayList) : Unit = {
        if (!this.follow || (candidates.size() == 0)) {
            return
        }
        val target : GDGameLayer = candidates.get(0).asInstanceOf[GDGameLayer]
        this.focusX = (target.gdObject.CenterX() + this.shiftX) - target.viewOriginX
        this.focusY = (target.gdObject.CenterY() + this.shiftY) - target.viewOriginY
        if (this.rotate) {
            this.angle = -target.gdObject.Angle()
        }
    }

    def mark(layers : BasicArrayList, color : String, shape : String, size : Double, edge : Boolean, rotateMarker : Boolean) : Unit = {
        val rgb : Int = GDRichText.rgb(color)
        val cos : Double = Math.cos(Math.toRadians(this.angle))
        val sin : Double = Math.sin(Math.toRadians(this.angle))

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N83447 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                    if (layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N83447)
                    }
                    val dx : Double = ((layer.gdObject.CenterX() + this.shiftX) - layer.viewOriginX) - this.focusX
                    val dy : Double = ((layer.gdObject.CenterY() + this.shiftY) - layer.viewOriginY) - this.focusY
                    var x : Double = ((dx * cos) - (dy * sin)) * this.scaleX
                    var y : Double = ((dy * cos) + (dx * sin)) * this.scaleY
                    val distance : Double = (if (this.round) Math.hypot(x / this.radiusX, y / this.radiusY) else Math.max(Math.abs(x / this.radiusX), Math.abs(y / this.radiusY)))
                    if (distance > 1) {
                        if (!edge) {
                            scala.util.boundary.break()(using continue_N83447)
                        }
                        x /= distance
                        y /= distance
                    }
                    if (this.used == this.dots.size()) {
                        this.dots.add(new Array[Int](6))
                    }
                    val dot : Array[Int] = this.dots.get({ val value_N84403 = this.used; this.used += 1; value_N84403 })
                    dot(0) = Math.round(x).toInt
                    dot(1) = Math.round(y).toInt
                    dot(2) = rgb
                    dot(3) = Math.max(1, Math.round(size / 2).toInt)
                    dot(4) = (if ("Square".equals(shape)) 4 else (if ("Triangle".equals(shape)) 3 else (if ("Star".equals(shape)) 10 else (if ("Diamond".equals(shape)) 8 else 0))))
                    dot(5) = this.angle.toInt + ((if (rotateMarker) layer.gdObject.Angle() else 0))
                }
                i += 1
            }
        }
    }

    def finish() : Unit = {
        this.count = this.used
    }

    private def line(x1 : Int, y1 : Int, x2 : Int, y2 : Int, rgb : Int) : Unit = {
        val length : Int = Math.max(1, Math.max(Math.abs(x2 - x1), Math.abs(y2 - y1)))

        {
            var i : Int = 0
            while (i <= length) {
                val x : Int = x1 + Math.round(((x2 - x1) * i.toFloat) / length)
                val y : Int = y1 + Math.round(((y2 - y1) * i.toFloat) / length)
                if ((((x >= 0) && (x < this.width)) && (y >= 0)) && (y < this.height)) {
                    this.pixels((y * this.width) + x) = 0xff000000 | rgb
                }
                i += 1
            }
        }
    }

    def paint(graphics : Graphics, left : Int, top : Int) : Unit = {
        if ((this.width <= 0) || (this.height <= 0)) {
            return
        }
        if (this.pixels.length != (this.width * this.height)) {
            this.pixels = new Array[Int](this.width * this.height)
        } else {
            Arrays.fill(this.pixels, 0)
        }
        val cx : Int = this.width / 2
        val cy : Int = this.height / 2
        if (this.speed != 0) {
            this.line(cx, cy, cx + (this.radiusX * Math.cos(Math.toRadians(this.sweep))).toInt, cy + (this.radiusY * Math.sin(Math.toRadians(this.sweep))).toInt, 0x55bb99)
        }

        {
            var i : Int = 0
            while (i < this.count) {
                val dot : Array[Int] = this.dots.get(i)
                val x : Int = cx + dot(0)
                val y : Int = cy + dot(1)
                val r : Int = dot(3)
                if ((dot(4) == 0) || (dot(4) == 4)) {

                    {
                        var row : Int = -r
                        while (row <= r) {
                            val extent : Int = (if (dot(4) == 4) r else Math.sqrt((r * r) - (row * row)).toInt)
                            this.line(x - extent, y + row, x + extent, y + row, dot(2))
                            row += 1
                        }
                    }
                } else {
                    val sides : Int = (if (dot(4) == 8) 4 else dot(4))
                    var previousX : Int = x
                    var previousY : Int = y

                    {
                        var point : Int = 0
                        while (point <= sides) {
                            val angle : Double = Math.toRadians(dot(5) + ((point * 360.0) / sides))
                            val radius : Int = (if ((sides == 10) && ((point % 2) == 1)) r / 2 else r)
                            val nextX : Int = x + Math.round(radius * Math.cos(angle)).toInt
                            val nextY : Int = y + Math.round(radius * Math.sin(angle)).toInt
                            if (point > 0) {
                                this.line(previousX, previousY, nextX, nextY, dot(2))
                            }
                            previousX = nextX
                            previousY = nextY
                            point += 1
                        }
                    }
                }
                i += 1
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true)
    }

}

object GDMinimap {
    val NONE : GDMinimap = new GDMinimap()

}


