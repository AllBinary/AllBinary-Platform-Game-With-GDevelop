/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.javax.microedition.lcdui.game.TiledLayer
import _root_.org.allbinary.graphics.color.BasicColorFactory

/**  *  * @author User  */
class PlacementAllBinaryJ2METiledLayer(param_dataId : Integer, param_tiledLayer : TiledLayer, param_i_Map2DArray : Array[Array[Int]], param_debugColor : Int) extends AllBinaryJ2METiledLayer(param_dataId, param_tiledLayer, param_i_Map2DArray, param_debugColor) {

    private val colorArray : Array[Int] = Array[Int](BasicColorFactory.getInstance().RED.intValue(), BasicColorFactory.getInstance().GREEN.intValue(), BasicColorFactory.getInstance().YELLOW.intValue(), BasicColorFactory.getInstance().BLUE.intValue())

    //Constructor
    {
        val dataId : Integer = param_dataId
        val tiledLayer : TiledLayer = param_tiledLayer
        val i_Map2DArray : Array[Array[Int]] = param_i_Map2DArray
        val debugColor : Int = param_debugColor
    }

    override def setPosition(x : Int, y : Int, z : Int) : Unit = {
        super.setPosition(x, y, z)
    }

    override def paint(graphics : Graphics) : Unit = {
        super.paint(graphics)
    }

    def paintPlacementDebug(graphics : Graphics) : Unit = {
    }

}

object PlacementAllBinaryJ2METiledLayer {
}


