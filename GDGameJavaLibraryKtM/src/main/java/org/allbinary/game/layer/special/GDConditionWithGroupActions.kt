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
package org.allbinary.game.layer.special

import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.string.CommonSeps
import org.allbinary.logic.string.StringMaker

open class GDConditionWithGroupActions : java.lang.Object {
    companion object {
        @JvmField val NULL_GD_CONDITION_WITH_GROUP_ACTIONS: GDConditionWithGroupActions = GDConditionWithGroupActions()

    }

    @JvmField val groupWithActionsList: BasicArrayList = BasicArrayListD()

    @JvmField val actionForGroupsList: BasicArrayList = BasicArrayListD()

    constructor() : super() {
    }

    open fun append(stringBuilder: StringMaker) {
        stringBuilder.append("GDConditionWithGroupActions: ")
        val size: Int = this.groupWithActionsList.size()
        stringBuilder.appendint(size)
        stringBuilder.append(CommonSeps.getInstance().SPACE)
        var index: Int = 0
        while (index < size) {
            stringBuilder.append(this.groupWithActionsList.get(index).toString())
            index++
        }
    }

}


