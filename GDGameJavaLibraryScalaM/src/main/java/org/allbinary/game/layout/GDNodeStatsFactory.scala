/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layout

import _root_.org.allbinary.logic.string.StringMaker

/**  *  * @author User  */
class GDNodeStatsFactory extends BaseGDNodeStats {
    import _root_.org.allbinary.game.layout.GDNodeStatsFactory.{*}

    private val callCountGDNodeStats : CallCountGDNodeStats = new CallCountGDNodeStats()

    private val callStackGDNodeStats : CallStackGDNodeStats = new CallStackGDNodeStats()

    override def reset() : Unit = {
        this.callCountGDNodeStats.reset()
        this.callStackGDNodeStats.reset()
    }

    override def push(index : Int, name : Int) : Unit = {
        this.callCountGDNodeStats.push(index, name)
        this.callStackGDNodeStats.push(index, name)
    }

    override def log(stringBuilder : StringMaker, anyType : Object) : Unit = {
        this.callCountGDNodeStats.log(stringBuilder)
        this.callStackGDNodeStats.log(stringBuilder, anyType)
    }

}

object GDNodeStatsFactory {
    private val instance : BaseGDNodeStats = new BaseGDNodeStats()

    /**      * @return the instance      */
    def getInstance() : BaseGDNodeStats = {
        return GDNodeStatsFactory.instance
    }

}


