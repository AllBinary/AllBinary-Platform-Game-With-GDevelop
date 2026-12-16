/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.animation.compound

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.J2MEUtil
import _root_.org.allbinary.animation.AnimationBehavior
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.logic.math.PrimitiveIntUtil

//Similar to Slider
class ScrollBarAnimation(param_animationInterfaceArray : Array[IndexedAnimation], param_width : Int, param_height : Int, param_animationBehavior : AnimationBehavior) extends IndexedAnimation(param_animationBehavior) {

    //implements IndexedAnimationInterface
    private var animationInterfaceArray : Array[IndexedAnimation] = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var dy : Int = scala.compiletime.uninitialized

    private var value : Int = scala.compiletime.uninitialized

    var hasFocus : Boolean = scala.compiletime.uninitialized

    //Constructor
    {
        val animationInterfaceArray : Array[IndexedAnimation] = param_animationInterfaceArray
        val width : Int = param_width
        val height : Int = param_height
        val animationBehavior : AnimationBehavior = param_animationBehavior
        this.animationInterfaceArray = animationInterfaceArray
        this.dy = this.animationInterfaceArray(3).getDy()
        this.width = width
        this.height = height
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
            val newDy : Int = this.dy + ((value * this.height) / 100)
            this.animationInterfaceArray(3).setDy(newDy)
        }
    }

    def setValue2(thumbY : Int) : Unit = {
        //logUtil.put("thumbX: " + thumbX, this, "onMotionGestureEvent");
        var usedThumbX : Int = thumbY
        val maxY : Int = this.height
        if ((thumbY >= this.dy) && (thumbY < (this.dy + this.height))) {
        } else if (thumbY < 0) {
            usedThumbX = 0
        } else if (thumbY > maxY) {
            usedThumbX = maxY
        }
        //logUtil.put("old value: " + this.value, this, "onMotionGestureEvent");
        var value : Int = ((100 * usedThumbX) / this.height)
        if (value > 100) {
            value = 100
        }
        this.setValue(value)
    }

    def getThumbDy() : Int = {
        return this.animationInterfaceArray(3).getDy()
    }

    def getThumbHeight() : Int = {
        //TWB - ImageBaseRotationAnimation only
        return this.animationInterfaceArray(3).getHeight()
    }

    def getValue() : Int = {
        return this.value
    }

    def setFocus(hasFocus : Boolean) : Unit = {
        this.hasFocus = hasFocus
    }

}

object ScrollBarAnimation {
}


