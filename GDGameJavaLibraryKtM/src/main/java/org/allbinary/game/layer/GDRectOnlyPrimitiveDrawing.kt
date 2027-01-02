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
import org.allbinary.graphics.color.BasicColor
import javax.microedition.lcdui.Graphics
import org.allbinary.logic.communication.log.LogUtil

open class GDRectOnlyPrimitiveDrawing : Animation {
    constructor() : super()

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val rectangleFilledAnimation: ARectangleFilledAnimation = ARectangleFilledAnimation()

    @JvmField var x: Int = 0

    @JvmField var y: Int = 0

    public override fun nextFrame() {
    }

    open fun addFillColor(basicColor: BasicColor) {
        this.rectangleFilledAnimation.setBasicColorP(basicColor)
    }

    open fun addFillRectangle(x: Int, y: Int, x2: Int, y2: Int) {
        this.rectangleFilledAnimation.x = x
        this.rectangleFilledAnimation.y = y
        this.rectangleFilledAnimation.setWidth(x2 - x)
        this.rectangleFilledAnimation.setHeight(y2 - y)
    }

    public override fun paintXY(graphics: Graphics, x: Int, y: Int) {
        this.rectangleFilledAnimation.paintXY(graphics, this.x, this.y)
    }

    public override fun paintThreedXYZ(graphics: Graphics, x: Int, y: Int, z: Int) {
    }

}


