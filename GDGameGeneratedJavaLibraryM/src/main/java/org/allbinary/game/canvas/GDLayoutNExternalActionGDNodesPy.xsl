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
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#LayoutExternalAction name=Phase1
class GD0ExternalAction0GDNodes:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
        self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
        self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
        self.abeClientInformation: AbeClientInformationInterface = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        self.scale: float = GD0LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = 1.0

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -&gt; GD0ExternalAction0GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0ExternalAction0GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0ExternalAction0GDNodes.instance = GD0ExternalAction0GDNodes()
        return GD0ExternalAction0GDNodes.instance
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
# from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
# from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.canvas.GDGlobalsGDObjectsFactory import GDGlobalsGDObjectsFactory
# from org.allbinary.game.canvas.GDGlobalsGDResources import GDGlobalsGDResources
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD0ExternalAction0GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0ExternalAction0GDNodes, "instance", _GD0ExternalAction0GDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#LayoutExternalAction name=Phase1
class GD0ExternalAction1GDNodes:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
        self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
        self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
        self.abeClientInformation: AbeClientInformationInterface = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        self.scale: float = GD0LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = 1.0

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -&gt; GD0ExternalAction1GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0ExternalAction1GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0ExternalAction1GDNodes.instance = GD0ExternalAction1GDNodes()
        return GD0ExternalAction1GDNodes.instance
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
# from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
# from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory
# from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
# from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.canvas.GDGlobalsGDObjectsFactory import GDGlobalsGDObjectsFactory
# from org.allbinary.game.canvas.GDGlobalsGDResources import GDGlobalsGDResources
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD0ExternalAction1GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0ExternalAction1GDNodes, "instance", _GD0ExternalAction1GDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#LayoutExternalAction name=Title
class GD1ExternalAction0GDNodes:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
        from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
        self.imageResources: GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance()
        self.resources: GD1SpecialAnimationGDResources = GD1SpecialAnimationGDResources.getInstance()
        self.abeClientInformation: AbeClientInformationInterface = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        self.scale: float = GD1LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -&gt; GD1ExternalAction0GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1ExternalAction0GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1ExternalAction0GDNodes.instance = GD1ExternalAction0GDNodes()
        return GD1ExternalAction0GDNodes.instance
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
# from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources
# from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.canvas.GDGlobalsGDObjectsFactory import GDGlobalsGDObjectsFactory
# from org.allbinary.game.canvas.GDGlobalsGDResources import GDGlobalsGDResources
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD1ExternalAction0GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1ExternalAction0GDNodes, "instance", _GD1ExternalAction0GDNodes_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#LayoutExternalAction name=Title
class GD1ExternalAction1GDNodes:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
        from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources
        from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
        from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
        from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
        from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
        from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        from org.allbinary.game.layout.GDUtil import GDUtil
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.EMPTY_STRING: str = self.stringUtil.EMPTY_STRING
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.basicColorUtil: BasicColorUtil = BasicColorUtil.getInstance()
        self.smallBasicColorCacheFactory: SmallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        self.pointFactory: PointFactory = PointFactory.getInstance()
        self.gameTickTimeDelayHelper: GameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        self.gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        self.smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        self.gameGlobalsFactory: GameGlobalsFactory = GameGlobalsFactory.getInstance()
        self.gdBehaviorUtil: GDBehaviorUtil = GDBehaviorUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.gdExtensionGDNodes: GDExtensionGDNodes = GDExtensionGDNodes.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
        self.imageResources: GD1SpecialAnimationImageResources = GD1SpecialAnimationImageResources.getInstance()
        self.resources: GD1SpecialAnimationGDResources = GD1SpecialAnimationGDResources.getInstance()
        self.abeClientInformation: AbeClientInformationInterface = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        self.scale: float = GD1LayoutUtil.getInstance().scale
        self.halfScale: float = (self.scale) / 2.0
        self.scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -&gt; GD1ExternalAction1GDNodes:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1ExternalAction1GDNodes.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1ExternalAction1GDNodes.instance = GD1ExternalAction1GDNodes()
        return GD1ExternalAction1GDNodes.instance
# from javax.microedition.lcdui.Graphics import Graphics
# from javax.microedition.lcdui.Image import Image
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.json.me.JSONTokener import JSONTokener
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
# from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
# from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
# from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory
# from org.allbinary.game.canvas.GD1SpecialAnimationGDResources import GD1SpecialAnimationGDResources
# from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
# from org.allbinary.game.canvas.GD1SpecialAnimationImageResources import GD1SpecialAnimationImageResources
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.canvas.GDGlobalsGDObjectsFactory import GDGlobalsGDObjectsFactory
# from org.allbinary.game.canvas.GDGlobalsGDResources import GDGlobalsGDResources
# from org.allbinary.game.configuration.persistance.GDStructure import GDStructure
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing import GDRectOnlyPrimitiveDrawing
# from org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly import GDPrimitiveDrawingLinesOnly
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
# from org.allbinary.game.layer.behavior.GDBehaviorUtil import GDBehaviorUtil
# from org.allbinary.game.layout.GDObjectFactory import GDObjectFactory
# from org.allbinary.game.layer.behavior.PathFindingBehavior import PathFindingBehavior
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.color.SmallBasicColorCacheFactory import SmallBasicColorCacheFactory
# from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
# from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.media.audio.PlayerComposite import PlayerComposite
# from org.allbinary.media.audio.Sound import Sound
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
# from org.allbinary.logic.io.file.FileSystem import FileSystem
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
# from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
# from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
# from org.allbinary.game.layout.GDUtil import GDUtil


def _GD1ExternalAction1GDNodes_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1ExternalAction1GDNodes, "instance", _GD1ExternalAction1GDNodes_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
