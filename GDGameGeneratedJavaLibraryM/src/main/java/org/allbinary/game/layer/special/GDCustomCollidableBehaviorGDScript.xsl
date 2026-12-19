<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name GDCustomCollidableBehavior
extends CollidableBaseBehavior

const jinterfaces_GDCustomCollidableBehavior = " "
const jclassname_GDCustomCollidableBehavior = "org.allbinary.game.layer.special.GDCustomCollidableBehavior"
var stringUtil_pGDCustomCollidableBehavior = null
var conditionWIthGroupActions = null

func jfields_GDCustomCollidableBehavior():
    self.stringUtil_pGDCustomCollidableBehavior = StringUtil.getInstance_0()
    return self

func jinit_GDCustomCollidableBehavior_2(collidableBehavior, collidable):
    super.jinit_CollidableBaseBehavior_1(collidable)
    self.jfields_GDCustomCollidableBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.conditionWIthGroupActions = collidableBehavior
    return self

func isCollision_2(ownerLayer, collisionLayer):
    var collisionMaskCustomGameLayer = (collisionLayer)
    return super.isCollision_2(ownerLayer, collisionLayer)

func isCollision2_2(ownerLayer, collisionLayer):
    if ((collisionLayer.getCollidableInferface_0()).conditionWIthGroupActions.groupWithActionsList.size_0() &gt; 0):
        if not J.jsame(ownerLayer.getGroupInterface_0()[0], collisionLayer.getGroupInterface_0()[0]):
            return super.isCollision_2(ownerLayer, collisionLayer)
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
    if (self.conditionWIthGroupActions.groupWithActionsList.size_0() &gt; 0):
        var groupInterfaceArray = collisionLayer.getGroupInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var size = J.jlen(groupInterfaceArray)
        var indexOfGroup = 0
        var node = null
        if true:
            var index = 0
            while (index &lt; size):
                indexOfGroup = J.d_indexOf_1(self.conditionWIthGroupActions.groupWithActionsList, groupInterfaceArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (indexOfGroup &gt;= 0):
                    node = (self.conditionWIthGroupActions.actionForGroupsList.get_1(indexOfGroup))
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if true:
                        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                        return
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
    var size = J.jlen(ownerLayer.getGroupInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index &lt; size):
            stringBuilder.append_1(self.stringUtil_pGDCustomCollidableBehavior.toString_1(ownerLayer.getGroupInterface_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuilder.append_1(" != ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    size = J.jlen(collisionLayer.getGroupInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index &lt; size):
            stringBuilder.append_1(self.stringUtil_pGDCustomCollidableBehavior.toString_1(collisionLayer.getGroupInterface_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuilder)

</xsl:text>
</xsl:template></xsl:stylesheet>
