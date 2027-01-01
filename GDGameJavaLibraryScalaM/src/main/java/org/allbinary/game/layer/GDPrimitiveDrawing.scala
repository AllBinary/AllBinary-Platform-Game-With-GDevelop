/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.java.util.ArrayList
import _root_.java.util.Arrays
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.vector.ARectangleFilledAnimation
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.color.BasicColorFactory
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.util.CircularIndexUtil

/**  *  * @author User  */
class GDPrimitiveDrawing extends Animation {
    import _root_.org.allbinary.game.layer.GDPrimitiveDrawing.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    val animationListArray : Array[BasicArrayList] = Array[BasicArrayList](new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD())

    private val circularIndexUtil : CircularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.length)

    val colorAnimationInUseList : BasicArrayList = new BasicArrayListD()

    val colorAnimationCacheList : BasicArrayList = new BasicArrayListD()

    val aRetangleFilledAnimationInUseList : BasicArrayList = new BasicArrayListD()

    val aRetangleFilledAnimationCacheList : BasicArrayList = new BasicArrayListD()

    var animationList : BasicArrayList = this.animationListArray(this.animationListArray.length - 1)

    private var composite : Array[Int] = new Array[Int](0)

    private var fill : Int = 0xffffff

    private var outline : Int = scala.compiletime.uninitialized

    var clearBetweenFrames : Boolean = true

    private val strokes : ArrayList[Stroke] = new ArrayList()

    private var strokeIndex : Int = scala.compiletime.uninitialized

    private var nextStroke : Int = scala.compiletime.uninitialized

    var absolute : Boolean = scala.compiletime.uninitialized

    var filled : Boolean = true

    var fillOpacity : Int = 255

    var outlineSize : Int = 1

    var outlineOpacity : Int = 255

    private def paintStrokes(graphics : Graphics, list : BasicArrayList, start : Int, x : Int, y : Int) : Int = {
        var end : Int = start
        var left : Int = Integer.MAX_VALUE
        var top : Int = Integer.MAX_VALUE
        var right : Int = Integer.MIN_VALUE
        var bottom : Int = Integer.MIN_VALUE

        {
            scala.util.boundary { (break_N82063 : scala.util.boundary.Label[Unit]) ?=>
                while ((end < list.size()) && list.get(end).isInstanceOf[Stroke]) {
                    val stroke : Stroke = list.get(end).asInstanceOf[Stroke]
                    if ((((stroke.rectangle || (stroke.outlineAlpha < 255)) || ((stroke.opacity == 255) && this.clearBetweenFrames)) || (stroke.thickness > 0)) || (stroke.fill < 0)) {
                        scala.util.boundary.break()(using break_N82063)
                    }
                    val radius : Int = (if (stroke.circle) stroke.size else (stroke.size + 1) / 2)
                    val bx : Int = (if (stroke.circle) stroke.x1 else stroke.x2)
                    val by : Int = (if (stroke.circle) stroke.y1 else stroke.y2)
                    left = Math.min(left, (x + Math.min(stroke.x1, bx)) - radius)
                    right = Math.max(right, ((x + Math.max(stroke.x1, bx)) + radius) + 1)
                    top = Math.min(top, (y + Math.min(stroke.y1, by)) - radius)
                    bottom = Math.max(bottom, ((y + Math.max(stroke.y1, by)) + radius) + 1)
                    end += 1
                }
            }
        }
        if (end <= (start + 1)) {
            return start
        }
        left = Math.max(left, graphics.getClipX())
        top = Math.max(top, graphics.getClipY())
        right = Math.min(right, graphics.getClipX() + graphics.getClipWidth())
        bottom = Math.min(bottom, graphics.getClipY() + graphics.getClipHeight())
        val width : Int = right - left
        val height : Int = bottom - top
        if ((width <= 0) || (height <= 0)) {
            return end
        }
        if (this.composite.length < (width * height)) {
            this.composite = new Array[Int](width * height)
        }
        Arrays.fill(this.composite, 0, width * height, Integer.valueOf(0))

        {
            var i : Int = start
            while (i < end) {
                val stroke : Stroke = list.get(i).asInstanceOf[Stroke]
                stroke.raster(this.composite, left, top, width, height, x, y)
                i += 1
            }
        }
        graphics.drawRGB(this.composite, 0, width, left, top, width, height, true)
        return end
    }

    def drawBand(x : Array[Int], upper : Array[Int], lower : Array[Int]) : Unit = {
        if (((x.length < 2) || (x.length != upper.length)) || (x.length != lower.length)) {
            return
        }
        this.animationListArray(this.circularIndexUtil.getIndex()).add(new Band(x, upper, lower, this))
    }

    def clearShapes() : Unit = {
        this.animationListArray(this.circularIndexUtil.getIndex()).clear()
        this.strokeIndex = this.nextStroke
    }

    def rectangle(x : Int, y : Int, x2 : Int, y2 : Int) : Unit = {
        this.draw(false, x, y, x2, y2, 1)
        this.strokes.get(this.strokeIndex - 2).rectangle = true
    }

    def color(changeFill : Boolean, value : Int) : Unit = {
        if (changeFill) {
            this.fill = value
        } else {
            this.outline = value
        }
    }

    def draw(circle : Boolean, x : Int, y : Int, endX : Int, endY : Int, size : Int) : Unit = {
        // Alternate parity to keep the displayed frame intact while constructing its successor.

        {
            while (this.strokes.size() <= this.strokeIndex) {
                this.strokes.add(new Stroke())
            }
        }
        val stroke : Stroke = this.strokes.get(this.strokeIndex)
        this.strokeIndex += 2
        stroke.circle = circle
        stroke.rectangle = false
        stroke.outlineAlpha = this.outlineOpacity
        stroke.x1 = x
        stroke.y1 = y
        stroke.x2 = endX
        stroke.y2 = endY
        stroke.size = Math.max(1, size)
        stroke.fill = (if (this.filled) this.fill else -1)
        stroke.opacity = this.fillOpacity
        stroke.outline = this.outline
        stroke.thickness = this.outlineSize
        this.animationListArray(this.circularIndexUtil.getIndex()).add(stroke)
    }

    override def nextFrame() : Unit = {
        if (!this.clearBetweenFrames) {
            this.animationList = this.animationListArray(this.circularIndexUtil.getIndex())
            return
        }
        this.nextStroke ^= 1
        this.strokeIndex = this.nextStroke
        this.animationList = this.animationListArray(this.circularIndexUtil.getIndex())
        this.circularIndexUtil.next()
        //logUtil.put("nextFrame: " + this.animationListArray[this.circularIndexUtil.getIndex()].size(), this, commonStrings.PROCESS);
        this.animationListArray(this.circularIndexUtil.getIndex()).clear()
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList)
        this.colorAnimationInUseList.clear()
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList)
        this.aRetangleFilledAnimationInUseList.clear()
    }

    def addFillColor(basicColor : BasicColor) : Unit = {
        if (this.colorAnimationCacheList.size() == 0) {
            val colorAnimation : Animation = new Animation()
            colorAnimation.setBasicColorP(basicColor)
            this.animationListArray(this.circularIndexUtil.getIndex()).add(colorAnimation)
            this.colorAnimationInUseList.add(colorAnimation)
        } else {
            val colorAnimation : Animation = this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1).asInstanceOf[Animation]
            colorAnimation.setBasicColorP(basicColor)
            this.animationListArray(this.circularIndexUtil.getIndex()).add(colorAnimation)
            this.colorAnimationInUseList.add(colorAnimation)
        }
    }

    def addFillRectangle(x : Int, y : Int, x2 : Int, y2 : Int) : Unit = {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            val rectangleFilledAnimation : ARectangleFilledAnimation = new ARectangleFilledAnimation()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(x2 - x)
            rectangleFilledAnimation.setHeight(y2 - y)
            this.animationListArray(this.circularIndexUtil.getIndex()).add(rectangleFilledAnimation)
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        } else {
            val rectangleFilledAnimation : ARectangleFilledAnimation = this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1).asInstanceOf[ARectangleFilledAnimation]
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(x2 - x)
            rectangleFilledAnimation.setHeight(y2 - y)
            this.animationListArray(this.circularIndexUtil.getIndex()).add(rectangleFilledAnimation)
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        }
    }

    //    private int lastSize;
    override def paintXY(graphics : Graphics, x : Int, y : Int) : Unit = {
        val animationList : BasicArrayList = this.animationList
        val size : Int = animationList.size()
        //        }

        {
            var index : Int = 0
            while (index < size) {
                scala.util.boundary { (continue_N90811 : scala.util.boundary.Label[Unit]) ?=>
                    if (animationList.get(index).isInstanceOf[Stroke]) {
                        val end : Int = this.paintStrokes(graphics, animationList, index, x, y)
                        if (end > index) {
                            index = end - 1
                            scala.util.boundary.break()(using continue_N90811)
                        }
                    }
                    (animationList.get(index).asInstanceOf[Animation]).paintXY(graphics, x, y)
                }
                index += 1
            }
        }
    }

    override def paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Unit = {
        val animationList : BasicArrayList = this.animationList
        val size : Int = animationList.size()
        var animation : Animation = null

        {
            var index : Int = 0
            while (index < size) {
                animation = animationList.get(index).asInstanceOf[Animation]
                animation.paintThreedXYZ(graphics, x, y, z)
                index += 1
            }
        }
    }

}

