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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.game.behavior.topview.TopViewCharacterInterface import TopViewCharacterInterface as org_allbinary_game_behavior_topview_TopViewCharacterInterface
from org.allbinary.game.layer.GDGameLayer import GDGameLayer


@java_inherited_overloads
class GDCustomGameLayer(*java_bases(GDGameLayer, org_allbinary_game_behavior_topview_TopViewCharacterInterface)):
    def _java_defaults(self):
        vars(self).setdefault("basicGeographicMapUtil", None)
        vars(self).setdefault("gdBehaviorUtil", None)
        vars(self).setdefault("gdUtil", None)
        vars(self).setdefault("gameGlobals", None)
        vars(self).setdefault("groupCommonFactory", None)
        vars(self).setdefault("scale", 0.0)

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.identification.GroupCommonFactory import GroupCommonFactory
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
        self.basicGeographicMapUtil: BasicGeographicMapUtil = BasicGeographicMapUtil.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.groupCommonFactory: GroupCommonFactory = GroupCommonFactory.getInstance()
        if "scale" not in vars(self): self.scale: float = 0.0
    

    def __init__(self, layoutIndex: int, primitiveDrawing: Animation, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, behaviorList: BasicArrayList, remoteInfo: RemoteInfo, groupInterface: list[Group], gdName: str, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface], proceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface], layerInfo: Rectangle, rectangleArrayOfArrays: list[list[Rectangle]], gdObject: GDObject, animationBehavior: GDAnimationBehaviorBase, resetAnimationBehavior: bool) -&gt; None:
        __class__._java_defaults(self)
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.animation.Animation import Animation
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.view.ViewPosition import ViewPosition
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        super().__init__(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, VelocityProperties(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior)
        __class__._init_fields(self)
        features: Features = Features.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        isThreed: bool = False
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D):
            isThreed = True
        if layoutIndex == 0:
            self.handleLayout0()
            self.scale = GDConfig.getInstance().getScaleThreed(GD0LayoutUtil.getInstance().scale)
        if layoutIndex == 1:
            self.handleLayout1()
            self.scale = GDConfig.getInstance().getScaleThreed(GD1LayoutUtil.getInstance().scale)
    

    def onMeasure(self) -&gt; None:
        from org.allbinary.animation.text.TextInterface import TextInterface
        textInterface: TextInterface = (self.initIndexedAnimationInterfaceArrayP[0])
        setattr(self.gdObject, "width", int((java_fdiv(textInterface.getWidth(), self.scale))))
        setattr(self.gdObject, "height", textInterface.getFontHeight())
        self.setWidth(self.gdObject.width)
        self.setHeight(self.gdObject.height)
    

    def upp(self) -&gt; None:
        pass
    

    def leftp(self) -&gt; None:
        pass
    

    def rightp(self) -&gt; None:
        pass
    

    # throws Exception
    def reset(self) -&gt; None:
        pass
    

    def terrainMove(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], dx: int, dy: int) -&gt; None:
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        pass
    

    # throws Exception
    def terrainEvent(self, dx: int, dy: int, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) -&gt; None:
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        pass
    

    def setValue(self, value: int) -&gt; None:
        from org.allbinary.game.layer.form.GDSliderAnimationBehavior import GDSliderAnimationBehavior
        (self.getDimensionalBehavior().getAnimationBehavior()).setValue(value)
    

    def Value(self) -&gt; int:
        from org.allbinary.game.layer.form.GDSliderAnimationBehavior import GDSliderAnimationBehavior
        return (self.getDimensionalBehavior().getAnimationBehavior()).Value()
    

    def handleLayout0(self) -&gt; None:
        pass
    

    def handleLayout1(self) -&gt; None:
        pass
# from javax.microedition.lcdui.Canvas import Canvas
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.game.TiledLayer import TiledLayer
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.Animation import Animation
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.IndexedAnimationInterface import IndexedAnimationInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.animation.text.TextInterface import TextInterface
# from org.allbinary.direction.Direction import Direction
# from org.allbinary.direction.DirectionFactory import DirectionFactory
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.GameTypeFactory import GameTypeFactory
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.identification.GroupCommonFactory import GroupCommonFactory
# from org.allbinary.game.layer.form.GDSliderAnimationBehavior import GDSliderAnimationBehavior
# from org.allbinary.game.layer.form.GDTextInputAnimationBehavior import GDTextInputAnimationBehavior
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
# from org.allbinary.game.input.GameInputProcessorUtil import GameInputProcessorUtil
# from org.allbinary.game.input.GameKeyEventSourceInterface import GameKeyEventSourceInterface
# from org.allbinary.game.input.InputFactory import InputFactory
# from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
# from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
# from org.allbinary.game.input.event.GameKeyEventHandler import GameKeyEventHandler
# from org.allbinary.game.layer.special.Special1GameInputProcessor import Special1GameInputProcessor
# from org.allbinary.game.layer.special.Special2GameInputProcessor import Special2GameInputProcessor
# from org.allbinary.game.layer.special.SpecialFireGameInputProcessor import SpecialFireGameInputProcessor
# from org.allbinary.game.layer.special.SpecialLeftGameInputProcessor import SpecialLeftGameInputProcessor
# from org.allbinary.game.layer.special.SpecialRightGameInputProcessor import SpecialRightGameInputProcessor
# from org.allbinary.game.layer.special.SpecialUpGameInputProcessor import SpecialUpGameInputProcessor
# from org.allbinary.game.layer.special.TempMapMovementBehavior import TempMapMovementBehavior
# from org.allbinary.game.layer.special.TempMovementBehaviorFactory import TempMovementBehaviorFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
# from org.allbinary.game.physics.acceleration.BasicAccelerationProperties import BasicAccelerationProperties
# from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
# from org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition import StaticTileLayerIntoPositionViewPosition
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
# from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
# from org.allbinary.media.graphics.geography.map.GeographicMapEventHandler import GeographicMapEventHandler
# from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.view.ViewPosition import ViewPosition
# from org.allbinary.view.ViewPositionBase import ViewPositionBase
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil


</xsl:text>
</xsl:template>
</xsl:stylesheet>
