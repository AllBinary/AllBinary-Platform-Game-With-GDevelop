/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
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
package org.allbinary.animation.compound

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationBehavior
import org.allbinary.animation.text.CustomTextAnimation
import javax.microedition.lcdui.Graphics
import org.allbinary.animation.IndexedAnimation
import org.allbinary.J2MEUtil
import org.allbinary.logic.math.PrimitiveIntUtil
import org.allbinary.game.layer.SWTUtil

open class SliderAnimation : IndexedAnimation {
    private var animationInterfaceArray: Array<IndexedAnimation?>? = null

    private var width: Int = 0

    private var height: Int = 0

    private var dx: Int = 0

    private var value: Int = 0

    @JvmField var hasFocus: Boolean = false

    constructor(animationInterfaceArray: Array<IndexedAnimation?>, width: Int, height: Int, animationBehavior: AnimationBehavior) : super(animationBehavior) {
        this.animationInterfaceArray = animationInterfaceArray
        this.dx = this.animationInterfaceArray!![3]!!.getDx()
        this.width = width
        this.height = height
        val animation: Animation? = this.animationInterfaceArray!![4]
        if (SWTUtil.isSWT) {
            val h: Int = this.dxhack()
            animation!!.setDy(-h / 3 * 2)
        } else {
            val h_1: Int = this.dxhack()
            animation!!.setDy(-h_1 + h_1 / 10)
        }
    }

    private fun dxhack(): Int {
        if (J2MEUtil.isHTML()) {
            return this.height * 2 / 3
        } else {
            return this.height
        }
        throw IllegalStateException()
    }

    public override fun setFrame(frameIndex: Int) {
        var index: Int = this.animationInterfaceArray!!.size
        while (--index >= 0) {
            this.animationInterfaceArray!![index]!!.setFrame(frameIndex)
        }
    }

    public override fun getFrame(): Int {
        return this.animationInterfaceArray!![0]!!.getFrame()
    }

    public override fun getSize(): Int {
        return this.animationInterfaceArray!![0]!!.getSize()
    }

    public override fun previousFrame() {
        var index: Int = this.animationInterfaceArray!!.size
        while (--index >= 0) {
            this.animationInterfaceArray!![index]!!.previousFrame()
        }
    }

    public override fun setSequence(sequence: IntArray) {
    }

    public override fun getSequence(): IntArray {
        return PrimitiveIntUtil.getArrayInstance()
    }

    public override fun nextFrame() {
        var index: Int = this.animationInterfaceArray!!.size
        while (--index >= 0) {
            this.animationInterfaceArray!![index]!!.nextFrame()
        }
    }

    public override fun paintXY(graphics: Graphics, x: Int, y: Int) {
        val size: Int = this.animationInterfaceArray!!.size
        var index: Int = 0
        while (index < size) {
            this.animationInterfaceArray!![index]!!.paintXY(graphics, x, y)
            index++
        }
    }

    public override fun paintThreedXYZ(graphics: Graphics, x: Int, y: Int, z: Int) {
        val size: Int = this.animationInterfaceArray!!.size
        var index: Int = 0
        while (index < size) {
            this.animationInterfaceArray!![index]!!.paintThreedXYZ(graphics, x, y, z)
            index++
        }
    }

    open fun getAnimationInterfaceArray(): Array<IndexedAnimation?> {
        return this.animationInterfaceArray!!
    }

    open fun setAnimationInterfaceArray(animationInterfaceArray: Array<IndexedAnimation?>) {
        this.animationInterfaceArray = animationInterfaceArray
    }

    open fun setValue(value: Int) {
        if (value >= 0 && value < 101) {
            this.value = value
            val newDx: Int = this.dx + value * this.width / 100
            this.animationInterfaceArray!![3]!!.setDx(newDx)
            val customTextAnimation: CustomTextAnimation? = this.animationInterfaceArray!![4] as CustomTextAnimation?
            customTextAnimation!!.setText(java.lang.Integer.toString(this.value)!!)
            customTextAnimation!!.setDx(newDx + this.getThumbWidth() / 2 - customTextAnimation!!.getWidth() / 2)
        }
    }

    open fun setValue2(thumbX: Int) {
        var usedThumbX: Int = thumbX
        val maxX: Int = this.width
        if (thumbX >= this.dx && thumbX < this.dx + this.width) {
        } else if (thumbX < 0) {
            usedThumbX = 0
        } else if (thumbX > maxX) {
            usedThumbX = maxX
        }
        var value: Int = 100 * usedThumbX / this.width
        if (value > 100) {
            value = 100
        }
        this.setValue(value)
    }

    open fun getThumbDx(): Int {
        return this.animationInterfaceArray!![3]!!.getDx()
    }

    open fun getThumbWidth(): Int {
        return this.animationInterfaceArray!![3]!!.getWidth()
    }

    open fun getValue(): Int {
        return this.value
    }

    open fun setFocus(hasFocus: Boolean) {
        this.hasFocus = hasFocus
    }

}


