<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name GDCustomMaskCollidableBehavior
extends CollidableBaseBehavior

const jinterfaces_GDCustomMaskCollidableBehavior = " "
const jclassname_GDCustomMaskCollidableBehavior = "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior"
var stringUtil_pGDCustomMaskCollidableBehavior = null
var rectangleCollisionUtil_pGDCustomMaskCollidableBehavior = null
var conditionWIthGroupActions = null
var COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior = null
var basicColorUtil = null

func jfields_GDCustomMaskCollidableBehavior():
    self.stringUtil_pGDCustomMaskCollidableBehavior = StringUtil.getInstance_0()
    self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior = RectangleCollisionUtil.getInstance_0()
    self.COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior = BasicColorFactory.getInstance_0().YELLOW
    self.basicColorUtil = BasicColorSetUtil.getInstance_0()
    return self

func jinit_GDCustomMaskCollidableBehavior_2(collidableBehavior, collidable):
    super.jinit_CollidableBaseBehavior_1(collidable)
    self.jfields_GDCustomMaskCollidableBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.conditionWIthGroupActions = collidableBehavior
    return self

func update_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(self.commonStrings.NOT_IMPLEMENTED))
    return

func isCollision_2(ownerLayer, collisionLayer):
    if J.jsame(ownerLayer, collisionLayer):
        return false
    var gameGlobals = GDGameGlobals.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var customGameLayer = (collisionLayer)
    var collisionMaskCustomGameLayer2 = ownerLayer
    var frame = collisionMaskCustomGameLayer2.getIndexedAnimationInterface_0().getFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var ownerMaskRectangle = collisionMaskCustomGameLayer2.rectangleArrayOfArrays[collisionMaskCustomGameLayer2.gdObject.animation][frame]
    var ownerMaskPoint = ownerMaskRectangle.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var ownerViewPosition = ownerLayer.getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var ownerViewX = ownerViewPosition.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var ownerViewY = ownerViewPosition.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var viewPosition = customGameLayer.getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var viewX = viewPosition.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var viewY = viewPosition.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if customGameLayer.hasCollisionMask_0():
        var frame2 = customGameLayer.getIndexedAnimationInterface_0().getFrame_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2]
        var maskPoint = maskRectangle.getPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior.isCollision_8((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewX + maskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewY + maskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(viewX + maskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + maskRectangle.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(viewY + maskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
    else:
        return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior.isCollision_8((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), viewX, viewY, (((int(viewX + customGameLayer.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewY + customGameLayer.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isCollision2_2(ownerLayer, collisionLayer):
    if J.jsame(ownerLayer, collisionLayer):
        return false
    var customGameLayer = (collisionLayer)
    if ((customGameLayer.getCollidableInferface_0()).conditionWIthGroupActions.groupWithActionsList.size_0() &gt; 0):
        if not J.jsame(ownerLayer.getGroupInterface_0()[0], collisionLayer.getGroupInterface_0()[0]):
            var collisionMackCustomGameLayer = ownerLayer
            var frame = collisionMackCustomGameLayer.getIndexedAnimationInterface_0().getFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var ownerMaskRectangle = collisionMackCustomGameLayer.rectangleArrayOfArrays[collisionMackCustomGameLayer.gdObject.animation][frame]
            var ownerMaskPoint = ownerMaskRectangle.getPoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var ownerViewPosition = ownerLayer.getViewPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var ownerViewX = ownerViewPosition.getX_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var ownerViewY = ownerViewPosition.getY_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var viewPosition = customGameLayer.getViewPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var viewX = viewPosition.getX_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var viewY = viewPosition.getY_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if customGameLayer.hasCollisionMask_0():
                var frame2 = customGameLayer.getIndexedAnimationInterface_0().getFrame_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2]
                var maskPoint = maskRectangle.getPoint_0()
                if JThrowable.any_pending and JThrowable.pending != null: return false
                return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior.isCollision_8((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewX + maskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewY + maskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(viewX + maskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + maskRectangle.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(viewY + maskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
            else:
                return self.rectangleCollisionUtil_pGDCustomMaskCollidableBehavior.isCollision_8((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int((((int(ownerViewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000) + ownerMaskRectangle.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), viewX, viewY, (((int(viewX + customGameLayer.getWidth_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewY + customGameLayer.getHeight_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000))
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

func paint_2(ownerLayer, graphics):
    while true:
        var customGameLayer = ownerLayer
        var frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var ownerMaskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        var ownerMaskPoint = ownerMaskRectangle.getPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewPosition = ownerLayer.getViewPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewX = viewPosition.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewY = viewPosition.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.basicColorUtil.setBasicColorP_2(graphics, self.COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: break
        graphics.drawRect_4((((int(viewX + ownerMaskPoint.getX_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(viewY + ownerMaskPoint.getY_0()) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), ownerMaskRectangle.getWidth_0(), ownerMaskRectangle.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs(self.commonStrings.EXCEPTION) + J.jstrs(ownerLayer.getName_0())), self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_3(ownerLayer, collisionLayer, stringBuilder):
    var size = J.jlen(ownerLayer.getGroupInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index &lt; size):
            stringBuilder.append_1(self.stringUtil_pGDCustomMaskCollidableBehavior.toString_1(ownerLayer.getGroupInterface_0()[index]))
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
            stringBuilder.append_1(self.stringUtil_pGDCustomMaskCollidableBehavior.toString_1(collisionLayer.getGroupInterface_0()[index]))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuilder)

</xsl:text>
</xsl:template></xsl:stylesheet>
