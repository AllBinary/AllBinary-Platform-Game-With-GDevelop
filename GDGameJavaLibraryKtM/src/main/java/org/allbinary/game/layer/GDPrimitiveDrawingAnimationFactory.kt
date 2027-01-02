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

import org.allbinary.animation.Animation
import org.allbinary.animation.AnimationInterfaceFactoryInterface
import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
import org.allbinary.media.ScaleProperties

open class GDPrimitiveDrawingAnimationFactory : java.lang.Object, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface {
    private var clearBetweenFrames: Boolean = false

    private var absolute: Boolean = false

    private var filled: Boolean = false

    private var outlineSize: Int = 0

    private var outlineColor: Int = 0

    private var fillColor: Int = 0

    constructor() : this(false, true, 1, 0, 16777215) {
    }

    constructor(absolute: Boolean, filled: Boolean, outlineSize: Int, outlineColor: Int, fillColor: Int) : this(absolute, filled, outlineSize, outlineColor, fillColor, true) {
    }

    constructor(absolute: Boolean, filled: Boolean, outlineSize: Int, outlineColor: Int, fillColor: Int, clearBetweenFrames: Boolean) : super() {
        this.clearBetweenFrames = clearBetweenFrames
        this.absolute = absolute
        this.filled = filled
        this.outlineSize = Math.max(0, outlineSize)
        this.outlineColor = outlineColor
        this.fillColor = fillColor
    }

    private fun drawing(): GDPrimitiveDrawing {
        val drawing: GDPrimitiveDrawing = GDPrimitiveDrawing()
        drawing.clearBetweenFrames = this.clearBetweenFrames
        drawing.absolute = this.absolute
        drawing.filled = this.filled
        drawing.outlineSize = this.outlineSize
        drawing.color(false, this.outlineColor)
        drawing.color(true, this.fillColor)
        return drawing
    }

    public override fun getInstance(instanceId: Int): Animation {
        return this.drawing()
    }

    public override fun getInstanceAnimation(animationInterface: Animation): Animation {
        return this.drawing()
    }

    public override fun setInitialScale(scaleProperties: ScaleProperties) {
    }

}


