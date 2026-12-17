# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name GDWithAllBinaryCollidableBehavior
extends CollidableBaseBehavior

const jinterfaces_GDWithAllBinaryCollidableBehavior = " "
const jclassname_GDWithAllBinaryCollidableBehavior = "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior"
var conditionWIthGroupActions = null
var IS_COLLISION_pGDWithAllBinaryCollidableBehavior = "isCollision"

func jfields_GDWithAllBinaryCollidableBehavior():
    return self

func jinit_GDWithAllBinaryCollidableBehavior_2(collidableBehavior, collidable):
    super.jinit_CollidableBaseBehavior_1(collidable)
    self.jfields_GDWithAllBinaryCollidableBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.conditionWIthGroupActions = collidableBehavior
    return self

func isCollision_2(ownerLayer, collisionLayer):
    var gdWithAllBinaryCollidableBehavior = (collisionLayer.getCollidableInferface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size_0() > 0):
        if not J.jsame(ownerLayer.getGroupInterface_0()[0], collisionLayer.getGroupInterface_0()[0]):
            if not J.jsame(ownerLayer, collisionLayer):
                return super.isCollision_2(ownerLayer, collisionLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func collide_2(ownerLayer, collisionLayer):
    if (collisionLayer).isDestroyed_0():
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (ownerLayer).isDestroyed_0():
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.conditionWIthGroupActions.groupWithActionsList.size_0() > 0):
        var groupInterfaceArray = collisionLayer.getGroupInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var size = J.jlen(groupInterfaceArray)
        var indexOfGroup = 0
        var node = null
        if true:
            var index = 0
            while (index < size):
                indexOfGroup = J.d_indexOf_1(self.conditionWIthGroupActions.groupWithActionsList, groupInterfaceArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (indexOfGroup >= 0):
                    node = (self.conditionWIthGroupActions.actionForGroupsList.get_1(indexOfGroup))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var tempGameLayerUtil = TempGameLayerUtil.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    tempGameLayerUtil.clear_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface):
    ForcedLogUtil.log_2("No Longer Used", self)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface):
    ForcedLogUtil.log_2("No Longer Used", self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_3(ownerLayer, collisionLayer, stringBuilder):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(ownerLayer.getGroupInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            stringBuilder.append_1(stringUtil.toString_1(ownerLayer.getGroupInterface_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuilder.append_1(" != ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    size = J.jlen(collisionLayer.getGroupInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            stringBuilder.append_1(stringUtil.toString_1(collisionLayer.getGroupInterface_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuilder)

