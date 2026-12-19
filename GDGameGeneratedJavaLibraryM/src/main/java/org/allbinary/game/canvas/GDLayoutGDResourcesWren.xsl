<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutGDResources name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" }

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
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  globals { _globals }
  globals=(value) { _globals = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources() {
    _pointFactory = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _globals = null
    _specialAnimationResources = null
    _animationInterfaceFactoryInterfaceFactory = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources() {
        _pointFactory = PointFactory.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _specialAnimationResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory.new()
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList = BasicArrayListD.new()
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var scale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale)
        _animationInterfaceFactoryInterfaceFactory.init(0)
        var colorAsInt = 0
        var basicColor = null
        var size = 0
        var animationInterfaceFactoryInterfaceComposite1 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INVADER1_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite1 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.INVADER1_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.INVADER1_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite2 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INVADER2_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite2 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.INVADER2_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.INVADER2_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite3 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INVADER3_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite3 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.INVADER3_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.INVADER3_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface, _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite4 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.SHIP_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite4 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.SHIP_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.SHIP_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite5 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite5 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite6 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BULLET_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite6 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.BULLET_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.BULLET_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite7 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.LEFT_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite7 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.LEFT_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.LEFT_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite8 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.RIGHT_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite8 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.RIGHT_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.RIGHT_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite9 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.FIRE_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite9 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.FIRE_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.FIRE_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite10 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite10 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.SCORETEXT_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.SCORETEXT_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4415non_init_1.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite11 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.SCORENUM_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite11 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.SCORENUM_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.SCORENUM_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4416non_init_2.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite12 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite12 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite13 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BOMB_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite13 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.BOMB_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.BOMB_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite14 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.COUNT_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite14 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.COUNT_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.COUNT_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4417non_init_3.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite15 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite15 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 255, 255, 255)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4418non_init_4.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite16 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BASE_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite16 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.BASE_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.BASE_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList.add(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory
import "../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../org/allbinary/game/layer/GDCustomGameLayerFactory" for GDCustomGameLayerFactory
import "../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" for GDAnimationBehaviorBaseFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/game/layer/GDRotationBehaviorFactory" for GDRotationBehaviorFactory
import "../../../../org/allbinary/game/layer/NullGDGameLayerFactory" for NullGDGameLayerFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4415non_init_1 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4415non_init_1" }

  </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1() {
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1()
            _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4416non_init_2 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4416non_init_2" }

  </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2() {
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2()
            _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4417non_init_3 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4417non_init_3" }

  </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3() {
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3()
            _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4418non_init_4 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x2c0f4418non_init_4" }

  </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4() {
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4()
            _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//LayoutGDResources name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources" }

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
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }
  smallBasicColorCacheFactory { _smallBasicColorCacheFactory }
  smallBasicColorCacheFactory=(value) { _smallBasicColorCacheFactory = value }
  globals { _globals }
  globals=(value) { _globals = value }
  specialAnimationResources { _specialAnimationResources }
  specialAnimationResources=(value) { _specialAnimationResources = value }
  animationInterfaceFactoryInterfaceFactory { _animationInterfaceFactoryInterfaceFactory }
  animationInterfaceFactoryInterfaceFactory=(value) { _animationInterfaceFactoryInterfaceFactory = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources() {
    _pointFactory = null
    _basicColorUtil = null
    _smallBasicColorCacheFactory = null
    _globals = null
    _specialAnimationResources = null
    _animationInterfaceFactoryInterfaceFactory = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources() {
        _pointFactory = PointFactory.getInstance()
        _basicColorUtil = BasicColorUtil.getInstance()
        _smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance()
        _globals = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.getInstance()
        _specialAnimationResources = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.getInstance()
        _animationInterfaceFactoryInterfaceFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory.new()
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources()
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var scale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale)
        _animationInterfaceFactoryInterfaceFactory.init(1)
        var colorAsInt = 0
        var basicColor = null
        var size = 0
        var animationInterfaceFactoryInterfaceComposite1 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite1 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.BACKGROUND_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.BACKGROUND_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance())
        var animationInterfaceFactoryInterfaceComposite2 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.TITLE_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite2 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.TITLE_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.TITLE_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 178, 0, 0)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e835non_init_1.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite3 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite3 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.INSTRUCTION1_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e836non_init_2.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite4 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite4 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.INSTRUCTION2_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 145, 218, 76)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e837non_init_3.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, scale)
        var animationInterfaceFactoryInterfaceComposite5 = _animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray()
        var baseAnimationInterfaceFactoryInterfaceComposite5 = (_animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(_specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo = _animationInterfaceFactoryInterfaceFactory.getRectangle(_specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays = _animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(_specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME)
        var </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = BasicArrayListD.new()
        colorAsInt = _basicColorUtil.getARGB(255, 250, 251, 133)
        basicColor = _smallBasicColorCacheFactory.getAndOrCreate(colorAsInt)
        var </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.basicColor = basicColor
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo.setWidth(JR.i32(((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getWidth() / scale))))
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo.setHeight(JR.i32((</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getHeight())))
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e838non_init_4.new(NullAnimationFactory.getFactoryInstance(), _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList, _globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList, [_globals.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface], </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo, _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, scale)
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR)
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior
import "../../../../org/allbinary/animation/image/GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationI71aceFactory
import "../../../../org/allbinary/animation/NullAnimationFactory" for NullAnimationFactory
import "../../../../org/allbinary/game/layer/GDCustomGameLayerFactory" for GDCustomGameLayerFactory
import "../../../../org/allbinary/game/layer/GDAnimationBehaviorBaseFactory" for GDAnimationBehaviorBaseFactory
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/graphics/color/BasicColorUtil" for BasicColorUtil
import "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" for SmallBasicColorCacheFactory
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/game/layer/GDRotationBehaviorFactory" for GDRotationBehaviorFactory
import "../../../../org/allbinary/game/layer/NullGDGameLayerFactory" for NullGDGameLayerFactory
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e835non_init_1 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e835non_init_1" }

  </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1() {
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_1()
            _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e836non_init_2 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e836non_init_2" }

  </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2() {
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_2()
            _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e837non_init_3 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e837non_init_3" }

  </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3() {
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_3()
            _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e838non_init_4 is GDCustomGameLayerFactory {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia73x6658e838non_init_4" }

  </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4() {
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = null
    _scale = 0.0
    _pointFactory = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4() {
            
            
            
  }
        
        construct new(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, scale) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4()
            super(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9)
            initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Specia61non_init_4()
            _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory
            _scale = scale
            _pointFactory = PointFactory.getInstance()
        }
        

        init(gdObject, scaleX, scaleY) {
            var customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0]
            gdObject.width = JR.i32(((_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory.getWidth() / _scale)))
            gdObject.height = JR.i32((customTextAnimationFactory.getHeight()))
            var rectangle = Rectangle.new(_pointFactory.ZERO_ZERO, JR.i32((this.layerInfo.getWidth())), JR.i32((this.layerInfo.getHeight())))
            return rectangle
        }
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
