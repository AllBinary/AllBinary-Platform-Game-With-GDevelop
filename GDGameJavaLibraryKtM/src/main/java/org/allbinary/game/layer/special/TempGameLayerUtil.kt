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
package org.allbinary.game.layer.special

import org.allbinary.game.layer.CollidableCompositeLayer

open class TempGameLayerUtil : java.lang.Object {
    companion object {
        private val instance: TempGameLayerUtil = TempGameLayerUtil()

        fun getInstance(): TempGameLayerUtil {
            return TempGameLayerUtil.instance
        }

    }

    constructor() : super()

    @JvmField val gameLayerArray: Array<CollidableCompositeLayer?> = arrayOfNulls<CollidableCompositeLayer>(5)

    open fun clear() {
        var index: Int = 0
        while (index < 5) {
            this.gameLayerArray[index] = null
            index++
        }
    }

    open fun clear2() {
        this.clear()
    }

}


