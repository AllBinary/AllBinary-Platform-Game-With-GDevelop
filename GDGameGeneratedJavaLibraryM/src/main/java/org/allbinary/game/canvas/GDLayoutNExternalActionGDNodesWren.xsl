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
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0 and $partition = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 0 and $partition = 1"><xsl:call-template name="layout0part1"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 0"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:when test="$index = 1 and $partition = 1"><xsl:call-template name="layout1part1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

import "../../../../../../allbinary_java" for JObject, JException, JR

//LayoutExternalAction name=Phase1
class GD0ExternalAction0GDNodes is JObject {
  javaClassName { "org.allbinary.game.canvas.node.action.GD0ExternalAction0GDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }
  imageResources { _imageResources }
  imageResources=(value) { _imageResources = value }
  resources { _resources }
  resources=(value) { _resources = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }

  initZeroes_GD0ExternalAction0GDNodes() {
    _stringUtil = null
    _EMPTY_STRING = null
    _nullUtil = null
    _arrayUtil = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _pointFactory = null
    _gameTickTimeDelayHelper = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gameGlobalsFactory = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
    _abeClientInformation = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
  }
  initFields_GD0ExternalAction0GDNodes() {
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD0SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD0GDObjectsFactory.getInstance()
        _imageResources = GD0SpecialAnimationImageResources.getInstance()
        _resources = GD0SpecialAnimationGDResources.getInstance()
        _abeClientInformation = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        _scale = GD0LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = 1
  }

  construct new() {
    initZeroes_GD0ExternalAction0GDNodes()
    super()
    initFields_GD0ExternalAction0GDNodes()
  }
    

    static getInstance() {
        if ((GD0ExternalAction0GDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0ExternalAction0GDNodes.instance = GD0ExternalAction0GDNodes.new()
        }
        return GD0ExternalAction0GDNodes.instance
    }
}

import "../../../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../../../org/allbinary/game/canvas/GD0LayoutUtil" for GD0LayoutUtil
import "../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory" for GD0GDObjectsFactory
import "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGDResources" for GD0SpecialAnimationGDResources
import "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals" for GD0SpecialAnimationGlobals
import "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources" for GD0SpecialAnimationImageResources
import "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../../../org/allbinary/game/canvas/GDGameGlobals" for GDGameGlobals
import "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo
import "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../org/allbinary/game/layout/GDUtil" for GDUtil

</xsl:text>
</xsl:template>

<xsl:template name="layout0part1">
<xsl:text>/*
 *objectsGroupsAsString=,,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

import "../../../../../../allbinary_java" for JObject, JException, JR

//LayoutExternalAction name=Phase1
class GD0ExternalAction1GDNodes is JObject {
  javaClassName { "org.allbinary.game.canvas.node.action.GD0ExternalAction1GDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }
  imageResources { _imageResources }
  imageResources=(value) { _imageResources = value }
  resources { _resources }
  resources=(value) { _resources = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }

  initZeroes_GD0ExternalAction1GDNodes() {
    _stringUtil = null
    _EMPTY_STRING = null
    _nullUtil = null
    _arrayUtil = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _pointFactory = null
    _gameTickTimeDelayHelper = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gameGlobalsFactory = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
    _abeClientInformation = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
  }
  initFields_GD0ExternalAction1GDNodes() {
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD0SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD0GDObjectsFactory.getInstance()
        _imageResources = GD0SpecialAnimationImageResources.getInstance()
        _resources = GD0SpecialAnimationGDResources.getInstance()
        _abeClientInformation = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        _scale = GD0LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = 1
  }

  construct new() {
    initZeroes_GD0ExternalAction1GDNodes()
    super()
    initFields_GD0ExternalAction1GDNodes()
  }
    

    static getInstance() {
        if ((GD0ExternalAction1GDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0ExternalAction1GDNodes.instance = GD0ExternalAction1GDNodes.new()
        }
        return GD0ExternalAction1GDNodes.instance
    }
}

import "../../../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../../../org/allbinary/game/canvas/GD0LayoutUtil" for GD0LayoutUtil
import "../../../../../../org/allbinary/game/canvas/GD0GDObjectsFactory" for GD0GDObjectsFactory
import "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGDResources" for GD0SpecialAnimationGDResources
import "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationGlobals" for GD0SpecialAnimationGlobals
import "../../../../../../org/allbinary/game/canvas/GD0SpecialAnimationImageResources" for GD0SpecialAnimationImageResources
import "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../../../org/allbinary/game/canvas/GDGameGlobals" for GDGameGlobals
import "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo
import "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../org/allbinary/game/layout/GDUtil" for GDUtil

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

import "../../../../../../allbinary_java" for JObject, JException, JR

//LayoutExternalAction name=Title
class GD1ExternalAction0GDNodes is JObject {
  javaClassName { "org.allbinary.game.canvas.node.action.GD1ExternalAction0GDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }
  imageResources { _imageResources }
  imageResources=(value) { _imageResources = value }
  resources { _resources }
  resources=(value) { _resources = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }

  initZeroes_GD1ExternalAction0GDNodes() {
    _stringUtil = null
    _EMPTY_STRING = null
    _nullUtil = null
    _arrayUtil = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _pointFactory = null
    _gameTickTimeDelayHelper = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gameGlobalsFactory = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
    _abeClientInformation = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
  }
  initFields_GD1ExternalAction0GDNodes() {
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD1SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD1GDObjectsFactory.getInstance()
        _imageResources = GD1SpecialAnimationImageResources.getInstance()
        _resources = GD1SpecialAnimationGDResources.getInstance()
        _abeClientInformation = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        _scale = GD1LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
  }

  construct new() {
    initZeroes_GD1ExternalAction0GDNodes()
    super()
    initFields_GD1ExternalAction0GDNodes()
  }
    

    static getInstance() {
        if ((GD1ExternalAction0GDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1ExternalAction0GDNodes.instance = GD1ExternalAction0GDNodes.new()
        }
        return GD1ExternalAction0GDNodes.instance
    }
}

import "../../../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../../../org/allbinary/game/canvas/GD1LayoutUtil" for GD1LayoutUtil
import "../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory" for GD1GDObjectsFactory
import "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGDResources" for GD1SpecialAnimationGDResources
import "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals" for GD1SpecialAnimationGlobals
import "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources" for GD1SpecialAnimationImageResources
import "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../../../org/allbinary/game/canvas/GDGameGlobals" for GDGameGlobals
import "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo
import "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../org/allbinary/game/layout/GDUtil" for GDUtil

</xsl:text>
</xsl:template>

<xsl:template name="layout1part1">
<xsl:text>/*
 *objectsGroupsAsString=,,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas.node.action

import "../../../../../../allbinary_java" for JObject, JException, JR

//LayoutExternalAction name=Title
class GD1ExternalAction1GDNodes is JObject {
  javaClassName { "org.allbinary.game.canvas.node.action.GD1ExternalAction1GDNodes" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = NullUtil.getInstance().NULL_OBJECT
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  gameTickTimeDelayHelper { _gameTickTimeDelayHelper }
  gameTickTimeDelayHelper=(value) { _gameTickTimeDelayHelper = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  gameGlobalsFactory { _gameGlobalsFactory }
  gameGlobalsFactory=(value) { _gameGlobalsFactory = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }
  gdObjectsFactory { _gdObjectsFactory }
  gdObjectsFactory=(value) { _gdObjectsFactory = value }
  imageResources { _imageResources }
  imageResources=(value) { _imageResources = value }
  resources { _resources }
  resources=(value) { _resources = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }
  scale { _scale }
  scale=(value) { _scale = value }
  halfScale { _halfScale }
  halfScale=(value) { _halfScale = value }
  scaleTouchButtons { _scaleTouchButtons }
  scaleTouchButtons=(value) { _scaleTouchButtons = value }

  initZeroes_GD1ExternalAction1GDNodes() {
    _stringUtil = null
    _EMPTY_STRING = null
    _nullUtil = null
    _arrayUtil = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _pointFactory = null
    _gameTickTimeDelayHelper = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gameGlobalsFactory = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
    _abeClientInformation = null
    _scale = 0.0
    _halfScale = 0.0
    _scaleTouchButtons = 0.0
  }
  initFields_GD1ExternalAction1GDNodes() {
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gameGlobalsFactory = GameGlobalsFactory.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD1SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD1GDObjectsFactory.getInstance()
        _imageResources = GD1SpecialAnimationImageResources.getInstance()
        _resources = GD1SpecialAnimationGDResources.getInstance()
        _abeClientInformation = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
        _scale = GD1LayoutUtil.getInstance().scale
        _halfScale = ((_scale) / 2)
        _scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
  }

  construct new() {
    initZeroes_GD1ExternalAction1GDNodes()
    super()
    initFields_GD1ExternalAction1GDNodes()
  }
    

    static getInstance() {
        if ((GD1ExternalAction1GDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1ExternalAction1GDNodes.instance = GD1ExternalAction1GDNodes.new()
        }
        return GD1ExternalAction1GDNodes.instance
    }
}

import "../../../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../../../org/allbinary/canvas/GameGlobalsFactory" for GameGlobalsFactory
import "../../../../../../org/allbinary/game/canvas/GD1LayoutUtil" for GD1LayoutUtil
import "../../../../../../org/allbinary/game/canvas/GD1GDObjectsFactory" for GD1GDObjectsFactory
import "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGDResources" for GD1SpecialAnimationGDResources
import "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationGlobals" for GD1SpecialAnimationGlobals
import "../../../../../../org/allbinary/game/canvas/GD1SpecialAnimationImageResources" for GD1SpecialAnimationImageResources
import "../../../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../../../org/allbinary/game/canvas/GDGameGlobals" for GDGameGlobals
import "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo
import "../../../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../../../org/allbinary/game/layout/GDUtil" for GDUtil

</xsl:text>
</xsl:template>
</xsl:stylesheet>
