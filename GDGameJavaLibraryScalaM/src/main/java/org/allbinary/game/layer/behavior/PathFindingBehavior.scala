/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.PathFindingLayerInterface
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.util.BasicArrayList

/**  *  * @author User  */
class PathFindingBehavior private() extends GDBehavior {
    import _root_.org.allbinary.game.layer.behavior.PathFindingBehavior.{*}

    override def process(gameLayerList : BasicArrayList, index : Int, graphics : Graphics) : Boolean = {
        val gameLayer : GDGameLayer = gameLayerList.get(index).asInstanceOf[GDGameLayer]
        val gdObject : GDObject = gameLayer.gdObject
        if (gdObject == null) {
            return false
        }
        return false
    }

    def setTarget(sourceGameLayer : GDGameLayer, targetGameLayer : GDGameLayer, x : Int, y : Int) : Unit = {
        //TWB - remove me at some point
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP)
        val pathFindingLayerInterface : PathFindingLayerInterface = (sourceGameLayer.asInstanceOf[PathFindingLayerInterface])
        pathFindingLayerInterface.setTarget(targetGameLayer.asInstanceOf[PathFindingLayerInterface])
    }

}

object PathFindingBehavior {
    private val instance : PathFindingBehavior = new PathFindingBehavior()

    /**      * @return the instance      */
    def getInstance() : PathFindingBehavior = {
        return PathFindingBehavior.instance
    }

}


