<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

class GDGlobalsGDResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GDGlobalsGDResources" }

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
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }

  initZeroes_GDGlobalsGDResources() {
    _basicColorUtil = null
    _pointFactory = null
    _smallBasicColorCacheFactory = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _specialAnimationResources = null
    _animationInterfaceFactoryInterfaceFactory = null
  }
  initFields_GDGlobalsGDResources() {
        _basicColorUtil = BasicColorUtil.getInstance()
        _pointFactory = PointFactory.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GDGameGlobalGameResourcesImageBasedAnima76aceFactory.new()
  }
    

    static getInstanceOrCreate() {
        if ((GDGlobalsGDResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GDGlobalsGDResources.instance = GDGlobalsGDResources.new()
        }
        return GDGlobalsGDResources.instance
    }
    

    static getInstance() {
        return GDGlobalsGDResources.instance
    }
    
    construct new() {
    initZeroes_GDGlobalsGDResources()
        super(AnimationBehavior.getInstance())
        initFields_GDGlobalsGDResources()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var isThreed = false
        if ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            isThreed = true
        }
        _animationInterfaceFactoryInterfaceFactory.init(-1)
        var scale = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        var colorAsInt = 0
        var basicColor = null
        var size = 0
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/animation/image/GDGameGlobalGameResourcesImageBasedAnima76aceFactory" for GDGameGlobalGameResourcesImageBasedAnima76aceFactory
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GDGlobalSpecialAnimationResources" for GDGlobalSpecialAnimationResources

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
