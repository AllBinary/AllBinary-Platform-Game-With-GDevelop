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

import org.allbinary.layer.AllBinaryLayer
import org.allbinary.animation.Animation
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.graphics.color.BasicColor
import org.allbinary.graphics.GPoint
import javax.microedition.lcdui.Graphics
import org.allbinary.layer.Layer
import org.allbinary.logic.communication.log.LogUtil
import org.allbinary.graphics.PointFactory

open class GDPrimitiveDrawingLinesOnly : Animation {
    constructor() : super()

    @JvmField val logUtil: LogUtil = LogUtil.getInstance()

    private val pointFactory: PointFactory? = PointFactory.getInstance()

    private val NULL_ALLBINARY_LAYER: AllBinaryLayer? = AllBinaryLayer.NULL_ALLBINARY_LAYER

    private val colorAnimation: Animation = object : Animation() {
    }

    private val linePathAnimation: LinePathAnimation = LinePathAnimation()

    private val pointList: BasicArrayList = BasicArrayListD()

    public override fun nextFrame() {
    }

    open fun clear() {
        this.pointList.clear()
    }

    open fun addFillColor(basicColor: BasicColor) {
        this.colorAnimation.setBasicColorP(basicColor)
    }

    open fun addLineV2(x: Int, y: Int, x2: Int, y2: Int, thickness: Int) {
        this.pointList.add(this.pointFactory!!.createXY(x, y))
        this.pointList.add(this.pointFactory!!.createXY(x2, y2))
    }

    public override fun paintXY(graphics: Graphics, x: Int, y: Int) {
        this.colorAnimation.paintXY(graphics, x, y)
        val size: Int = this.pointList.size()
        var point: GPoint? = null
        var nextPoint: GPoint? = null
        var index: Int = 1
        while (index < size) {
            point = this.pointList.get(index - 1) as GPoint
            nextPoint = this.pointList.get(index) as GPoint
            this.linePathAnimation.paint(graphics, point!!, nextPoint!!, this.NULL_ALLBINARY_LAYER!!)
            index += 2
        }
    }

    public override fun paintThreedXYZ(graphics: Graphics, x: Int, y: Int, z: Int) {
    }

}


