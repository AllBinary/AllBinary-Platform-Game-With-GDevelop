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
package org.allbinary.game.layer.behavior

import org.allbinary.game.layer.AllBinaryGameLayerManager
import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import javax.microedition.lcdui.Graphics
import org.allbinary.game.layer.PathFindingLayerInterface

open class PathFindingBehavior : GDBehavior {
    companion object {
        private val instance: PathFindingBehavior = PathFindingBehavior()

        fun getInstance(): PathFindingBehavior {
            return PathFindingBehavior.instance
        }

    }

    private constructor() : super() {
    }

    public override fun process(gameLayerList: BasicArrayList, index: Int, graphics: Graphics): Boolean {
        val gameLayer: GDGameLayer = gameLayerList.get(index) as GDGameLayer
        val gdObject: GDObject = gameLayer.gdObject
        if (gdObject == null) {
            return false
        }
        return false
    }

    open fun setTarget(sourceGameLayer: GDGameLayer, targetGameLayer: GDGameLayer, x: Int, y: Int) {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP)
        val pathFindingLayerInterface: PathFindingLayerInterface = sourceGameLayer as PathFindingLayerInterface
        pathFindingLayerInterface.setTarget(targetGameLayer as PathFindingLayerInterface)
    }

}


