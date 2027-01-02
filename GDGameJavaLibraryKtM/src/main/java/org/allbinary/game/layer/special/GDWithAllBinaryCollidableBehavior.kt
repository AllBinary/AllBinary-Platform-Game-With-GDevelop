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

import org.allbinary.game.collision.CollidableBaseBehavior
import org.allbinary.game.layer.CollidableCompositeLayer
import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
import org.allbinary.logic.communication.log.ForcedLogUtil
import org.allbinary.game.layout.GDNode
import org.allbinary.game.identification.Group
import org.allbinary.logic.string.StringMaker
import org.allbinary.logic.string.StringUtil

open class GDWithAllBinaryCollidableBehavior : CollidableBaseBehavior {
    @get:JvmName("conditionWIthGroupActions_get") @set:JvmName("conditionWIthGroupActions_set") lateinit var conditionWIthGroupActions: GDConditionWithGroupActions

    constructor(collidableBehavior: GDConditionWithGroupActions, collidable: Boolean) : super(collidable) {
        this.conditionWIthGroupActions = collidableBehavior
    }

    private val IS_COLLISION: String = "isCollision"

    public override fun isCollision(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer): Boolean {
        val gdWithAllBinaryCollidableBehavior: GDWithAllBinaryCollidableBehavior = collisionLayer.getCollidableInferface() as GDWithAllBinaryCollidableBehavior
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            if (ownerLayer.getGroupInterface()[0] !== collisionLayer.getGroupInterface()[0]) {
                if (ownerLayer !== collisionLayer) {
                    return super.isCollision(ownerLayer, collisionLayer)
                }
            }
        } else {
        }
        return false
    }

    public override fun collide(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) {
        if ((collisionLayer as CollidableDestroyableDamageableLayer).isDestroyed()) {
            return
        }
        if ((ownerLayer as CollidableDestroyableDamageableLayer).isDestroyed()) {
            return
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            val groupInterfaceArray: Array<Group?> = collisionLayer.getGroupInterface()
            val size: Int = groupInterfaceArray.size
            var indexOfGroup: Int = 0
            var node: GDNode? = null
            var index: Int = 0
            while (index < size) {
                indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index]!!)
                if (indexOfGroup >= 0) {
                    node = this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup) as GDNode
                    val tempGameLayerUtil: TempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil.clear()
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2()
                }
                index++
            }
        } else {
        }
    }

    public override fun isCollisionInterface(ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface): Boolean {
        ForcedLogUtil.log("No Longer Used", this)
        return false
    }

    public override fun collideInterface(ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("No Longer Used", this)
    }

    open fun toString(ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer, stringBuilder: StringMaker): String {
        val stringUtil: StringUtil = StringUtil.getInstance()
        var size: Int = ownerLayer.getGroupInterface().size
        var index: Int = 0
        while (index < size) {
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]))
            index++
        }
        stringBuilder.append(" != ")
        size = collisionLayer.getGroupInterface().size
        var index_1: Int = 0
        while (index_1 < size) {
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index_1]))
            index_1++
        }
        return stringBuilder.toString()
    }

}