object GDPrimitiveDrawing {
    final class Stroke extends Animation {

        var x1 : Int = scala.compiletime.uninitialized

        var y1 : Int = scala.compiletime.uninitialized

        var x2 : Int = scala.compiletime.uninitialized

        var y2 : Int = scala.compiletime.uninitialized

        var size : Int = scala.compiletime.uninitialized

        var fill : Int = scala.compiletime.uninitialized

        var outline : Int = scala.compiletime.uninitialized

        var thickness : Int = scala.compiletime.uninitialized

        var opacity : Int = scala.compiletime.uninitialized

        var circle : Boolean = scala.compiletime.uninitialized

        var rectangle : Boolean = scala.compiletime.uninitialized

        var outlineAlpha : Int = scala.compiletime.uninitialized

        private[GDPrimitiveDrawing] var pixels : Array[Int] = new Array[Int](0)

        private[GDPrimitiveDrawing] def paintWithOutline(graphics : Graphics, ax : Int, ay : Int, bx : Int, by : Int) : Unit = {
            val sizeRadius : Double = (if (this.rectangle) 0 else ((if (this.circle) this.size else this.size * 0.5)))
            val extent : Int = Math.ceil(sizeRadius).toInt + this.thickness
            val minX : Int = Math.min(ax, bx)
            val minY : Int = Math.min(ay, by)
            val maxX : Int = Math.max(ax, bx)
            val maxY : Int = Math.max(ay, by)
            val left : Int = Math.max(graphics.getClipX(), minX - extent)
            val top : Int = Math.max(graphics.getClipY(), minY - extent)
            val right : Int = Math.min(graphics.getClipX() + graphics.getClipWidth(), (maxX + extent) + 1)
            val bottom : Int = Math.min(graphics.getClipY() + graphics.getClipHeight(), (maxY + extent) + 1)
            val width : Int = right - left
            val height : Int = bottom - top
            if ((width <= 0) || (height <= 0)) {
                return
            }
            if (this.pixels.length < (width * height)) {
                this.pixels = new Array[Int](width * height)
            }
            val inside : Int = (if (this.fill < 0) 0 else (this.opacity << 24) | (this.fill & 0xffffff))
            val outside : Int = (if (this.outline < 0) 0 else (this.outlineAlpha << 24) | (this.outline & 0xffffff))
            val dx : Double = bx - ax
            val dy : Double = by - ay
            val length : Double = (dx * dx) + (dy * dy)
            val edge : Double = sizeRadius + this.thickness
            var index : Int = 0

            {
                var row : Int = top
                while (row < bottom) {

                    {
                        var col : Int = left
                        while (col < right) {
                            if (this.rectangle) {
                                val distance : Int = Math.max(Math.max(minX - col, (col - maxX) + 1), Math.max(minY - row, (row - maxY) + 1))
                                this.pixels({ val value_N75223 = index; index += 1; value_N75223 }) = (if (distance <= 0) inside else (if (distance <= this.thickness) outside else 0))
                            } else {
                                val s : Double = (if (length == 0) 0 else Math.min(1, Math.max(0, (((col - ax) * dx) + ((row - ay) * dy)) / length)))
                                val x : Double = (col - ax) - (s * dx)
                                val y : Double = (row - ay) - (s * dy)
                                val square : Double = (x * x) + (y * y)
                                this.pixels({ val value_N74894 = index; index += 1; value_N74894 }) = (if (square <= (sizeRadius * sizeRadius)) inside else (if (square <= (edge * edge)) outside else 0))
                            }
                            col += 1
                        }
                    }
                    row += 1
                }
            }
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true)
        }

