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

//LayoutExternalEvent name=Phase1
class GD0SpecialAnimationExternalEventGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD0SpecialAnimationExternalEventGDNodes" }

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
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }

  initZeroes_GD0SpecialAnimationExternalEventGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
  }
  initFields_GD0SpecialAnimationExternalEventGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD0SpecialAnimationGlobals.getInstance()
  }
    

    static getInstance() {
        if ((GD0SpecialAnimationExternalEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD0SpecialAnimationExternalEventGDNodes.instance = GD0SpecialAnimationExternalEventGDNodes.new()
        }
        return GD0SpecialAnimationExternalEventGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD0SpecialAnimationExternalEventGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD0SpecialAnimationExternalEventGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD0SpecialAnimationGlobals" for GD0SpecialAnimationGlobals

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

//LayoutExternalEvent name=Title
class GD1SpecialAnimationExternalEventGDNodes is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD1SpecialAnimationExternalEventGDNodes" }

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
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  globals { _globals }
  globals=(value) { _globals = value }

  initZeroes_GD1SpecialAnimationExternalEventGDNodes() {
    _stringUtil = null
    _nullUtil = null
    _arrayUtil = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _globals = null
  }
  initFields_GD1SpecialAnimationExternalEventGDNodes() {
        _stringUtil = StringUtil.getInstance()
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _globals = GD1SpecialAnimationGlobals.getInstance()
  }
    

    static getInstance() {
        if ((GD1SpecialAnimationExternalEventGDNodes.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD1SpecialAnimationExternalEventGDNodes.instance = GD1SpecialAnimationExternalEventGDNodes.new()
        }
        return GD1SpecialAnimationExternalEventGDNodes.instance
    }
    
    construct new() {
    initZeroes_GD1SpecialAnimationExternalEventGDNodes()
        super(AnimationBehavior.getInstance())
        initFields_GD1SpecialAnimationExternalEventGDNodes()
        var jerror0 = Fiber.new {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD1SpecialAnimationGlobals" for GD1SpecialAnimationGlobals

</xsl:text>
</xsl:template>
</xsl:stylesheet>
