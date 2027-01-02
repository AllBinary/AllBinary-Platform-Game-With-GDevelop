/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.animation.vector.ARectangleFilledAnimation
import org.allbinary.animation.Animation
import java.util.ArrayList
import java.util.Arrays
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.graphics.color.BasicColor
import org.allbinary.util.CircularIndexUtil
import javax.microedition.lcdui.Graphics
import org.allbinary.logic.communication.log.LogUtil

open class GDPrimitiveDrawing : Animation {
    companion object {
        private fun over(foreground: Int, background: Int): Int {
            val front: Int = foreground ushr 24
            val back: Int = (background ushr 24) * (255 - front) / 255
            if (back == 0) {
                return foreground
            }
            val alpha: Int = front + back
            var result: Int = alpha shl 24
            var shift: Int = 0
            while (shift <= 16) {
                val channel: Int = (((foreground shr shift) and 255) * front + ((background shr shift) and 255) * back) / alpha
                result = result or (channel shl shift)
                shift += 8
            }
            return result
        }

    }

    constructor() : super()

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    @JvmField val animationListArray: Array<BasicArrayList?> = arrayOf<BasicArrayList?>(BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD())

    private val circularIndexUtil: CircularIndexUtil? = CircularIndexUtil.createInstance(this.animationListArray.size)

    @JvmField val colorAnimationInUseList: BasicArrayList = BasicArrayListD()

    @JvmField val colorAnimationCacheList: BasicArrayList = BasicArrayListD()

    @JvmField val aRetangleFilledAnimationInUseList: BasicArrayList = BasicArrayListD()

    @JvmField val aRetangleFilledAnimationCacheList: BasicArrayList = BasicArrayListD()

    @JvmField var animationList: BasicArrayList = this.animationListArray[this.animationListArray.size - 1]!!

    open class Stroke : Animation {
        constructor() : super()

        @JvmField var x1: Int = 0

        @JvmField var y1: Int = 0

        @JvmField var x2: Int = 0

        @JvmField var y2: Int = 0

        @JvmField var size: Int = 0

        @JvmField var fill: Int = 0

        @JvmField var outline: Int = 0

        @JvmField var thickness: Int = 0

        @JvmField var opacity: Int = 0

        @JvmField var circle: Boolean = false

        @JvmField var rectangle: Boolean = false

        @JvmField var outlineAlpha: Int = 0

        private fun paintWithOutline(graphics: Graphics, ax: Int, ay: Int, bx: Int, by: Int) {
            val sizeRadius: Double = if (this.rectangle) 0.0 else if (this.circle) this.size.toDouble() else this.size.toDouble() * 0.5
            val extent: Int = Math.ceil(sizeRadius).toInt() + this.thickness
            val minX: Int = Math.min(ax, bx)
            val minY: Int = Math.min(ay, by)
            val maxX: Int = Math.max(ax, bx)
            val maxY: Int = Math.max(ay, by)
            val left: Int = Math.max(graphics.getClipX(), minX - extent)
            val top: Int = Math.max(graphics.getClipY(), minY - extent)
            val right: Int = Math.min(graphics.getClipX() + graphics.getClipWidth(), maxX + extent + 1)
            val bottom: Int = Math.min(graphics.getClipY() + graphics.getClipHeight(), maxY + extent + 1)
            val width: Int = right - left
            val height: Int = bottom - top
            if (width <= 0 || height <= 0) {
                return
            }
            if (this.pixels!!.size < width * height) {
                this.pixels = IntArray(width * height)
            }
            val inside: Int = if (this.fill < 0) 0 else (this.opacity shl 24) or (this.fill and 16777215)
            val outside: Int = if (this.outline < 0) 0 else (this.outlineAlpha shl 24) or (this.outline and 16777215)
            val dx: Double = (bx - ax).toDouble()
            val dy: Double = (by - ay).toDouble()
            val length: Double = dx * dx + dy * dy
            val edge: Double = sizeRadius + this.thickness.toDouble()
            var index: Int = 0
            var row: Int = top
            while (row < bottom) {
                var col: Int = left
                while (col < right) {
                    if (this.rectangle) {
                        val distance: Int = Math.max(Math.max(minX - col, col - maxX + 1), Math.max(minY - row, row - maxY + 1))
                        this.pixels!![index++] = if (distance <= 0) inside else if (distance <= this.thickness) outside else 0
                    } else {
                        val s: Double = if (length == 0.0) 0.0 else Math.min(1.0, Math.max(0.0, ((col - ax).toDouble() * dx + (row - ay).toDouble() * dy) / length))
                        val x: Double = (col - ax).toDouble() - s * dx
                        val y: Double = (row - ay).toDouble() - s * dy
                        val square: Double = x * x + y * y
                        this.pixels!![index++] = if (square <= sizeRadius * sizeRadius) inside else if (square <= edge * edge) outside else 0
                    }
                    col++
                }
                row++
            }
            graphics.drawRGB(this.pixels!!, 0, width, left, top, width, height, true)
        }

