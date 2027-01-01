/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.AnimationInterfaceFactoryInterface
import _root_.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import _root_.org.allbinary.media.ScaleProperties

/**  *  * @author User  */
class GDPrimitiveDrawingAnimationFactory(param_absolute : Boolean, param_filled : Boolean, param_outlineSize : Int, param_outlineColor : Int, param_fillColor : Int, param_clearBetweenFrames : Boolean) extends AnimationInterfaceFactoryInterface with ProceduralAnimationInterfaceFactoryInterface {

    private var clearBetweenFrames : Boolean = scala.compiletime.uninitialized

    private var absolute : Boolean = scala.compiletime.uninitialized

    private var filled : Boolean = scala.compiletime.uninitialized

    private var outlineSize : Int = scala.compiletime.uninitialized

    private var outlineColor : Int = scala.compiletime.uninitialized

    private var fillColor : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val absolute : Boolean = param_absolute
        val filled : Boolean = param_filled
        val outlineSize : Int = param_outlineSize
        val outlineColor : Int = param_outlineColor
        val fillColor : Int = param_fillColor
        val clearBetweenFrames : Boolean = param_clearBetweenFrames
        this.clearBetweenFrames = clearBetweenFrames
        this.absolute = absolute
        this.filled = filled
        this.outlineSize = Math.max(0, outlineSize)
        this.outlineColor = outlineColor
        this.fillColor = fillColor
    }

    def this(absolute : Boolean, filled : Boolean, outlineSize : Int, outlineColor : Int, fillColor : Int) = {
        this(absolute, filled, outlineSize, outlineColor, fillColor, true)
    }

    def this() = {
        this(false, true, 1, 0, 0xffffff)
    }

    private def drawing() : GDPrimitiveDrawing = {
        val drawing : GDPrimitiveDrawing = new GDPrimitiveDrawing()
        drawing.clearBetweenFrames = this.clearBetweenFrames
        drawing.absolute = this.absolute
        drawing.filled = this.filled
        drawing.outlineSize = this.outlineSize
        drawing.color(false, this.outlineColor)
        drawing.color(true, this.fillColor)
        return drawing
    }

    override def getInstance(instanceId : Int) : Animation = {
        return this.drawing()
    }

    override def getInstanceAnimation(animationInterface : Animation) : Animation = {
        return this.drawing()
    }

    override def setInitialScale(scaleProperties : ScaleProperties) : Unit = {
    }

}

object GDPrimitiveDrawingAnimationFactory {
}


