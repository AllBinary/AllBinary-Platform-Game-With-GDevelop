/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.special

import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.string.CommonSeps
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD

/**  *  * @author User  */
class GDConditionWithGroupActions() {
    import _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions.{NULL_GD_CONDITION_WITH_GROUP_ACTIONS as _, *}
    def NULL_GD_CONDITION_WITH_GROUP_ACTIONS : GDConditionWithGroupActions = _root_.org.allbinary.game.layer.special.GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS

    val groupWithActionsList : BasicArrayList = new BasicArrayListD()

    val actionForGroupsList : BasicArrayList = new BasicArrayListD()

    def append(stringBuilder : StringMaker) : Unit = {
        stringBuilder.append("GDConditionWithGroupActions: ")
        val size : Int = this.groupWithActionsList.size()
        stringBuilder.appendint(size)
        stringBuilder.append(CommonSeps.getInstance().SPACE)

        {
            var index : Int = 0
            while (index < size) {
                stringBuilder.append(this.groupWithActionsList.get(index).toString())
                index += 1
            }
        }
    }

}

object GDConditionWithGroupActions {
    val NULL_GD_CONDITION_WITH_GROUP_ACTIONS : GDConditionWithGroupActions = new GDConditionWithGroupActions()

}