        private[GDPrimitiveDrawing] def paintFill(graphics : Graphics, ax : Int, ay : Int, bx : Int, by : Int) : Unit = {
            if ((this.opacity == 0) || (this.fill < 0)) {
                return
            }
            val radius : Int = (if (this.circle) this.size else (this.size + 1) / 2)
            val left : Int = Math.max(graphics.getClipX(), Math.min(ax, bx) - radius)
            val top : Int = Math.max(graphics.getClipY(), Math.min(ay, by) - radius)
            val right : Int = Math.min(graphics.getClipX() + graphics.getClipWidth(), (Math.max(ax, bx) + radius) + 1)
            val bottom : Int = Math.min(graphics.getClipY() + graphics.getClipHeight(), (Math.max(ay, by) + radius) + 1)
            val width : Int = right - left
            val height : Int = bottom - top
            if ((width <= 0) || (height <= 0)) {
                return
            }
            if (this.pixels.length < (width * height)) {
                this.pixels = new Array[Int](width * height)
            }
            Arrays.fill(this.pixels, 0, width * height, Integer.valueOf(0))
            this.raster(this.pixels, left, top, width, height, ax - this.x1, ay - this.y1)
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true)
        }

        private[GDPrimitiveDrawing] def raster(buffer : Array[Int], minX : Int, minY : Int, width : Int, height : Int, originX : Int, originY : Int) : Unit = {
            if ((this.opacity == 0) || (this.fill < 0)) {
                return
            }
            val ax : Int = originX + this.x1
            val ay : Int = originY + this.y1
            val bx : Int = (if (this.circle) ax else originX + this.x2)
            val by : Int = (if (this.circle) ay else originY + this.y2)
            val radius : Int = (if (this.circle) this.size else (this.size + 1) / 2)
            val left : Int = Math.max(minX, Math.min(ax, bx) - radius)
            val top : Int = Math.max(minY, Math.min(ay, by) - radius)
            val right : Int = Math.min(minX + width, (Math.max(ax, bx) + radius) + 1)
            val bottom : Int = Math.min(minY + height, (Math.max(ay, by) + radius) + 1)
            val color : Int = (this.opacity << 24) | (this.fill & 0xffffff)
            val dx : Double = bx - ax
            val dy : Double = by - ay
            val length : Double = (dx * dx) + (dy * dy)
            val extent : Double = (if (this.circle) this.size else this.size * 0.5)

            {
                var row : Int = top
                while (row < bottom) {
                    var index : Int = (((row - minY) * width) + left) - minX

                    {
                        var col : Int = left
                        while (col < right) {
                            val t : Double = (if (length == 0) 0 else Math.max(0, Math.min(1, (((col - ax) * dx) + ((row - ay) * dy)) / length)))
                            val x : Double = (col - ax) - (t * dx)
                            val y : Double = (row - ay) - (t * dy)
                            if (((x * x) + (y * y)) <= (extent * extent)) {
                                buffer(index) = GDPrimitiveDrawing.over(color, buffer(index))
                            }
                            index += 1
                            col += 1
                        }
                    }
                    row += 1
                }
            }
        }

        override def paintXY(graphics : Graphics, x : Int, y : Int) : Unit = {
            val ax : Int = x + this.x1
            val ay : Int = y + this.y1
            if (this.rectangle || (this.outlineAlpha < 255)) {
                this.paintWithOutline(graphics, ax, ay, (if (this.circle) ax else x + this.x2), (if (this.circle) ay else y + this.y2))
                return
            }
            if (this.opacity < 255) {
                this.paintFill(graphics, ax, ay, (if (this.circle) ax else x + this.x2), (if (this.circle) ay else y + this.y2))
            }
            if (this.circle) {
                if ((this.fill >= 0) && (this.opacity == 255)) {
                    graphics.setColor(0xff000000 | this.fill)
                    graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360)
                }
                if (this.outline >= 0) {
                    graphics.setColor(0xff000000 | this.outline)

                    {
                        var i : Int = 0
                        while (i < this.thickness) {
                            val radius : Int = this.size + i
                            graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360)
                            i += 1
                        }
                    }
                }
                return
            }
            val bx : Int = x + this.x2
            val by : Int = y + this.y2
            val horizontal : Boolean = Math.abs(bx - ax) >= Math.abs(by - ay)
            val first : Int = -(this.size / 2)

            {
                var index : Int = -this.thickness
                while (index < (this.size + this.thickness)) {
                    scala.util.boundary { (continue_N80495 : scala.util.boundary.Label[Unit]) ?=>
                        if (((index >= 0) && (index < this.size)) && (this.opacity < 255)) {
                            scala.util.boundary.break()(using continue_N80495)
                        }
                        val color : Int = (if ((index < 0) || (index >= this.size)) this.outline else this.fill)
                        if (color < 0) {
                            scala.util.boundary.break()(using continue_N80495)
                        }
                        graphics.setColor(0xff000000 | color)
                        val dx : Int = (if (horizontal) 0 else first + index)
                        val dy : Int = (if (horizontal) first + index else 0)
                        graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy)
                    }
                    index += 1
                }
            }
        }

    }

    private def over(foreground : Int, background : Int) : Int = {
        val front : Int = foreground >>> 24
        val back : Int = ((background >>> 24) * (255 - front)) / 255
        if (back == 0) {
            return foreground
        }
        val alpha : Int = front + back
        var result : Int = alpha << 24

        {
            var shift : Int = 0
            while (shift <= 16) {
                val channel : Int = ((((foreground >> shift) & 255) * front) + (((background >> shift) & 255) * back)) / alpha
                result |= channel << shift
                shift += 8
            }
        }
        return result
    }

    /** A filled strip between two sampled curves sharing ascending horizontal coordinates. */
    final class Band(param_x : Array[Int], param_upper : Array[Int], param_lower : Array[Int], param_painter : GDPrimitiveDrawing) extends Animation {

        private[GDPrimitiveDrawing] var x : Array[Int] = scala.compiletime.uninitialized

        private[GDPrimitiveDrawing] var upper : Array[Int] = scala.compiletime.uninitialized

        private[GDPrimitiveDrawing] var lower : Array[Int] = scala.compiletime.uninitialized

        private[GDPrimitiveDrawing] var fill : Int = scala.compiletime.uninitialized

        private[GDPrimitiveDrawing] var outline : Int = scala.compiletime.uninitialized

        private[GDPrimitiveDrawing] var thickness : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val x : Array[Int] = param_x
            val upper : Array[Int] = param_upper
            val lower : Array[Int] = param_lower
            val painter : GDPrimitiveDrawing = param_painter
            this.x = x
            this.upper = upper
            this.lower = lower
            this.fill = (if (painter.filled && (painter.fillOpacity > 0)) painter.fill else -1)
            this.outline = (if (painter.outlineOpacity > 0) painter.outline else -1)
            this.thickness = painter.outlineSize
        }

        override def paintXY(graphics : Graphics, left : Int, top : Int) : Unit = {
            if (this.fill >= 0) {
                graphics.setColor(0xff000000 | this.fill)
                val min : Int = graphics.getClipX() - left
                val max : Int = min + graphics.getClipWidth()

                {
                    var i : Int = 1
                    while (i < this.x.length) {
                        val start : Int = this.x(i - 1)
                        val width : Int = this.x(i) - start
                        val end : Int = Math.min(max, this.x(i))

                        {
                            var column : Int = Math.max(min, start)
                            while (column < end) {
                                val fraction : Double = (column - start) / width.toDouble
                                val a : Int = this.upper(i - 1) + Math.round(fraction * (this.upper(i) - this.upper(i - 1))).toInt
                                val b : Int = this.lower(i - 1) + Math.round(fraction * (this.lower(i) - this.lower(i - 1))).toInt
                                graphics.drawLine(left + column, top + a, left + column, top + b)
                                column += 1
                            }
                        }
                        i += 1
                    }
                }
            }
            if (this.outline < 0) {
                return
            }
            graphics.setColor(0xff000000 | this.outline)

            {
                var offset : Int = 0
                while (offset < this.thickness) {

                    {
                        var i : Int = 1
                        while (i < this.x.length) {
                            graphics.drawLine(left + this.x(i - 1), (top + this.upper(i - 1)) - offset, left + this.x(i), (top + this.upper(i)) - offset)
                            graphics.drawLine(left + this.x(i - 1), (top + this.lower(i - 1)) + offset, left + this.x(i), (top + this.lower(i)) + offset)
                            i += 1
                        }
                    }
                    val last : Int = this.x.length - 1
                    graphics.drawLine((left + this.x(last)) + offset, top + this.upper(last), (left + this.x(last)) + offset, top + this.lower(last))
                    offset += 1
                }
            }
        }

    }

}


