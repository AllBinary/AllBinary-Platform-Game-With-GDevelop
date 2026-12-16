/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.animation.Animation
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.graphics.PointFactory
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDPrimitiveDrawingLinesOnly extends Animation {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val pointFactory : PointFactory = PointFactory.getInstance()

    private val NULL_ALLBINARY_LAYER : AllBinaryLayer = AllBinaryLayer.NULL_ALLBINARY_LAYER

    private val colorAnimation : Animation = new Animation()

    private val linePathAnimation : LinePathAnimation = new LinePathAnimation()

    private val pointList : BasicArrayList = new BasicArrayListD()

    //private final BasicArrayList strokeList = new BasicArrayListD();
    override def nextFrame() : Unit = {
    }

    def clear() : Unit = {
        this.pointList.clear()
    }

    def addFillColor(basicColor : BasicColor) : Unit = {
        this.colorAnimation.setBasicColorP(basicColor)
    }

    def addLineV2(x : Int, y : Int, x2 : Int, y2 : Int, thickness : Int) : Unit = {
        this.pointList.add(this.pointFactory.createXY(x, y))
        this.pointList.add(this.pointFactory.createXY(x2, y2))
    }

    override def paintXY(graphics : Graphics, x : Int, y : Int) : Unit = {
        this.colorAnimation.paintXY(graphics, x, y)
        val size : Int = this.pointList.size()
        var point : GPoint = null
        var nextPoint : GPoint = null
        //Integer thickness;

        {
            var index : Int = 1
            while (index < size) {
                point = this.pointList.get(index - 1).asInstanceOf[GPoint]
                nextPoint = this.pointList.get(index).asInstanceOf[GPoint]
                //graphics.setStroke(thickness);
                this.linePathAnimation.paint(graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER)
                index += 2
            }
        }
    }

    override def paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Unit = {
    }

}

object GDPrimitiveDrawingLinesOnly {
}


