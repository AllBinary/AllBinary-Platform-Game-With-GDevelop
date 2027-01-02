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
package org.allbinary.game.layout

import org.allbinary.logic.string.StringMaker

open class GDNodeStatsFactory : BaseGDNodeStats {
    companion object {
        private val instance: BaseGDNodeStats = BaseGDNodeStats()

        fun getInstance(): BaseGDNodeStats {
            return GDNodeStatsFactory.instance
        }

    }

    constructor() : super()

    private val callCountGDNodeStats: CallCountGDNodeStats = CallCountGDNodeStats()

    private val callStackGDNodeStats: CallStackGDNodeStats = CallStackGDNodeStats()

    public override fun reset() {
        this.callCountGDNodeStats.reset()
        this.callStackGDNodeStats.reset()
    }

    public override fun push(index: Int, name: Int) {
        this.callCountGDNodeStats.push(index, name)
        this.callStackGDNodeStats.push(index, name)
    }

    public override fun log(stringBuilder: StringMaker, anyType: Any) {
        this.callCountGDNodeStats.log(stringBuilder)
        this.callStackGDNodeStats.log(stringBuilder, anyType)
    }

}


