/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.animation.vector.ARectangleFilledAnimation
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.logic.communication.log.LogUtil

/**  *  * @author User  */
class GDRectOnlyPrimitiveDrawing extends Animation {

    val logUtil : LogUtil = LogUtil.getInstance()

    //private final Animation colorAnimation = new Animation() {};
    private val rectangleFilledAnimation : ARectangleFilledAnimation = new ARectangleFilledAnimation()

    var x : Int = scala.compiletime.uninitialized

    var y : Int = scala.compiletime.uninitialized

    override def nextFrame() : Unit = {
    }

    def addFillColor(basicColor : BasicColor) : Unit = {
        //this.colorAnimation.setBasicColorP(basicColor);
        this.rectangleFilledAnimation.setBasicColorP(basicColor)
    }

    def addFillRectangle(x : Int, y : Int, x2 : Int, y2 : Int) : Unit = {
        this.rectangleFilledAnimation.x = x
        this.rectangleFilledAnimation.y = y
        this.rectangleFilledAnimation.setWidth(x2 - x)
        this.rectangleFilledAnimation.setHeight(y2 - y)
    }

    override def paintXY(graphics : Graphics, x : Int, y : Int) : Unit = {
        //this.colorAnimation.paintXY(graphics, this.x, this.y);
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y)
    }

    override def paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Unit = {
    }

}

object GDRectOnlyPrimitiveDrawing {
}


