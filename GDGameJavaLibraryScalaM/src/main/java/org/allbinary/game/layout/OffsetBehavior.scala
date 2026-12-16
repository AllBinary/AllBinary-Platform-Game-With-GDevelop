/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout


/**  *  * @author User  */
class OffsetBehavior extends BaseOffsetBehavior {
    import _root_.org.allbinary.game.layout.OffsetBehavior.{*}

    override def PointX(value : Int) : Int = {
        return value
    }

    override def PointY(value : Int) : Int = {
        return value
    }

}

object OffsetBehavior {
    export BaseOffsetBehavior.{instance as _, getInstance as _, *}
    /**      * @return the instance      */
    def getInstance() : OffsetBehavior = {
        return OffsetBehavior.instance
    }

    private val instance : OffsetBehavior = new OffsetBehavior()

}


