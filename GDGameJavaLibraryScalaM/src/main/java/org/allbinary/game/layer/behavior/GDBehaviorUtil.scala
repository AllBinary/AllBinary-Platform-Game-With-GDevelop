/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior


/**  *  * @author User  */
class GDBehaviorUtil {
    import _root_.org.allbinary.game.layer.behavior.GDBehaviorUtil.{*}

    //public final String PATHFINDING_BEHAVIOR = "PathfindingBehavior::PathfindingBehavior";
    val PATHFINDING_BEHAVIOR_INDEX : Int = 0

    val DRAGGABLE_BEHAVIOR_INDEX : Int = 1

    val PHYSICS2_BEHAVIOR_INDEX : Int = 2

    val TOPDOWNMOVEMENT_BEHAVIOR_INDEX : Int = this.PHYSICS2_BEHAVIOR_INDEX + 1

    val SPRITEPROJECTION_BEHAVIOR_INDEX : Int = this.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1

    val MAX : Int = this.SPRITEPROJECTION_BEHAVIOR_INDEX + 1

    def getInstance(index : Int) : GDBehavior = {
        if (index == this.PATHFINDING_BEHAVIOR_INDEX) {
            return PathFindingBehavior.getInstance()
        } else if (index == this.DRAGGABLE_BEHAVIOR_INDEX) {
            return DraggableBehavior.getInstance()
        } else {
            throw new RuntimeException()
        }
        throw new IllegalStateException()
    }

}

object GDBehaviorUtil {
    private val instance : GDBehaviorUtil = new GDBehaviorUtil()

    /**      * @return the behaviorTracker      */
    def getInstance() : GDBehaviorUtil = {
        return GDBehaviorUtil.instance
    }

}


