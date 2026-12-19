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

//LayoutExternalAction name=Phase1
class GD0SpecialAnimationExternalActionGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes" }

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
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }

  initZeroes_GD0SpecialAnimationExternalActionGDNodes() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _abeClientInformation = null
  }
  initFields_GD0SpecialAnimationExternalActionGDNodes() {
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _abeClientInformation = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
  }
    

    static getInstance() {
        if ((GD0SpecialAnimationExternalActionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0SpecialAnimationExternalActionGDNodes.instance = GD0SpecialAnimationExternalActionGDNodes.new()
        }
        return GD0SpecialAnimationExternalActionGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD0SpecialAnimationExternalActionGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD0SpecialAnimationExternalActionGDNodes()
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
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GDGameSoftwareInfo" for GDGameSoftwareInfo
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

//LayoutExternalAction name=Title
class GD1SpecialAnimationExternalActionGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes" }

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
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  abeClientInformation { _abeClientInformation }
  abeClientInformation=(value) { _abeClientInformation = value }

  initZeroes_GD1SpecialAnimationExternalActionGDNodes() {
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _abeClientInformation = null
  }
  initFields_GD1SpecialAnimationExternalActionGDNodes() {
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _abeClientInformation = GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION
  }
    

    static getInstance() {
        if ((GD1SpecialAnimationExternalActionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1SpecialAnimationExternalActionGDNodes.instance = GD1SpecialAnimationExternalActionGDNodes.new()
        }
        return GD1SpecialAnimationExternalActionGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD1SpecialAnimationExternalActionGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD1SpecialAnimationExternalActionGDNodes()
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
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GDGameSoftwareInfo" for GDGameSoftwareInfo
import "./GD1LayoutUtil" for GD1LayoutUtil

</xsl:text>
</xsl:template>
</xsl:stylesheet>
