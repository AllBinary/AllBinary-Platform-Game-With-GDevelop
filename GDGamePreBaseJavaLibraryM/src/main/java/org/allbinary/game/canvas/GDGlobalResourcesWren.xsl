<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Game name=Mini Space invaders
class GDGlobalSpecialAnimationResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GDGlobalSpecialAnimationResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGlobalSpecialAnimationResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDGlobalSpecialAnimationResources() {
  }
  initFields_GDGlobalSpecialAnimationResources() {
  }
    

    static getInstance() {
        return GDGlobalSpecialAnimationResources.instance
    }
    
    construct new() {
    initZeroes_GDGlobalSpecialAnimationResources()
        super(AnimationBehavior.getInstance())
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
