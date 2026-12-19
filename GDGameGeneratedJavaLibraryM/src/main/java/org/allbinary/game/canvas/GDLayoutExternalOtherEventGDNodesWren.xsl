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
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutExternalOtherEvent name=Phase1
class GD0SpecialAnimationExternalOtherEventGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationExternalOtherEventGDNodes" }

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
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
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

  initZeroes_GD0SpecialAnimationExternalOtherEventGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _objectStrings = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
  }
  initFields_GD0SpecialAnimationExternalOtherEventGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _objectStrings = GDObjectStrings.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD0SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD0GDObjectsFactory.getInstance()
        _imageResources = GD0SpecialAnimationImageResources.getInstance()
        _resources = GD0SpecialAnimationGDResources.getInstance()
  }
    

    static getInstance() {
        if ((GD0SpecialAnimationExternalOtherEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0SpecialAnimationExternalOtherEventGDNodes.instance = GD0SpecialAnimationExternalOtherEventGDNodes.new()
        }
        return GD0SpecialAnimationExternalOtherEventGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD0SpecialAnimationExternalOtherEventGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD0SpecialAnimationExternalOtherEventGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var scale = GD0LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = 1.0
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD0SpecialAnimationGlobals" for GD0SpecialAnimationGlobals
import "./GD0GDObjectsFactory" for GD0GDObjectsFactory
import "./GD0SpecialAnimationImageResources" for GD0SpecialAnimationImageResources
import "./GD0SpecialAnimationGDResources" for GD0SpecialAnimationGDResources
import "./GD0LayoutUtil" for GD0LayoutUtil

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutExternalOtherEvent name=Title
class GD1SpecialAnimationExternalOtherEventGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationExternalOtherEventGDNodes" }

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
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  objectStrings { _objectStrings }
  objectStrings=(value) { _objectStrings = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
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

  initZeroes_GD1SpecialAnimationExternalOtherEventGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _objectStrings = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
    _gdObjectsFactory = null
    _imageResources = null
    _resources = null
  }
  initFields_GD1SpecialAnimationExternalOtherEventGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _objectStrings = GDObjectStrings.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD1SpecialAnimationGlobals.getInstance()
        _gdObjectsFactory = GD1GDObjectsFactory.getInstance()
        _imageResources = GD1SpecialAnimationImageResources.getInstance()
        _resources = GD1SpecialAnimationGDResources.getInstance()
  }
    

    static getInstance() {
        if ((GD1SpecialAnimationExternalOtherEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1SpecialAnimationExternalOtherEventGDNodes.instance = GD1SpecialAnimationExternalOtherEventGDNodes.new()
        }
        return GD1SpecialAnimationExternalOtherEventGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD1SpecialAnimationExternalOtherEventGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD1SpecialAnimationExternalOtherEventGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            var scale = GD1LayoutUtil.getInstance().scale
            var scaleLayout = 1
            var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/game/layout/GDObjectStrings" for GDObjectStrings
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD1SpecialAnimationGlobals" for GD1SpecialAnimationGlobals
import "./GD1GDObjectsFactory" for GD1GDObjectsFactory
import "./GD1SpecialAnimationImageResources" for GD1SpecialAnimationImageResources
import "./GD1SpecialAnimationGDResources" for GD1SpecialAnimationGDResources
import "./GD1LayoutUtil" for GD1LayoutUtil

</xsl:text>
</xsl:template>
</xsl:stylesheet>
