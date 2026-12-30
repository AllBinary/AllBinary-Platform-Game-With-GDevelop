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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game0CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game0CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game0CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game0CreateInstance.instance = GD0Game0CreateInstance()
        return GD0Game0CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.ShipRectangle.getWidth())
                height: int = int(imageResources.ShipRectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                ShipX: int = java_d2i(tempX)
                ShipY: int = java_d2i(tempY)
                if self.globals.ShipGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.ShipGDGameLayerList.ensureCapacity(1)
                Ship: Ship = self.gdObjectsFactory.ShipGDObjectFactory.get(width, height, self.globals.SHIP_OBJECT_NAME)
                Ship.set(StringUtil.getInstance().EMPTY_STRING, ShipX, ShipY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Ship.customScale = customScale
                index: int = self.globals.ShipGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                ShipGDGameLayer: GDGameLayer = resources.ShipGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.SHIP_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Ship, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                ShipGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.ShipGDGameLayerList.add(ShipGDGameLayer)
                self.globals.ShipGDInstanceGDGameLayerList.add(ShipGDGameLayer)
                ShipGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(ShipGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game0CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game0CreateInstance, "instance", _GD0Game0CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game1CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game1CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game1CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game1CreateInstance.instance = GD0Game1CreateInstance()
        return GD0Game1CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 128
                height: int = 128
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                LeftX: int = java_d2i(tempX)
                LeftY: int = java_d2i(tempY)
                if self.globals.LeftGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.LeftGDGameLayerList.ensureCapacity(1)
                Left: Left = self.gdObjectsFactory.LeftGDObjectFactory.get(width, height, self.globals.LEFT_OBJECT_NAME)
                Left.set(StringUtil.getInstance().EMPTY_STRING, LeftX, LeftY, </xsl:text><xsl:value-of select="$item/zOrder + 600"/><xsl:text>)
                Left.customScale = customScale
                index: int = self.globals.LeftGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                LeftGDGameLayer: GDGameLayer = resources.LeftGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.LEFT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Left, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                LeftGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.LeftGDGameLayerList.add(LeftGDGameLayer)
                self.globals.LeftGDInstanceGDGameLayerList.add(LeftGDGameLayer)
                LeftGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(LeftGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game1CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game1CreateInstance, "instance", _GD0Game1CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game2CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game2CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game2CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game2CreateInstance.instance = GD0Game2CreateInstance()
        return GD0Game2CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 128
                height: int = 128
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                RightX: int = java_d2i(tempX)
                RightY: int = java_d2i(tempY)
                if self.globals.RightGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.RightGDGameLayerList.ensureCapacity(1)
                Right: Right = self.gdObjectsFactory.RightGDObjectFactory.get(width, height, self.globals.RIGHT_OBJECT_NAME)
                Right.set(StringUtil.getInstance().EMPTY_STRING, RightX, RightY, </xsl:text><xsl:value-of select="$item/zOrder + 600"/><xsl:text>)
                Right.customScale = customScale
                index: int = self.globals.RightGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                RightGDGameLayer: GDGameLayer = resources.RightGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.RIGHT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Right, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                RightGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.RightGDGameLayerList.add(RightGDGameLayer)
                self.globals.RightGDInstanceGDGameLayerList.add(RightGDGameLayer)
                RightGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(RightGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game2CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game2CreateInstance, "instance", _GD0Game2CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game3CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game3CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game3CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game3CreateInstance.instance = GD0Game3CreateInstance()
        return GD0Game3CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 128
                height: int = 128
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                FireX: int = java_d2i(tempX)
                FireY: int = java_d2i(tempY)
                if self.globals.FireGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.FireGDGameLayerList.ensureCapacity(1)
                Fire: Fire = self.gdObjectsFactory.FireGDObjectFactory.get(width, height, self.globals.FIRE_OBJECT_NAME)
                Fire.set(StringUtil.getInstance().EMPTY_STRING, FireX, FireY, </xsl:text><xsl:value-of select="$item/zOrder + 600"/><xsl:text>)
                Fire.customScale = customScale
                index: int = self.globals.FireGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                FireGDGameLayer: GDGameLayer = resources.FireGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.FIRE_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Fire, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                FireGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.FireGDGameLayerList.add(FireGDGameLayer)
                self.globals.FireGDInstanceGDGameLayerList.add(FireGDGameLayer)
                FireGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(FireGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game3CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game3CreateInstance, "instance", _GD0Game3CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game4CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game4CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game4CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game4CreateInstance.instance = GD0Game4CreateInstance()
        return GD0Game4CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.CountRectangle.getWidth())
                height: int = int(imageResources.CountRectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                CountX: int = java_d2i(tempX)
                CountY: int = java_d2i(tempY)
                if self.globals.CountGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.CountGDGameLayerList.ensureCapacity(1)
                Count: Count = self.gdObjectsFactory.CountGDObjectFactory.get(width, height, self.globals.COUNT_OBJECT_NAME)
                Count.set(StringUtil.getInstance().EMPTY_STRING, CountX, CountY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Count.customScale = customScale
                index: int = self.globals.CountGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                CountGDGameLayer: GDGameLayer = resources.CountGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.COUNT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Count, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                CountGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.CountGDGameLayerList.add(CountGDGameLayer)
                self.globals.CountGDInstanceGDGameLayerList.add(CountGDGameLayer)
                CountGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(CountGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game4CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game4CreateInstance, "instance", _GD0Game4CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game5CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game5CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game5CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game5CreateInstance.instance = GD0Game5CreateInstance()
        return GD0Game5CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 89
                height: int = 20
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                ScoreNUMX: int = java_d2i(tempX)
                ScoreNUMY: int = java_d2i(tempY)
                if self.globals.ScoreNUMGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.ScoreNUMGDGameLayerList.ensureCapacity(1)
                ScoreNUM: ScoreNUM = self.gdObjectsFactory.ScoreNUMGDObjectFactory.get(width, height, self.globals.SCORENUM_OBJECT_NAME)
                ScoreNUM.set(StringUtil.getInstance().EMPTY_STRING, ScoreNUMX, ScoreNUMY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                ScoreNUM.customScale = customScale
                index: int = self.globals.ScoreNUMGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                ScoreNUMGDGameLayer: GDGameLayer = resources.ScoreNUMGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.SCORENUM_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), ScoreNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                ScoreNUMGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.ScoreNUMGDGameLayerList.add(ScoreNUMGDGameLayer)
                self.globals.ScoreNUMGDInstanceGDGameLayerList.add(ScoreNUMGDGameLayer)
                ScoreNUMGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(ScoreNUMGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game5CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game5CreateInstance, "instance", _GD0Game5CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game6CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game6CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game6CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game6CreateInstance.instance = GD0Game6CreateInstance()
        return GD0Game6CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.ScoreTEXTRectangle.getWidth())
                height: int = int(imageResources.ScoreTEXTRectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                ScoreTEXTX: int = java_d2i(tempX)
                ScoreTEXTY: int = java_d2i(tempY)
                if self.globals.ScoreTEXTGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.ScoreTEXTGDGameLayerList.ensureCapacity(1)
                ScoreTEXT: ScoreTEXT = self.gdObjectsFactory.ScoreTEXTGDObjectFactory.get(width, height, self.globals.SCORETEXT_OBJECT_NAME)
                ScoreTEXT.set(StringUtil.getInstance().EMPTY_STRING, ScoreTEXTX, ScoreTEXTY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                ScoreTEXT.customScale = customScale
                index: int = self.globals.ScoreTEXTGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                ScoreTEXTGDGameLayer: GDGameLayer = resources.ScoreTEXTGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.SCORETEXT_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), ScoreTEXT, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                ScoreTEXTGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.ScoreTEXTGDGameLayerList.add(ScoreTEXTGDGameLayer)
                self.globals.ScoreTEXTGDInstanceGDGameLayerList.add(ScoreTEXTGDGameLayer)
                ScoreTEXTGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(ScoreTEXTGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game6CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game6CreateInstance, "instance", _GD0Game6CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game7CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game7CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game7CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game7CreateInstance.instance = GD0Game7CreateInstance()
        return GD0Game7CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.BombTextNUMRectangle.getWidth())
                height: int = int(imageResources.BombTextNUMRectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                BombTextNUMX: int = java_d2i(tempX)
                BombTextNUMY: int = java_d2i(tempY)
                if self.globals.BombTextNUMGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.BombTextNUMGDGameLayerList.ensureCapacity(1)
                BombTextNUM: BombTextNUM = self.gdObjectsFactory.BombTextNUMGDObjectFactory.get(width, height, self.globals.BOMBTEXTNUM_OBJECT_NAME)
                BombTextNUM.set(StringUtil.getInstance().EMPTY_STRING, BombTextNUMX, BombTextNUMY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                BombTextNUM.customScale = customScale
                index: int = self.globals.BombTextNUMGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                BombTextNUMGDGameLayer: GDGameLayer = resources.BombTextNUMGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.BOMBTEXTNUM_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), BombTextNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                BombTextNUMGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.BombTextNUMGDGameLayerList.add(BombTextNUMGDGameLayer)
                self.globals.BombTextNUMGDInstanceGDGameLayerList.add(BombTextNUMGDGameLayer)
                BombTextNUMGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(BombTextNUMGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game7CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game7CreateInstance, "instance", _GD0Game7CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Phase1
class GD0Game8CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game8CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game8CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game8CreateInstance.instance = GD0Game8CreateInstance()
        return GD0Game8CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 1000
                height: int = 600
                customScale: float = 1.0
                tempX: float = float(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>) * baseLayerScale
                tempY: float = float(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>) * baseLayerScale
                BackgroundX: int = java_d2i(tempX)
                BackgroundY: int = java_d2i(tempY)
                if self.globals.BackgroundGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.BackgroundGDGameLayerList.ensureCapacity(1)
                Background: Background = self.gdObjectsFactory.BackgroundGDObjectFactory.get(width, height, self.globals.BACKGROUND_OBJECT_NAME)
                Background.set(StringUtil.getInstance().EMPTY_STRING, BackgroundX, BackgroundY, </xsl:text><xsl:value-of select="$item/zOrder + 0"/><xsl:text>)
                Background.customScale = customScale
                index: int = self.globals.BackgroundGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                BackgroundGDGameLayer: GDGameLayer = resources.BackgroundGDGameLayerFactory.create(0, str(stringBuilder.append(self.globals.BACKGROUND_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Background, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                BackgroundGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.BackgroundGDGameLayerList.add(BackgroundGDGameLayer)
                self.globals.BackgroundGDInstanceGDGameLayerList.add(BackgroundGDGameLayer)
                BackgroundGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(BackgroundGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game8CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game8CreateInstance, "instance", _GD0Game8CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Title
class GD1Game0CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1Game0CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1Game0CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1Game0CreateInstance.instance = GD1Game0CreateInstance()
        return GD1Game0CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD1SpecialAnimationImageResources, resources: GD1SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 339
                height: int = 40
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                TitleX: int = java_d2i(tempX)
                TitleY: int = java_d2i(tempY)
                if self.globals.TitleGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.TitleGDGameLayerList.ensureCapacity(1)
                Title: Title = self.gdObjectsFactory.TitleGDObjectFactory.get(width, height, self.globals.TITLE_OBJECT_NAME)
                Title.set(StringUtil.getInstance().EMPTY_STRING, TitleX, TitleY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Title.customScale = customScale
                index: int = self.globals.TitleGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                TitleGDGameLayer: GDGameLayer = resources.TitleGDGameLayerFactory.create(1, str(stringBuilder.append(self.globals.TITLE_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Title, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                TitleGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.TitleGDGameLayerList.add(TitleGDGameLayer)
                self.globals.TitleGDInstanceGDGameLayerList.add(TitleGDGameLayer)
                TitleGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(TitleGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory


def _GD1Game0CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1Game0CreateInstance, "instance", _GD1Game0CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Title
class GD1Game1CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1Game1CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1Game1CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1Game1CreateInstance.instance = GD1Game1CreateInstance()
        return GD1Game1CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD1SpecialAnimationImageResources, resources: GD1SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.Instruction2Rectangle.getWidth())
                height: int = int(imageResources.Instruction2Rectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                Instruction2X: int = java_d2i(tempX)
                Instruction2Y: int = java_d2i(tempY)
                if self.globals.Instruction2GDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.Instruction2GDGameLayerList.ensureCapacity(1)
                Instruction2: Instruction2 = self.gdObjectsFactory.Instruction2GDObjectFactory.get(width, height, self.globals.INSTRUCTION2_OBJECT_NAME)
                Instruction2.set(StringUtil.getInstance().EMPTY_STRING, Instruction2X, Instruction2Y, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Instruction2.customScale = customScale
                index: int = self.globals.Instruction2GDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                Instruction2GDGameLayer: GDGameLayer = resources.Instruction2GDGameLayerFactory.create(1, str(stringBuilder.append(self.globals.INSTRUCTION2_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Instruction2, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                Instruction2GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.Instruction2GDGameLayerList.add(Instruction2GDGameLayer)
                self.globals.Instruction2GDInstanceGDGameLayerList.add(Instruction2GDGameLayer)
                Instruction2GDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(Instruction2GDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory


def _GD1Game1CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1Game1CreateInstance, "instance", _GD1Game1CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Title
class GD1Game2CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1Game2CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1Game2CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1Game2CreateInstance.instance = GD1Game2CreateInstance()
        return GD1Game2CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD1SpecialAnimationImageResources, resources: GD1SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = 1077
                height: int = 557
                customScale: float = 1.0
                tempX: float = float(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>) * baseLayerScale
                tempY: float = float(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>) * baseLayerScale
                BackgroundX: int = java_d2i(tempX)
                BackgroundY: int = java_d2i(tempY)
                if self.globals.BackgroundGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.BackgroundGDGameLayerList.ensureCapacity(1)
                Background: Background = self.gdObjectsFactory.BackgroundGDObjectFactory.get(width, height, self.globals.BACKGROUND_OBJECT_NAME)
                Background.set(StringUtil.getInstance().EMPTY_STRING, BackgroundX, BackgroundY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Background.customScale = customScale
                index: int = self.globals.BackgroundGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                BackgroundGDGameLayer: GDGameLayer = resources.BackgroundGDGameLayerFactory.create(1, str(stringBuilder.append(self.globals.BACKGROUND_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Background, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                BackgroundGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.BackgroundGDGameLayerList.add(BackgroundGDGameLayer)
                self.globals.BackgroundGDInstanceGDGameLayerList.add(BackgroundGDGameLayer)
                BackgroundGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(BackgroundGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory


def _GD1Game2CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1Game2CreateInstance, "instance", _GD1Game2CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Title
class GD1Game3CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1Game3CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1Game3CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1Game3CreateInstance.instance = GD1Game3CreateInstance()
        return GD1Game3CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD1SpecialAnimationImageResources, resources: GD1SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.Instruction1Rectangle.getWidth())
                height: int = int(imageResources.Instruction1Rectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                Instruction1X: int = java_d2i(tempX)
                Instruction1Y: int = java_d2i(tempY)
                if self.globals.Instruction1GDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.Instruction1GDGameLayerList.ensureCapacity(1)
                Instruction1: Instruction1 = self.gdObjectsFactory.Instruction1GDObjectFactory.get(width, height, self.globals.INSTRUCTION1_OBJECT_NAME)
                Instruction1.set(StringUtil.getInstance().EMPTY_STRING, Instruction1X, Instruction1Y, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Instruction1.customScale = customScale
                index: int = self.globals.Instruction1GDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                Instruction1GDGameLayer: GDGameLayer = resources.Instruction1GDGameLayerFactory.create(1, str(stringBuilder.append(self.globals.INSTRUCTION1_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Instruction1, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                Instruction1GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.Instruction1GDGameLayerList.add(Instruction1GDGameLayer)
                self.globals.Instruction1GDInstanceGDGameLayerList.add(Instruction1GDGameLayer)
                Instruction1GDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(Instruction1GDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory


def _GD1Game3CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1Game3CreateInstance, "instance", _GD1Game3CreateInstance_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


#CreateInstance name=Title
class GD1Game4CreateInstance:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD1SpecialAnimationGlobals = GD1SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD1GDObjectsFactory = GD1GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD1Game4CreateInstance:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD1Game4CreateInstance.instance is NullUtil.getInstance().NULL_OBJECT:
            GD1Game4CreateInstance.instance = GD1Game4CreateInstance()
        return GD1Game4CreateInstance.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD1SpecialAnimationImageResources, resources: GD1SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD1LayoutUtil import GD1LayoutUtil
        from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
        from org.allbinary.game.layout.GDConfig import GDConfig
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.string.StringMaker import StringMaker
        try:
            scale: float = GD1LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            baseLayerScale: float = scale
            abToGBUtil: ABToGBUtil = ABToGBUtil.getInstance()
            allBinaryGameLayerManager: AllBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
            if True:
                width: int = int(imageResources.Instruction1bRectangle.getWidth())
                height: int = int(imageResources.Instruction1bRectangle.getHeight())
                customScale: float = 1.0
                tempX: float = </xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale
                tempY: float = </xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale
                Instruction1bX: int = java_d2i(tempX)
                Instruction1bY: int = java_d2i(tempY)
                if self.globals.Instruction1bGDGameLayerList.objectArray is self.nullUtil.NULL_OBJECT_ARRAY:
                    self.globals.Instruction1bGDGameLayerList.ensureCapacity(1)
                Instruction1b: Instruction1b = self.gdObjectsFactory.Instruction1bGDObjectFactory.get(width, height, self.globals.INSTRUCTION1B_OBJECT_NAME)
                Instruction1b.set(StringUtil.getInstance().EMPTY_STRING, Instruction1bX, Instruction1bY, </xsl:text><xsl:value-of select="$item/zOrder + 200"/><xsl:text>)
                Instruction1b.customScale = customScale
                index: int = self.globals.Instruction1bGDGameLayerList.size()
                stringBuilder: StringMaker = StringMaker()
                Instruction1bGDGameLayer: GDGameLayer = resources.Instruction1bGDGameLayerFactory.create(1, str(stringBuilder.append(self.globals.INSTRUCTION1B_OBJECT_NAME).append(CommonSeps.getInstance().UNDERSCORE).appendint(index)), Instruction1b, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
                Instruction1bGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager)
                self.globals.Instruction1bGDGameLayerList.add(Instruction1bGDGameLayer)
                self.globals.Instruction1bGDInstanceGDGameLayerList.add(Instruction1bGDGameLayer)
                Instruction1bGDGameLayer.updateGDObject(self.gdUtil.globalsGameTickTimeDelayHelper.timeDelta)
                allBinaryGameLayerManager.insert(Instruction1bGDGameLayer)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD1SpecialAnimationGlobals import GD1SpecialAnimationGlobals
from org.allbinary.game.canvas.GD1GDObjectsFactory import GD1GDObjectsFactory


def _GD1Game4CreateInstance_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD1Game4CreateInstance, "instance", _GD1Game4CreateInstance_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
