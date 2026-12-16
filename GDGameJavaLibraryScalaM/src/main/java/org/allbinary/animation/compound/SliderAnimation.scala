/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.animation.compound

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.animation.text.CustomTextAnimation
import _root_.org.allbinary.game.layer.SWTUtil
import _root_.org.allbinary.logic.math.PrimitiveIntUtil

//Similar to ScollBar
class SliderAnimation(param_animationInterfaceArray : Array[IndexedAnimation], param_width : Int, param_height : Int, param_animationBehavior : AnimationBehavior) extends IndexedAnimation(param_animationBehavior) {

    //implements IndexedAnimationInterface
    private var animationInterfaceArray : Array[IndexedAnimation] = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var dx : Int = scala.compiletime.uninitialized

    private var value : Int = scala.compiletime.uninitialized

    var hasFocus : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val animationInterfaceArray : Array[IndexedAnimation] = param_animationInterfaceArray
        val width : Int = param_width
        val height : Int = param_height
        val animationBehavior : AnimationBehavior = param_animationBehavior
        this.animationInterfaceArray = animationInterfaceArray
        this.dx = this.animationInterfaceArray(3).getDx()
        this.width = width
        this.height = height
        val animation : Animation = this.animationInterfaceArray(4)
        if (SWTUtil.isSWT) {
            //customTextAnimation.setDy(-customTextAnimation.getSize());
            val h : Int = this.dxhack()
            animation.setDy((-h / 3) * 2)
        } else {
            val h : Int = this.dxhack()
            animation.setDy(-h + (h / 10))
        }
    }

    private def dxhack() : Int = {
        //TWB - Hack for HTML5 build
        if (J2MEUtil.isHTML()) {
            return (this.height * 2) / 3
        } else {
            return this.height
        }
        throw new IllegalStateException()
    }

    override def setFrame(frameIndex : Int) : Unit = {

        {
            var index : Int = this.animationInterfaceArray.length
            while ({ index -= 1; index } >= 0) {
                this.animationInterfaceArray(index).setFrame(frameIndex)
            }
        }
    }

    override def getFrame() : Int = {
        return this.animationInterfaceArray(0).getFrame()
    }

    override def getSize() : Int = {
        return this.animationInterfaceArray(0).getSize()
    }

    override def previousFrame() : Unit = {

        {
            var index : Int = this.animationInterfaceArray.length
            while ({ index -= 1; index } >= 0) {
                this.animationInterfaceArray(index).previousFrame()
            }
        }
    }

    override def setSequence(sequence : Array[Int]) : Unit = {
    }

    override def getSequence() : Array[Int] = {
        return PrimitiveIntUtil.getArrayInstance()
    }

    override def nextFrame() : Unit = {

        {
            var index : Int = this.animationInterfaceArray.length
            while ({ index -= 1; index } >= 0) {
                this.animationInterfaceArray(index).nextFrame()
            }
        }
    }

    override def paintXY(graphics : Graphics, x : Int, y : Int) : Unit = {
        var size : Int = this.animationInterfaceArray.length

        {
            var index : Int = 0
            while (index < size) {
                this.animationInterfaceArray(index).paintXY(graphics, x, y)
                index += 1
            }
        }
    }

    override def paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Unit = {
        var size : Int = this.animationInterfaceArray.length

        {
            var index : Int = 0
            while (index < size) {
                this.animationInterfaceArray(index).paintThreedXYZ(graphics, x, y, z)
                index += 1
            }
        }
    }

    /**      * @return the animationInterfaceArray      */
    def getAnimationInterfaceArray() : Array[IndexedAnimation] = {
        return this.animationInterfaceArray
    }

    /**      * @param animationInterfaceArray the animationInterfaceArray to set      */
    def setAnimationInterfaceArray(animationInterfaceArray : Array[IndexedAnimation]) : Unit = {
        this.animationInterfaceArray = animationInterfaceArray
    }

    def setValue(value : Int) : Unit = {
        if ((value >= 0) && (value < 101)) {
            this.value = value
            //logUtil.put("new value: " + this.value, this, "onMotionGestureEvent");
            val newDx : Int = this.dx + ((value * this.width) / 100)
            this.animationInterfaceArray(3).setDx(newDx)
            val customTextAnimation : CustomTextAnimation = (this.animationInterfaceArray(4).asInstanceOf[CustomTextAnimation])
            customTextAnimation.setText(Integer.toString(this.value))
            customTextAnimation.setDx((newDx + (this.getThumbWidth() / 2)) - (customTextAnimation.getWidth() / 2))
        }
    }

    def setValue2(thumbX : Int) : Unit = {
        //logUtil.put("thumbX: " + thumbX, this, "onMotionGestureEvent");
        var usedThumbX : Int = thumbX
        val maxX : Int = this.width
        if ((thumbX >= this.dx) && (thumbX < (this.dx + this.width))) {
        } else if (thumbX < 0) {
            usedThumbX = 0
        } else if (thumbX > maxX) {
            usedThumbX = maxX
        }
        //logUtil.put("old value: " + this.value, this, "onMotionGestureEvent");
        var value : Int = ((100 * usedThumbX) / this.width)
        if (value > 100) {
            value = 100
        }
        this.setValue(value)
    }

    def getThumbDx() : Int = {
        return this.animationInterfaceArray(3).getDx()
    }

    def getThumbWidth() : Int = {
        //TWB - ImageBaseRotationAnimation only
        return this.animationInterfaceArray(3).getWidth()
    }

    def getValue() : Int = {
        return this.value
    }

    def setFocus(hasFocus : Boolean) : Unit = {
        this.hasFocus = hasFocus
    }

}

object SliderAnimation {
}


