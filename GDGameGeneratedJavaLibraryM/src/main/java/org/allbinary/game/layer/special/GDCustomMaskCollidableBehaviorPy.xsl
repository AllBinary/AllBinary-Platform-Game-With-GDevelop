<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from org.allbinary.game.collision.CollidableBaseBehavior import CollidableBaseBehavior


@java_inherited_overloads
class GDCustomMaskCollidableBehavior(CollidableBaseBehavior):
    def _java_defaults(self):
        vars(self).setdefault("stringUtil", None)
        vars(self).setdefault("rectangleCollisionUtil", None)
        vars(self).setdefault("conditionWIthGroupActions", None)
        vars(self).setdefault("COLLISION_MASK_COLOR", None)
        vars(self).setdefault("basicColorUtil", None)

    def _init_fields(self) -&gt; None:
        from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
        from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.rectangleCollisionUtil: RectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        if "conditionWIthGroupActions" not in vars(self): self.conditionWIthGroupActions: GDConditionWithGroupActions = None
        self.COLLISION_MASK_COLOR: BasicColor = BasicColorFactory.getInstance().YELLOW
        self.basicColorUtil: BasicColorSetUtil = BasicColorSetUtil.getInstance()
    

    def __init__(self, collidableBehavior: GDConditionWithGroupActions, collidable: bool) -&gt; None:
        __class__._java_defaults(self)
        super().__init__(collidable)
        __class__._init_fields(self)
        self.conditionWIthGroupActions = collidableBehavior
    

    def update(self) -&gt; None:
        raise RuntimeError(self.commonStrings.NOT_IMPLEMENTED)
    

    def isCollision(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) -&gt; bool:
        if ownerLayer is collisionLayer:
            return False
        frame = ownerLayer.getIndexedAnimationInterface().getFrame()
        mask = ownerLayer.rectangleArrayOfArrays[ownerLayer.gdObject.animation][frame]
        origin = mask.getPoint()
        owner = ownerLayer.getViewPosition()
        left = owner.getX() + origin.getX()
        right = left + mask.getWidth()
        view = collisionLayer.getViewPosition()
        otherLeft = view.getX()
        if java_predicate(collisionLayer, "hasCollisionMask"):
            frame2 = collisionLayer.getIndexedAnimationInterface().getFrame()
            other = collisionLayer.rectangleArrayOfArrays[collisionLayer.gdObject.animation][frame2]
            otherPoint = other.getPoint()
            otherLeft += otherPoint.getX()
            otherRight = otherLeft + other.getWidth()
            if right &lt; otherLeft or otherRight &lt; left:
                return False
            otherTop = view.getY() + otherPoint.getY()
            otherBottom = otherTop + other.getHeight()
        else:
            otherRight = otherLeft + collisionLayer.getWidth()
            if right &lt; otherLeft or otherRight &lt; left:
                return False
            otherTop = view.getY()
            otherBottom = otherTop + collisionLayer.getHeight()
        top = owner.getY() + origin.getY()
        return self.rectangleCollisionUtil.isCollision(left, top, right, top + mask.getHeight(), otherLeft, otherTop, otherRight, otherBottom)

    def isCollision2(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) -&gt; bool:
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        if ownerLayer is collisionLayer:
            return False
        customGameLayer: GDCustomGameLayer = (collisionLayer)
        if (customGameLayer.getCollidableInferface()).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0:
            if ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]:
                collisionMackCustomGameLayer: GDCustomGameLayer = ownerLayer
                frame: int = collisionMackCustomGameLayer.getIndexedAnimationInterface().getFrame()
                ownerMaskRectangle: Rectangle = collisionMackCustomGameLayer.rectangleArrayOfArrays[collisionMackCustomGameLayer.gdObject.animation][frame]
                ownerMaskPoint: GPoint = ownerMaskRectangle.getPoint()
                ownerViewPosition: ViewPositionBase = ownerLayer.getViewPosition()
                ownerViewX: int = ownerViewPosition.getX()
                ownerViewY: int = ownerViewPosition.getY()
                viewPosition: ViewPositionBase = customGameLayer.getViewPosition()
                viewX: int = viewPosition.getX()
                viewY: int = viewPosition.getY()
                if java_predicate(customGameLayer, "hasCollisionMask"):
                    frame2: int = customGameLayer.getIndexedAnimationInterface().getFrame()
                    maskRectangle: Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2]
                    maskPoint: GPoint = maskRectangle.getPoint()
                    return self.rectangleCollisionUtil.isCollision(ownerViewX + ownerMaskPoint.getX(), ownerViewY + ownerMaskPoint.getY(), ownerViewX + ownerMaskPoint.getX() + ownerMaskRectangle.getWidth(), ownerViewY + ownerMaskPoint.getY() + ownerMaskRectangle.getHeight(), viewX + maskPoint.getX(), viewY + maskPoint.getY(), viewX + maskPoint.getX() + maskRectangle.getWidth(), viewY + maskPoint.getY() + maskRectangle.getHeight())
                else:
                    return self.rectangleCollisionUtil.isCollision(ownerViewX + ownerMaskPoint.getX(), ownerViewY + ownerMaskPoint.getY(), ownerViewX + ownerMaskPoint.getX() + ownerMaskRectangle.getWidth(), ownerViewY + ownerMaskPoint.getY() + ownerMaskRectangle.getHeight(), viewX, viewY, viewX + customGameLayer.getWidth(), viewY + customGameLayer.getHeight())
        else:
            pass
        return False
    

    # throws Exception
    def collide(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) -&gt; None:
        from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.game.layout.GDNode import GDNode
        if java_predicate((collisionLayer), "isDestroyed"):
            return
        if java_predicate((ownerLayer), "isDestroyed"):
            return
        if self.conditionWIthGroupActions.groupWithActionsList.size() &gt; 0:
            groupInterfaceArray: list[Group] = collisionLayer.getGroupInterface()
            size: int = len(groupInterfaceArray)
            indexOfGroup: int = 0
            node: GDNode = None
            for index in range(0, size):
                indexOfGroup = self.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index])
                if indexOfGroup &gt;= 0:
                    node = (self.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup))
                    if True:
                        raise RuntimeError()
                    tempGameLayerUtil: TempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil.clear()
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2()
        else:
            pass
    

    def isCollisionInterface(self, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) -&gt; bool:
        from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        ForcedLogUtil.log("No Longer Used", self)
        return False
    

    # throws Exception
    def collideInterface(self, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) -&gt; None:
        from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        ForcedLogUtil.log("No Longer Used", self)
    

    def paint(self, ownerLayer: CollidableCompositeLayer, graphics: Graphics) -&gt; None:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.Rectangle import Rectangle
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        try:
            customGameLayer: GDCustomGameLayer = ownerLayer
            frame: int = customGameLayer.getIndexedAnimationInterface().getFrame()
            ownerMaskRectangle: Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
            ownerMaskPoint: GPoint = ownerMaskRectangle.getPoint()
            viewPosition: ViewPositionBase = ownerLayer.getViewPosition()
            viewX: int = viewPosition.getX()
            viewY: int = viewPosition.getY()
            self.basicColorUtil.setBasicColorP(graphics, self.COLLISION_MASK_COLOR)
            graphics.drawRect(viewX + ownerMaskPoint.getX(), viewY + ownerMaskPoint.getY(), ownerMaskRectangle.getWidth(), ownerMaskRectangle.getHeight())
        except Exception as e:
            self.logUtil.put((self.commonStrings.EXCEPTION if self.commonStrings.EXCEPTION is not None else "null") + (_js if (_js := ownerLayer.getName()) is not None else "null"), self, self.commonStrings.CONSTRUCTOR, e)
    

    def toString(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer, stringBuilder: StringMaker) -&gt; str:
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.logic.string.StringMaker import StringMaker
        size: int = len(ownerLayer.getGroupInterface())
        for index in range(0, size):
            stringBuilder.append(self.stringUtil.toString(ownerLayer.getGroupInterface()[index]))
        stringBuilder.append(" != ")
        size = len(collisionLayer.getGroupInterface())
        for index in range(0, size):
            stringBuilder.append(self.stringUtil.toString(collisionLayer.getGroupInterface()[index]))
        return str(stringBuilder)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.identification.GroupInterface import GroupInterface
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
# from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.view.ViewPositionBase import ViewPositionBase
# from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory


</xsl:text>
</xsl:template>
</xsl:stylesheet>
