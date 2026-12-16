/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.special

import _root_.org.allbinary.game.collision.CollidableBaseBehavior
import _root_.org.allbinary.game.collision.CollidableInterfaceCompositeInterface
import _root_.org.allbinary.game.identification.Group
import _root_.org.allbinary.game.identification.GroupInterface
import _root_.org.allbinary.game.layer.CollidableCompositeLayer
import _root_.org.allbinary.game.layout.GDNode
import _root_.org.allbinary.logic.communication.log.ForcedLogUtil
import _root_.org.allbinary.logic.string.StringMaker
import _root_.org.allbinary.logic.string.StringUtil

/**  *  * @author User  */
class GDWithAllBinaryCollidableBehavior(param_collidableBehavior : GDConditionWithGroupActions, param_collidable : Boolean) extends CollidableBaseBehavior(param_collidable) {

    //protected final LogUtil logUtil = LogUtil.getInstance();
    var conditionWIthGroupActions : GDConditionWithGroupActions = scala.compiletime.uninitialized

    private val IS_COLLISION : String = "isCollision"

    //Constructor
    {
        val collidableBehavior : GDConditionWithGroupActions = param_collidableBehavior
        val collidable : Boolean = param_collidable
        this.conditionWIthGroupActions = collidableBehavior
    }

    // TODO TWB Special Super Efficient Collision Processing
    override def isCollision(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Boolean = {
        //        }
        val gdWithAllBinaryCollidableBehavior : GDWithAllBinaryCollidableBehavior = (collisionLayer.getCollidableInferface().asInstanceOf[GDWithAllBinaryCollidableBehavior])
        //if(this.collidableBehavior.groupCollisionList.size() > 0) {
        if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            //logUtil.put(stringBuilder.append(this.ownerLayer.getGroupInterface()[0]).append(" != ").append(collisionLayer.getGroupInterface()[0]).toString(), this, IS_COLLISION);
            if (ownerLayer.getGroupInterface()(0) ne collisionLayer.getGroupInterface()(0)) {
                //logUtil.put(this.toString(collisionLayer, stringBuilder), this, "isCollision - super");
                if (ownerLayer ne collisionLayer) {
                    return super.isCollision(ownerLayer, collisionLayer)
                }
            }
        } else {
        }
        return false
    }

    //public void collide(CollidableDestroyableDamageableTeamLayer collisionLayer)
    override def collide(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer) : Unit = {
        if ((collisionLayer.asInstanceOf[CollidableDestroyableDamageableLayer]).isDestroyed()) {
            return
        }
        if ((ownerLayer.asInstanceOf[CollidableDestroyableDamageableLayer]).isDestroyed()) {
            return
        }
        if (this.conditionWIthGroupActions.groupWithActionsList.size() > 0) {
            //logUtil.put(stringBuilder.append(COLLIDE).append(commonSeps.COLON).append(this.ownerLayer.getName()).append(commonSeps.COLON).append(collisionLayer.getName()).toString(), this, COLLIDE);
            val groupInterfaceArray : Array[Group] = collisionLayer.getGroupInterface()
            //final GroupInterface[] groupInterfaceArray = this.ownerLayer.getGroupInterface();
            val size : Int = groupInterfaceArray.length
            var indexOfGroup : Int = 0
            var node : GDNode = null

            {
                var index : Int = 0
                while (index < size) {
                    indexOfGroup = this.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray(index))
                    //                logUtil.put(this.toString(collisionLayer, stringBuilder), this, COLLIDE);
                    if (indexOfGroup >= 0) {
                        //logUtil.put("groupIndex: " + indexOfGroup, this, COLLIDE);
                        node = (this.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup).asInstanceOf[GDNode])
                        val tempGameLayerUtil : TempGameLayerUtil = TempGameLayerUtil.getInstance()
                        tempGameLayerUtil.clear()
                        tempGameLayerUtil.gameLayerArray(0) = ownerLayer
                        tempGameLayerUtil.gameLayerArray(1) = collisionLayer
                        //node.processGD(ownerLayer, collisionLayer);
                        tempGameLayerUtil.clear2()
                    }
                    index += 1
                }
            }
        } else {
        }
    }

    override def isCollisionInterface(ownerLayer : CollidableCompositeLayer, collidableInterfaceCompositeInterface : CollidableInterfaceCompositeInterface) : Boolean = {
        ForcedLogUtil.log("No Longer Used", this)
        return false
    }

    override def collideInterface(ownerLayer : CollidableCompositeLayer, collidableInterfaceCompositeInterface : CollidableInterfaceCompositeInterface) : Unit = {
        ForcedLogUtil.log("No Longer Used", this)
    }

    def toString(ownerLayer : CollidableCompositeLayer, collisionLayer : CollidableCompositeLayer, stringBuilder : StringMaker) : String = {
        val stringUtil : StringUtil = StringUtil.getInstance()
        var size : Int = ownerLayer.getGroupInterface().length

        {
            var index : Int = 0
            while (index < size) {
                stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()(index)))
                index += 1
            }
        }
        stringBuilder.append(" != ")
        size = collisionLayer.getGroupInterface().length

        {
            var index : Int = 0
            while (index < size) {
                stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()(index)))
                index += 1
            }
        }
        return stringBuilder.toString()
    }

}

object GDWithAllBinaryCollidableBehavior {
}