        private var pixels: IntArray? = IntArray(0)

        private fun paintFill(graphics: Graphics, ax: Int, ay: Int, bx: Int, by: Int) {
            if (this.opacity == 0 || this.fill < 0) {
                return
            }
            val radius: Int = if (this.circle) this.size else (this.size + 1) / 2
            val left: Int = Math.max(graphics.getClipX(), Math.min(ax, bx) - radius)
            val top: Int = Math.max(graphics.getClipY(), Math.min(ay, by) - radius)
            val right: Int = Math.min(graphics.getClipX() + graphics.getClipWidth(), Math.max(ax, bx) + radius + 1)
            val bottom: Int = Math.min(graphics.getClipY() + graphics.getClipHeight(), Math.max(ay, by) + radius + 1)
            val width: Int = right - left
            val height: Int = bottom - top
            if (width <= 0 || height <= 0) {
                return
            }
            if (this.pixels!!.size < width * height) {
                this.pixels = IntArray(width * height)
            }
            Arrays.fill(this.pixels, 0, width * height, 0)
            this.raster(this.pixels!!, left, top, width, height, ax - this.x1, ay - this.y1)
            graphics.drawRGB(this.pixels!!, 0, width, left, top, width, height, true)
        }

        internal fun raster(buffer: IntArray, minX: Int, minY: Int, width: Int, height: Int, originX: Int, originY: Int) {
            if (this.opacity == 0 || this.fill < 0) {
                return
            }
            val ax: Int = originX + this.x1
            val ay: Int = originY + this.y1
            val bx: Int = if (this.circle) ax else originX + this.x2
            val by: Int = if (this.circle) ay else originY + this.y2
            val radius: Int = if (this.circle) this.size else (this.size + 1) / 2
            val left: Int = Math.max(minX, Math.min(ax, bx) - radius)
            val top: Int = Math.max(minY, Math.min(ay, by) - radius)
            val right: Int = Math.min(minX + width, Math.max(ax, bx) + radius + 1)
            val bottom: Int = Math.min(minY + height, Math.max(ay, by) + radius + 1)
            val color: Int = (this.opacity shl 24) or (this.fill and 16777215)
            val dx: Double = (bx - ax).toDouble()
            val dy: Double = (by - ay).toDouble()
            val length: Double = dx * dx + dy * dy
            val extent: Double = if (this.circle) this.size.toDouble() else this.size.toDouble() * 0.5
            var row: Int = top
            while (row < bottom) {
                var index: Int = (row - minY) * width + left - minX
                var col: Int = left
                while (col < right) {
                    val t: Double = if (length == 0.0) 0.0 else Math.max(0.0, Math.min(1.0, ((col - ax).toDouble() * dx + (row - ay).toDouble() * dy) / length))
                    val x: Double = (col - ax).toDouble() - t * dx
                    val y: Double = (row - ay).toDouble() - t * dy
                    if (x * x + y * y <= extent * extent) {
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index])
                    }
                    index++
                    col++
                }
                row++
            }
        }

        public override fun paintXY(graphics: Graphics, x: Int, y: Int) {
            val ax: Int = x + this.x1
            val ay: Int = y + this.y1
            if (this.rectangle || this.outlineAlpha < 255) {
                this.paintWithOutline(graphics, ax, ay, if (this.circle) ax else x + this.x2, if (this.circle) ay else y + this.y2)
                return
            }
            if (this.opacity < 255) {
                this.paintFill(graphics, ax, ay, if (this.circle) ax else x + this.x2, if (this.circle) ay else y + this.y2)
            }
            if (this.circle) {
                if (this.fill >= 0 && this.opacity == 255) {
                    graphics.setColor(-16777216 or this.fill)
                    graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360)
                }
                if (this.outline >= 0) {
                    graphics.setColor(-16777216 or this.outline)
                    var i: Int = 0
                    while (i < this.thickness) {
                        val radius: Int = this.size + i
                        graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360)
                        i++
                    }
                }
                return
            }
            val bx: Int = x + this.x2
            val by: Int = y + this.y2
            val horizontal: Boolean = Math.abs(bx - ax) >= Math.abs(by - ay)
            val first: Int = -(this.size / 2)
            var index: Int = -this.thickness
            var first_1 = true
            while (true) {
                if (first_1) {
                    first_1 = false
                } else {
                    index++
                }
                if (!(index < this.size + this.thickness)) {
                    break
                }
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue
                }
                val color: Int = if (index < 0 || index >= this.size) this.outline else this.fill
                if (color < 0) {
                    continue
                }
                graphics.setColor(-16777216 or color)
                val dx: Int = if (horizontal) 0 else first + index
                val dy: Int = if (horizontal) first + index else 0
                graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy)
            }
        }

    }

    private var composite: IntArray? = IntArray(0)

    private fun paintStrokes(graphics: Graphics, list: BasicArrayList, start: Int, x: Int, y: Int): Int {
        var end: Int = start
        var left: Int = java.lang.Integer.MAX_VALUE
        var top: Int = java.lang.Integer.MAX_VALUE
        var right: Int = java.lang.Integer.MIN_VALUE
        var bottom: Int = java.lang.Integer.MIN_VALUE
        while (end < list.size() && list.get(end) is GDPrimitiveDrawing.Stroke) {
            val stroke: GDPrimitiveDrawing.Stroke = list.get(end) as GDPrimitiveDrawing.Stroke
            if (stroke.rectangle || stroke.outlineAlpha < 255 || stroke.opacity == 255 && this.clearBetweenFrames || stroke.thickness > 0 || stroke.fill < 0) {
                break
            }
            val radius: Int = if (stroke.circle) stroke.size else (stroke.size + 1) / 2
            val bx: Int = if (stroke.circle) stroke.x1 else stroke.x2
            val by: Int = if (stroke.circle) stroke.y1 else stroke.y2
            left = Math.min(left, x + Math.min(stroke.x1, bx) - radius)
            right = Math.max(right, x + Math.max(stroke.x1, bx) + radius + 1)
            top = Math.min(top, y + Math.min(stroke.y1, by) - radius)
            bottom = Math.max(bottom, y + Math.max(stroke.y1, by) + radius + 1)
            end++
        }
        if (end <= start + 1) {
            return start
        }
        left = Math.max(left, graphics.getClipX())
        top = Math.max(top, graphics.getClipY())
        right = Math.min(right, graphics.getClipX() + graphics.getClipWidth())
        bottom = Math.min(bottom, graphics.getClipY() + graphics.getClipHeight())
        val width: Int = right - left
        val height: Int = bottom - top
        if (width <= 0 || height <= 0) {
            return end
        }
        if (this.composite!!.size < width * height) {
            this.composite = IntArray(width * height)
        }
        Arrays.fill(this.composite, 0, width * height, 0)
        var i: Int = start
        while (i < end) {
            val stroke_1: GDPrimitiveDrawing.Stroke = list.get(i) as GDPrimitiveDrawing.Stroke
            stroke_1.raster(this.composite!!, left, top, width, height, x, y)
            i++
        }
        graphics.drawRGB(this.composite!!, 0, width, left, top, width, height, true)
        return end
    }

    private var fill: Int = 16777215

    private var outline: Int = 0

    @JvmField var clearBetweenFrames: Boolean = true

    private val strokes: ArrayList<GDPrimitiveDrawing.Stroke?> = ArrayList<GDPrimitiveDrawing.Stroke?>()

    private var strokeIndex: Int = 0

    private var nextStroke: Int = 0

    @JvmField var absolute: Boolean = false

    @JvmField var filled: Boolean = true

    @JvmField var fillOpacity: Int = 255

    @JvmField var outlineSize: Int = 1

    @JvmField var outlineOpacity: Int = 255

    open class Band : Animation {
        private var x: IntArray? = null

        private var upper: IntArray? = null

        private var lower: IntArray? = null

        private var fill: Int = 0

        private var outline: Int = 0

        private var thickness: Int = 0

        constructor(x: IntArray, upper: IntArray, lower: IntArray, painter: GDPrimitiveDrawing) : super() {
            this.x = x
            this.upper = upper
            this.lower = lower
            this.fill = if (painter.filled && painter.fillOpacity > 0) painter.fill else -1
            this.outline = if (painter.outlineOpacity > 0) painter.outline else -1
            this.thickness = painter.outlineSize
        }

        public override fun paintXY(graphics: Graphics, left: Int, top: Int) {
            if (this.fill >= 0) {
                graphics.setColor(-16777216 or this.fill)
                val min: Int = graphics.getClipX() - left
                val max: Int = min + graphics.getClipWidth()
                var i: Int = 1
                while (i < this.x!!.size) {
                    val start: Int = this.x!![i - 1]
                    val width: Int = this.x!![i] - start
                    val end: Int = Math.min(max, this.x!![i])
                    var column: Int = Math.max(min, start)
                    while (column < end) {
                        val fraction: Double = (column - start).toDouble() / width.toDouble()
                        val a: Int = this.upper!![i - 1] + Math.round(fraction * (this.upper!![i] - this.upper!![i - 1]).toDouble()).toInt()
                        val b: Int = this.lower!![i - 1] + Math.round(fraction * (this.lower!![i] - this.lower!![i - 1]).toDouble()).toInt()
                        graphics.drawLine(left + column, top + a, left + column, top + b)
                        column++
                    }
                    i++
                }
            }
            if (this.outline < 0) {
                return
            }
            graphics.setColor(-16777216 or this.outline)
            var offset: Int = 0
            while (offset < this.thickness) {
                var i_1: Int = 1
                while (i_1 < this.x!!.size) {
                    graphics.drawLine(left + this.x!![i_1 - 1], top + this.upper!![i_1 - 1] - offset, left + this.x!![i_1], top + this.upper!![i_1] - offset)
                    graphics.drawLine(left + this.x!![i_1 - 1], top + this.lower!![i_1 - 1] + offset, left + this.x!![i_1], top + this.lower!![i_1] + offset)
                    i_1++
                }
                val last: Int = this.x!!.size - 1
                graphics.drawLine(left + this.x!![last] + offset, top + this.upper!![last], left + this.x!![last] + offset, top + this.lower!![last])
                offset++
            }
        }

    }

    open fun drawBand(x: IntArray, upper: IntArray, lower: IntArray) {
        if (x.size < 2 || x.size != upper.size || x.size != lower.size) {
            return
        }
        this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.add(GDPrimitiveDrawing.Band(x, upper, lower, this))
    }

    open fun clearShapes() {
        this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.clear()
        this.strokeIndex = this.nextStroke
    }

    open fun rectangle(x: Int, y: Int, x2: Int, y2: Int) {
        this.draw(false, x, y, x2, y2, 1)
        this.strokes.get(this.strokeIndex - 2)!!.rectangle = true
    }

    open fun color(changeFill: Boolean, value: Int) {
        if (changeFill) {
            this.fill = value
        } else {
            this.outline = value
        }
    }

    open fun draw(circle: Boolean, x: Int, y: Int, endX: Int, endY: Int, size: Int) {
        while (this.strokes.size <= this.strokeIndex) {
            this.strokes.add(GDPrimitiveDrawing.Stroke())
        }
        val stroke: GDPrimitiveDrawing.Stroke? = this.strokes.get(this.strokeIndex)
        this.strokeIndex += 2
        stroke!!.circle = circle
        stroke!!.rectangle = false
        stroke!!.outlineAlpha = this.outlineOpacity
        stroke!!.x1 = x
        stroke!!.y1 = y
        stroke!!.x2 = endX
        stroke!!.y2 = endY
        stroke!!.size = Math.max(1, size)
        stroke!!.fill = if (this.filled) this.fill else -1
        stroke!!.opacity = this.fillOpacity
        stroke!!.outline = this.outline
        stroke!!.thickness = this.outlineSize
        this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.add(stroke!!)
    }

    public override fun nextFrame() {
        if (!this.clearBetweenFrames) {
            this.animationList = this.animationListArray[this.circularIndexUtil!!.getIndex()]!!
            return
        }
        this.nextStroke = this.nextStroke xor 1
        this.strokeIndex = this.nextStroke
        this.animationList = this.animationListArray[this.circularIndexUtil!!.getIndex()]!!
        this.circularIndexUtil!!.next()
        this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.clear()
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList)
        this.colorAnimationInUseList.clear()
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList)
        this.aRetangleFilledAnimationInUseList.clear()
    }

    open fun addFillColor(basicColor: BasicColor) {
        if (this.colorAnimationCacheList.size() == 0) {
            val colorAnimation: Animation = object : Animation() {
            }
            colorAnimation.setBasicColorP(basicColor)
            this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.add(colorAnimation)
            this.colorAnimationInUseList.add(colorAnimation)
        } else {
            val colorAnimation_1: Animation = this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1) as Animation
            colorAnimation_1.setBasicColorP(basicColor)
            this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.add(colorAnimation_1)
            this.colorAnimationInUseList.add(colorAnimation_1)
        }
    }

    open fun addFillRectangle(x: Int, y: Int, x2: Int, y2: Int) {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            val rectangleFilledAnimation: ARectangleFilledAnimation = ARectangleFilledAnimation()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(x2 - x)
            rectangleFilledAnimation.setHeight(y2 - y)
            this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.add(rectangleFilledAnimation)
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        } else {
            val rectangleFilledAnimation_1: ARectangleFilledAnimation = this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1) as ARectangleFilledAnimation
            rectangleFilledAnimation_1.x = x
            rectangleFilledAnimation_1.y = y
            rectangleFilledAnimation_1.setWidth(x2 - x)
            rectangleFilledAnimation_1.setHeight(y2 - y)
            this.animationListArray[this.circularIndexUtil!!.getIndex()]!!.add(rectangleFilledAnimation_1)
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation_1)
        }
    }

    public override fun paintXY(graphics: Graphics, x: Int, y: Int) {
        val animationList: BasicArrayList = this.animationList
        val size: Int = animationList.size()
        var index: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                index++
            }
            if (!(index < size)) {
                break
            }
            if (animationList.get(index) is GDPrimitiveDrawing.Stroke) {
                val end: Int = this.paintStrokes(graphics, animationList, index, x, y)
                if (end > index) {
                    index = end - 1
                    continue
                }
            }
            (animationList.get(index) as Animation).paintXY(graphics, x, y)
        }
    }

    public override fun paintThreedXYZ(graphics: Graphics, x: Int, y: Int, z: Int) {
        val animationList: BasicArrayList = this.animationList
        val size: Int = animationList.size()
        var animation: Animation? = null
        var index: Int = 0
        while (index < size) {
            animation = animationList.get(index) as Animation
            animation!!.paintThreedXYZ(graphics, x, y, z)
            index++
        }
    }

}


