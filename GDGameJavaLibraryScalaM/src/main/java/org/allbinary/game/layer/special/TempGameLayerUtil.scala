/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.special

import _root_.org.allbinary.game.layer.CollidableCompositeLayer

/**  *  * @author User  */
class TempGameLayerUtil {
    import _root_.org.allbinary.game.layer.special.TempGameLayerUtil.{*}

    val gameLayerArray : Array[CollidableCompositeLayer] = new Array[CollidableCompositeLayer](5)

    def clear() : Unit = {

        {
            var index : Int = 0
            while (index < 5) {
                this.gameLayerArray(index) = null
                index += 1
            }
        }
    }

    def clear2() : Unit = {
        this.clear()
    }

}

object TempGameLayerUtil {
    private val instance : TempGameLayerUtil = new TempGameLayerUtil()

    /**      * @return the instance      */
    def getInstance() : TempGameLayerUtil = {
        return TempGameLayerUtil.instance
    }

}


