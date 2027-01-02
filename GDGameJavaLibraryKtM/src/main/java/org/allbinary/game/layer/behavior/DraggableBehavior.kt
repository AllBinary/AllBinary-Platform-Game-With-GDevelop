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
package org.allbinary.game.layer.behavior

import org.allbinary.util.BasicArrayList
import javax.microedition.lcdui.Graphics

open class DraggableBehavior : GDBehavior {
    companion object {
        private val instance: DraggableBehavior = DraggableBehavior()

        fun getInstance(): DraggableBehavior {
            return DraggableBehavior.instance
        }

    }

    private constructor() : super() {
    }

    public override fun process(gameLayerList: BasicArrayList, index: Int, graphics: Graphics): Boolean {
        return false
    }

}


