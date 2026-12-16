/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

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

    val logUtil : LogUtil = LogUtil.getInstance()

    val animationListArray : Array[BasicArrayList] = Array[BasicArrayList](new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD())

    private val circularIndexUtil : CircularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.length)

    val colorAnimationInUseList : BasicArrayList = new BasicArrayListD()

    val colorAnimationCacheList : BasicArrayList = new BasicArrayListD()

    val aRetangleFilledAnimationInUseList : BasicArrayList = new BasicArrayListD()

    val aRetangleFilledAnimationCacheList : BasicArrayList = new BasicArrayListD()

    var animationList : BasicArrayList = this.animationListArray(this.animationListArray.length - 1)

    override def nextFrame() : Unit = {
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
                (animationList.get(index).asInstanceOf[Animation]).paintXY(graphics, x, y)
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
}


