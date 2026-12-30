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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory


@java_inherited_overloads
class GDCustomGameLayerFactory(GDGameLayerFactory):
    def _java_defaults(self):
        vars(self).setdefault("primitiveDrawingAnimationFactory", None)
        vars(self).setdefault("width", 0)
        vars(self).setdefault("height", 0)

    def _init_fields(self) -&gt; None:
        if "primitiveDrawingAnimationFactory" not in vars(self): self.primitiveDrawingAnimationFactory: AnimationInterfaceFactoryInterface = None
        if "width" not in vars(self): self.width: int = 0
        if "height" not in vars(self): self.height: int = 0
    

    def __init__(self, primitiveDrawingAnimationFactory: AnimationInterfaceFactoryInterface, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: list[Group], behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface], proceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface], layerInfo: Rectangle, rectangleArrayOfArrays: list[list[Rectangle]], animationBehaviorFactory: GDAnimationBehaviorBaseFactory) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.util.BasicArrayList import BasicArrayList
        super().__init__(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, True)
        __class__._init_fields(self)
        self.primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory
        self.width = layerInfo.getWidth()
        self.height = layerInfo.getHeight()
    

    # throws Exception
    def create(self, layoutIndex: int, name: str, gdObject: GDObject, scaleX: float, scaleY: float, collidableBehavior: GDConditionWithGroupActions) -&gt; GDGameLayer:
        from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
        from org.allbinary.game.layer.special.GDCustomCollidableBehavior import GDCustomCollidableBehavior
        from org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior import GDCustomMaskCollidableBehavior
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.string.StringUtil import StringUtil
        if not (name.startswith(gdObject.name)):
            stringUtil: StringUtil = StringUtil.getInstance()
            self.logUtil.put(str(StringMaker().append(name).append(" 0GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(len(self.animationInterfaceFactoryInterfaceArray)).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(stringUtil.toString(self.animationInterfaceFactoryInterfaceArray[0]))), self, "create", Exception())
        gdObjectWidth: int = gdObject.Width(None)
        gdObjectHeight: int = gdObject.Height(None)
        if gdObjectWidth != 0 and gdObjectHeight != 0 and (self.width != gdObjectWidth or self.height != gdObjectHeight):
            self.layerInfo.setWidth(gdObjectWidth)
            self.layerInfo.setHeight(gdObjectHeight)
        else:
            self.layerInfo.setWidth(self.width)
            self.layerInfo.setHeight(self.height)
        rectangle: Rectangle = self.init(gdObject, scaleX, scaleY)
        gameLayer: GDCustomGameLayer = GDCustomGameLayer(layoutIndex, self.primitiveDrawingAnimationFactory.getInstance(0), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, RemoteInfo.REMOTE_INFO, self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, gdObject, self.animationBehaviorFactory.create(), self.resetAnimationBehavior)
        if java_predicate(gameLayer, "hasCollisionMask"):
            gameLayer.setCollidableInferface(GDCustomMaskCollidableBehavior(collidableBehavior, True))
        else:
            gameLayer.setCollidableInferface(GDCustomCollidableBehavior(collidableBehavior, True))
        return gameLayer
    

    def init(self, gdObject: GDObject, scaleX: float, scaleY: float) -&gt; Rectangle:
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        gdObject.updateScale(scaleX, scaleY)
        rectangle: Rectangle = Rectangle(PointFactory.getInstance().ZERO_ZERO, int((self.layerInfo.getWidth() * scaleX)), int((self.layerInfo.getHeight() * scaleY)))
        return rectangle
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.layer.special.GDCustomCollidableBehavior import GDCustomCollidableBehavior
# from org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior import GDCustomMaskCollidableBehavior
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil


</xsl:text>
</xsl:template>
</xsl:stylesheet>
