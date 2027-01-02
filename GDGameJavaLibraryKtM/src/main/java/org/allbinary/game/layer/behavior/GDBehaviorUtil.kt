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


open class GDBehaviorUtil : java.lang.Object {
    companion object {
        private val instance: GDBehaviorUtil = GDBehaviorUtil()

        fun getInstance(): GDBehaviorUtil {
            return GDBehaviorUtil.instance
        }

    }

    constructor() : super()

    @JvmField val PATHFINDING_BEHAVIOR_INDEX: Int = 0

    @JvmField val DRAGGABLE_BEHAVIOR_INDEX: Int = 1

    @JvmField val PHYSICS2_BEHAVIOR_INDEX: Int = 2

    @JvmField val TOPDOWNMOVEMENT_BEHAVIOR_INDEX: Int = this.PHYSICS2_BEHAVIOR_INDEX + 1

    @JvmField val SPRITEPROJECTION_BEHAVIOR_INDEX: Int = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1

    @JvmField val MAX: Int = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1

    open fun getInstance(index: Int): GDBehavior {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance()
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance()
        } else {
            throw RuntimeException()
        }
        throw IllegalStateException()
    }

}


