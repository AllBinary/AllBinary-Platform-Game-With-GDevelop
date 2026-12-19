<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDSceneGlobals" for GDSceneGlobals

//LayoutGlobals name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals is GDSceneGlobals {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" }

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
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  groupFactory { _groupFactory }
  groupFactory=(value) { _groupFactory = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  gdNodeUtil { _gdNodeUtil }
  gdNodeUtil=(value) { _gdNodeUtil = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  PROCESS_RELEASE { _PROCESS_RELEASE }
  PROCESS_RELEASE=(value) { _PROCESS_RELEASE = value }
  highscoreSubmissionComplete { _highscoreSubmissionComplete }
  highscoreSubmissionComplete=(value) { _highscoreSubmissionComplete = value }
  LandscapeBasesGDNode { _LandscapeBasesGDNode }
  LandscapeBasesGDNode=(value) { _LandscapeBasesGDNode = value }
  PortraitBasesGDNode { _PortraitBasesGDNode }
  PortraitBasesGDNode=(value) { _PortraitBasesGDNode = value }
  graphics { _graphics }
  graphics=(value) { _graphics = value }
  ENEMY_OBJECT_GROUPS_NAME { _ENEMY_OBJECT_GROUPS_NAME }
  ENEMY_OBJECT_GROUPS_NAME=(value) { _ENEMY_OBJECT_GROUPS_NAME = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList = value }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList }
  </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList=(value) { _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = value }
  INVADER { _INVADER }
  INVADER=(value) { _INVADER = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = value }
  SHIP { _SHIP }
  SHIP=(value) { _SHIP = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList = value }
  destroyOutsideBehavior { _destroyOutsideBehavior }
  destroyOutsideBehavior=(value) { _destroyOutsideBehavior = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList = value }
  INVADER1_OBJECT_NAME { _INVADER1_OBJECT_NAME }
  INVADER1_OBJECT_NAME=(value) { _INVADER1_OBJECT_NAME = value }
  INVADER2_OBJECT_NAME { _INVADER2_OBJECT_NAME }
  INVADER2_OBJECT_NAME=(value) { _INVADER2_OBJECT_NAME = value }
  INVADER3_OBJECT_NAME { _INVADER3_OBJECT_NAME }
  INVADER3_OBJECT_NAME=(value) { _INVADER3_OBJECT_NAME = value }
  SHIP_OBJECT_NAME { _SHIP_OBJECT_NAME }
  SHIP_OBJECT_NAME=(value) { _SHIP_OBJECT_NAME = value }
  BACKGROUND_OBJECT_NAME { _BACKGROUND_OBJECT_NAME }
  BACKGROUND_OBJECT_NAME=(value) { _BACKGROUND_OBJECT_NAME = value }
  BULLET_OBJECT_NAME { _BULLET_OBJECT_NAME }
  BULLET_OBJECT_NAME=(value) { _BULLET_OBJECT_NAME = value }
  LEFT_OBJECT_NAME { _LEFT_OBJECT_NAME }
  LEFT_OBJECT_NAME=(value) { _LEFT_OBJECT_NAME = value }
  RIGHT_OBJECT_NAME { _RIGHT_OBJECT_NAME }
  RIGHT_OBJECT_NAME=(value) { _RIGHT_OBJECT_NAME = value }
  FIRE_OBJECT_NAME { _FIRE_OBJECT_NAME }
  FIRE_OBJECT_NAME=(value) { _FIRE_OBJECT_NAME = value }
  SCORETEXT_OBJECT_NAME { _SCORETEXT_OBJECT_NAME }
  SCORETEXT_OBJECT_NAME=(value) { _SCORETEXT_OBJECT_NAME = value }
  SCORENUM_OBJECT_NAME { _SCORENUM_OBJECT_NAME }
  SCORENUM_OBJECT_NAME=(value) { _SCORENUM_OBJECT_NAME = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME = value }
  BOMB_OBJECT_NAME { _BOMB_OBJECT_NAME }
  BOMB_OBJECT_NAME=(value) { _BOMB_OBJECT_NAME = value }
  COUNT_OBJECT_NAME { _COUNT_OBJECT_NAME }
  COUNT_OBJECT_NAME=(value) { _COUNT_OBJECT_NAME = value }
  BOMBTEXTNUM_OBJECT_NAME { _BOMBTEXTNUM_OBJECT_NAME }
  BOMBTEXTNUM_OBJECT_NAME=(value) { _BOMBTEXTNUM_OBJECT_NAME = value }
  BASE_OBJECT_NAME { _BASE_OBJECT_NAME }
  BASE_OBJECT_NAME=(value) { _BASE_OBJECT_NAME = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  SPRITE { _SPRITE }
  SPRITE=(value) { _SPRITE = value }
  TEXTOBJECT__TEXT { _TEXTOBJECT__TEXT }
  TEXTOBJECT__TEXT=(value) { _TEXTOBJECT__TEXT = value }
  </xsl:text><xsl:value-of select="$name17"/><xsl:text> { _</xsl:text><xsl:value-of select="$name17"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name17"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name17"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name18"/><xsl:text> { _</xsl:text><xsl:value-of select="$name18"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name18"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name18"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name19"/><xsl:text> { _</xsl:text><xsl:value-of select="$name19"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name19"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name19"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name20"/><xsl:text> { _</xsl:text><xsl:value-of select="$name20"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name20"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name20"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name21"/><xsl:text> { _</xsl:text><xsl:value-of select="$name21"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name21"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name21"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name22"/><xsl:text> { _</xsl:text><xsl:value-of select="$name22"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name22"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name22"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name23"/><xsl:text> { _</xsl:text><xsl:value-of select="$name23"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name23"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name23"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name24"/><xsl:text> { _</xsl:text><xsl:value-of select="$name24"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name24"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name24"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name25"/><xsl:text> { _</xsl:text><xsl:value-of select="$name25"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name25"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name25"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name26"/><xsl:text> { _</xsl:text><xsl:value-of select="$name26"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name26"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name26"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name27"/><xsl:text> { _</xsl:text><xsl:value-of select="$name27"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name27"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name27"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name28"/><xsl:text> { _</xsl:text><xsl:value-of select="$name28"/><xsl:text> }
  </xsl:text><xsl:value-of select="$name28"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="$name28"/><xsl:text> = value }
  InvaderTimerTimeDelayHelper { _InvaderTimerTimeDelayHelper }
  InvaderTimerTimeDelayHelper=(value) { _InvaderTimerTimeDelayHelper = value }
  mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> { _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> }
  mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>=(value) { _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper = value }
  eventListenerInterfaceLastPoint { _eventListenerInterfaceLastPoint }
  eventListenerInterfaceLastPoint=(value) { _eventListenerInterfaceLastPoint = value }
  lastPointGDNode { _lastPointGDNode }
  lastPointGDNode=(value) { _lastPointGDNode = value }
  inUseMotionEventListIndex { _inUseMotionEventListIndex }
  inUseMotionEventListIndex=(value) { _inUseMotionEventListIndex = value }
  processingMotionEventListIndex { _processingMotionEventListIndex }
  processingMotionEventListIndex=(value) { _processingMotionEventListIndex = value }
  motionEventListOfList { _motionEventListOfList }
  motionEventListOfList=(value) { _motionEventListOfList = value }
  inUseScrollingMotionEventListIndex { _inUseScrollingMotionEventListIndex }
  inUseScrollingMotionEventListIndex=(value) { _inUseScrollingMotionEventListIndex = value }
  processingScrollingMotionEventListIndex { _processingScrollingMotionEventListIndex }
  processingScrollingMotionEventListIndex=(value) { _processingScrollingMotionEventListIndex = value }
  scrollingMotionEventListOfList { _scrollingMotionEventListOfList }
  scrollingMotionEventListOfList=(value) { _scrollingMotionEventListOfList = value }
  lastMotionGestureInput { _lastMotionGestureInput }
  lastMotionGestureInput=(value) { _lastMotionGestureInput = value }
  lastScrollingMotionGestureInput { _lastScrollingMotionGestureInput }
  lastScrollingMotionGestureInput=(value) { _lastScrollingMotionGestureInput = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList = value }
  layerManagerEventListener { _layerManagerEventListener }
  layerManagerEventListener=(value) { _layerManagerEventListener = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals() {
    _logUtil = null
    _commonStrings = null
    _stringUtil = null
    _EMPTY_STRING = null
    _nullUtil = null
    _arrayUtil = null
    _groupFactory = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _pointFactory = null
    _gdNodeUtil = null
    _touchMotionGestureFactory = null
    _PROCESS_RELEASE = null
    _highscoreSubmissionComplete = false
    _LandscapeBasesGDNode = null
    _PortraitBasesGDNode = null
    _graphics = null
    _ENEMY_OBJECT_GROUPS_NAME = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList = null
    _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = null
    _INVADER = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = null
    _SHIP = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList = null
    _destroyOutsideBehavior = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList = null
    _INVADER1_OBJECT_NAME = null
    _INVADER2_OBJECT_NAME = null
    _INVADER3_OBJECT_NAME = null
    _SHIP_OBJECT_NAME = null
    _BACKGROUND_OBJECT_NAME = null
    _BULLET_OBJECT_NAME = null
    _LEFT_OBJECT_NAME = null
    _RIGHT_OBJECT_NAME = null
    _FIRE_OBJECT_NAME = null
    _SCORETEXT_OBJECT_NAME = null
    _SCORENUM_OBJECT_NAME = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME = null
    _BOMB_OBJECT_NAME = null
    _COUNT_OBJECT_NAME = null
    _BOMBTEXTNUM_OBJECT_NAME = null
    _BASE_OBJECT_NAME = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _SPRITE = null
    _TEXTOBJECT__TEXT = null
    _</xsl:text><xsl:value-of select="$name17"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name18"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name19"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name20"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name21"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name22"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name23"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name24"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name25"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name26"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name27"/><xsl:text> = 0
    _</xsl:text><xsl:value-of select="$name28"/><xsl:text> = 0
    _InvaderTimerTimeDelayHelper = null
    _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper = null
    _eventListenerInterfaceLastPoint = null
    _lastPointGDNode = null
    _inUseMotionEventListIndex = 0
    _processingMotionEventListIndex = 0
    _motionEventListOfList = null
    _inUseScrollingMotionEventListIndex = 0
    _processingScrollingMotionEventListIndex = 0
    _scrollingMotionEventListOfList = null
    _lastMotionGestureInput = null
    _lastScrollingMotionGestureInput = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList = null
    _layerManagerEventListener = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _groupFactory = GroupFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gdNodeUtil = GDNodeUtil.getInstance()
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _PROCESS_RELEASE = "processReleased"
        _highscoreSubmissionComplete = false
        _LandscapeBasesGDNode = _gdNodeUtil.NULL_GDNODE
        _PortraitBasesGDNode = _gdNodeUtil.NULL_GDNODE
        _graphics = Graphics.new()
        _ENEMY_OBJECT_GROUPS_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_ENEMY_OBJECT_GROUPS_NAME)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = BasicArrayListD.new()
        _INVADER = "Invader"
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = BasicArrayListD.new()
        _SHIP = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _destroyOutsideBehavior = DestroyOutsideBehavior.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _INVADER1_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
        _INVADER2_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
        _INVADER3_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
        _SHIP_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
        _BACKGROUND_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
        _BULLET_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
        _LEFT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
        _RIGHT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
        _FIRE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
        _SCORETEXT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
        _SCORENUM_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
        _BOMB_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
        _COUNT_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
        _BOMBTEXTNUM_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
        _BASE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _SPRITE = _gameGlobals.SPRITE
        _TEXTOBJECT__TEXT = _gameGlobals.TEXTOBJECT__TEXT
        _</xsl:text><xsl:value-of select="$name17"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name18"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name19"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name20"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name21"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name22"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name23"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name24"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name25"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name26"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name27"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name28"/><xsl:text> = 0
        _InvaderTimerTimeDelayHelper = TimeDelayHelper.new(JR.i32((((1000 * _gdUtil.Variable(_</xsl:text><xsl:value-of select="$name19"/><xsl:text>)) / _gdUtil.GlobalVariable(_gameGlobals.defaultDenominator)))))
        _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> = _gdNodeUtil.NULL_GDNODE
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper = TimeDelayHelper.new((JR.i32(1000 * 15)))
        _eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        _lastPointGDNode = _gdNodeUtil.NULL_GDNODE
        _inUseMotionEventListIndex = 0
        _processingMotionEventListIndex = 0
        _motionEventListOfList = [BasicArrayListD.new(), BasicArrayListD.new()]
        _inUseScrollingMotionEventListIndex = 0
        _processingScrollingMotionEventListIndex = 0
        _scrollingMotionEventListOfList = [BasicArrayListD.new(), BasicArrayListD.new()]
        _lastMotionGestureInput = _touchMotionGestureFactory.NO_MOTION
        _lastScrollingMotionGestureInput = _touchMotionGestureFactory.NO_MOTION
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance
    }
    

    reset() {
        _</xsl:text><xsl:value-of select="$name17"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name18"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name19"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name20"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name21"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name22"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name23"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name24"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name25"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name26"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name27"/><xsl:text> = 0
        _</xsl:text><xsl:value-of select="$name28"/><xsl:text> = 0
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = 1.0
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_INVADER1_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_INVADER2_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_INVADER3_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_SHIP_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_BACKGROUND_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_BULLET_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_LEFT_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_RIGHT_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_FIRE_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_SCORETEXT_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_SCORENUM_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_BOMB_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_COUNT_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_BOMBTEXTNUM_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_BASE_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add(_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add(_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList)
        _</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add(_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList)
        var layerManagerEventHandler = LayerManagerEventHandler.getInstance()
        
        _layerManagerEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.new(this)
        layerManagerEventHandler.addListener(_layerManagerEventListener)
    }
    

    layerManagerEventListenerRemove(layerInterface) {
        if (_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
        if (_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/game/layer/behavior/DestroyOutsideBehavior" for DestroyOutsideBehavior
import "../../../../org/allbinary/game/layout/GDNodeUtil" for GDNodeUtil
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" for GDMotionGestureEventListener
import "../../../../org/allbinary/layer/event/LayerManagerEventHandler" for LayerManagerEventHandler
import "../../../../org/allbinary/layer/event/LayerManagerEventListener" for LayerManagerEventListener
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/time/TimeDelayHelper" for TimeDelayHelper
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener is LayerManagerEventListener {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener" }

  gdGameGlobals { _gdGameGlobals }
  gdGameGlobals=(value) { _gdGameGlobals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener() {
    _gdGameGlobals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener() {
                
  }
            
            construct new(gdGameGlobals) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener()
                _gdGameGlobals = gdGameGlobals
            }
            

            onDeleteLayerManagerEvent(layerManagerEvent) {
                var layerInterface = layerManagerEvent.getLayerInterface()
                _gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
            }
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDSceneGlobals" for GDSceneGlobals

//LayoutGlobals name=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals is GDSceneGlobals {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals" }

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
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  EMPTY_STRING { _EMPTY_STRING }
  EMPTY_STRING=(value) { _EMPTY_STRING = value }
  nullUtil { _nullUtil }
  nullUtil=(value) { _nullUtil = value }
  arrayUtil { _arrayUtil }
  arrayUtil=(value) { _arrayUtil = value }
  groupFactory { _groupFactory }
  groupFactory=(value) { _groupFactory = value }
  gameTickDisplayInfoSingleton { _gameTickDisplayInfoSingleton }
  gameTickDisplayInfoSingleton=(value) { _gameTickDisplayInfoSingleton = value }
  smallIntegerSingletonFactory { _smallIntegerSingletonFactory }
  smallIntegerSingletonFactory=(value) { _smallIntegerSingletonFactory = value }
  pointFactory { _pointFactory }
  pointFactory=(value) { _pointFactory = value }
  gdNodeUtil { _gdNodeUtil }
  gdNodeUtil=(value) { _gdNodeUtil = value }
  touchMotionGestureFactory { _touchMotionGestureFactory }
  touchMotionGestureFactory=(value) { _touchMotionGestureFactory = value }
  PROCESS_RELEASE { _PROCESS_RELEASE }
  PROCESS_RELEASE=(value) { _PROCESS_RELEASE = value }
  highscoreSubmissionComplete { _highscoreSubmissionComplete }
  highscoreSubmissionComplete=(value) { _highscoreSubmissionComplete = value }
  graphics { _graphics }
  graphics=(value) { _graphics = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = value }
  BACKGROUND_OBJECT_NAME { _BACKGROUND_OBJECT_NAME }
  BACKGROUND_OBJECT_NAME=(value) { _BACKGROUND_OBJECT_NAME = value }
  TITLE_OBJECT_NAME { _TITLE_OBJECT_NAME }
  TITLE_OBJECT_NAME=(value) { _TITLE_OBJECT_NAME = value }
  INSTRUCTION1_OBJECT_NAME { _INSTRUCTION1_OBJECT_NAME }
  INSTRUCTION1_OBJECT_NAME=(value) { _INSTRUCTION1_OBJECT_NAME = value }
  INSTRUCTION2_OBJECT_NAME { _INSTRUCTION2_OBJECT_NAME }
  INSTRUCTION2_OBJECT_NAME=(value) { _INSTRUCTION2_OBJECT_NAME = value }
  INSTRUCTION1B_OBJECT_NAME { _INSTRUCTION1B_OBJECT_NAME }
  INSTRUCTION1B_OBJECT_NAME=(value) { _INSTRUCTION1B_OBJECT_NAME = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  gdExtensionGDNodes { _gdExtensionGDNodes }
  gdExtensionGDNodes=(value) { _gdExtensionGDNodes = value }
  SPRITE { _SPRITE }
  SPRITE=(value) { _SPRITE = value }
  TEXTOBJECT__TEXT { _TEXTOBJECT__TEXT }
  TEXTOBJECT__TEXT=(value) { _TEXTOBJECT__TEXT = value }
  mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> { _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> }
  mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>=(value) { _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = value }
  eventListenerInterfaceLastPoint { _eventListenerInterfaceLastPoint }
  eventListenerInterfaceLastPoint=(value) { _eventListenerInterfaceLastPoint = value }
  lastPointGDNode { _lastPointGDNode }
  lastPointGDNode=(value) { _lastPointGDNode = value }
  inUseMotionEventListIndex { _inUseMotionEventListIndex }
  inUseMotionEventListIndex=(value) { _inUseMotionEventListIndex = value }
  processingMotionEventListIndex { _processingMotionEventListIndex }
  processingMotionEventListIndex=(value) { _processingMotionEventListIndex = value }
  motionEventListOfList { _motionEventListOfList }
  motionEventListOfList=(value) { _motionEventListOfList = value }
  inUseScrollingMotionEventListIndex { _inUseScrollingMotionEventListIndex }
  inUseScrollingMotionEventListIndex=(value) { _inUseScrollingMotionEventListIndex = value }
  processingScrollingMotionEventListIndex { _processingScrollingMotionEventListIndex }
  processingScrollingMotionEventListIndex=(value) { _processingScrollingMotionEventListIndex = value }
  scrollingMotionEventListOfList { _scrollingMotionEventListOfList }
  scrollingMotionEventListOfList=(value) { _scrollingMotionEventListOfList = value }
  lastMotionGestureInput { _lastMotionGestureInput }
  lastMotionGestureInput=(value) { _lastMotionGestureInput = value }
  lastScrollingMotionGestureInput { _lastScrollingMotionGestureInput }
  lastScrollingMotionGestureInput=(value) { _lastScrollingMotionGestureInput = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = value }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = value }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList }
  </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList=(value) { _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = value }
  layerManagerEventListener { _layerManagerEventListener }
  layerManagerEventListener=(value) { _layerManagerEventListener = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals() {
    _logUtil = null
    _commonStrings = null
    _stringUtil = null
    _EMPTY_STRING = null
    _nullUtil = null
    _arrayUtil = null
    _groupFactory = null
    _gameTickDisplayInfoSingleton = null
    _smallIntegerSingletonFactory = null
    _pointFactory = null
    _gdNodeUtil = null
    _touchMotionGestureFactory = null
    _PROCESS_RELEASE = null
    _highscoreSubmissionComplete = false
    _graphics = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = null
    _BACKGROUND_OBJECT_NAME = null
    _TITLE_OBJECT_NAME = null
    _INSTRUCTION1_OBJECT_NAME = null
    _INSTRUCTION2_OBJECT_NAME = null
    _INSTRUCTION1B_OBJECT_NAME = null
    _gdUtil = null
    _gameGlobals = null
    _gdExtensionGDNodes = null
    _SPRITE = null
    _TEXTOBJECT__TEXT = null
    _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = null
    _eventListenerInterfaceLastPoint = null
    _lastPointGDNode = null
    _inUseMotionEventListIndex = 0
    _processingMotionEventListIndex = 0
    _motionEventListOfList = null
    _inUseScrollingMotionEventListIndex = 0
    _processingScrollingMotionEventListIndex = 0
    _scrollingMotionEventListOfList = null
    _lastMotionGestureInput = null
    _lastScrollingMotionGestureInput = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = null
    _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = null
    _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = null
    _layerManagerEventListener = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _stringUtil = StringUtil.getInstance()
        _EMPTY_STRING = _stringUtil.EMPTY_STRING
        _nullUtil = NullUtil.getInstance()
        _arrayUtil = ArrayUtil.getInstance()
        _groupFactory = GroupFactory.getInstance()
        _gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
        _smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        _pointFactory = PointFactory.getInstance()
        _gdNodeUtil = GDNodeUtil.getInstance()
        _touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
        _PROCESS_RELEASE = "processReleased"
        _highscoreSubmissionComplete = false
        _graphics = Graphics.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList = BasicArrayListD.new()
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _BACKGROUND_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
        _TITLE_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
        _INSTRUCTION1_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
        _INSTRUCTION2_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
        _INSTRUCTION1B_OBJECT_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _gdExtensionGDNodes = GDExtensionGDNodes.getInstance()
        _SPRITE = _gameGlobals.SPRITE
        _TEXTOBJECT__TEXT = _gameGlobals.TEXTOBJECT__TEXT
        _mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> = _gdNodeUtil.NULL_GDNODE
        _eventListenerInterfaceLastPoint = GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        _lastPointGDNode = _gdNodeUtil.NULL_GDNODE
        _inUseMotionEventListIndex = 0
        _processingMotionEventListIndex = 0
        _motionEventListOfList = [BasicArrayListD.new(), BasicArrayListD.new()]
        _inUseScrollingMotionEventListIndex = 0
        _processingScrollingMotionEventListIndex = 0
        _scrollingMotionEventListOfList = [BasicArrayListD.new(), BasicArrayListD.new()]
        _lastMotionGestureInput = _touchMotionGestureFactory.NO_MOTION
        _lastScrollingMotionGestureInput = _touchMotionGestureFactory.NO_MOTION
        
        
        
        
        
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList = BasicArrayList.new(_nullUtil.NULL_OBJECT_ARRAY)
        
  }
    

    static getInstanceOrCreate() {
        if ((GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance == NullUtil.getInstance().NULL_OBJECT)) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.new()
        }
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance
    }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance
    }
    

    reset() {
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
        var scale = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        var scaleLayout = 1
        var scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0)
        _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_BACKGROUND_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_TITLE_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_INSTRUCTION1_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_INSTRUCTION2_OBJECT_NAME)
        _</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface = _groupFactory.getNextGroupByName(_INSTRUCTION1B_OBJECT_NAME)
        var layerManagerEventHandler = LayerManagerEventHandler.getInstance()
        
        _layerManagerEventListener = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener.new(this)
        layerManagerEventHandler.addListener(_layerManagerEventListener)
    }
    

    layerManagerEventListenerRemove(layerInterface) {
        if (_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface)) {
            _</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface)
            if (!_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) {
                _</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.add(layerInterface)
            } else {
            }
        }
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/game/canvas/GDExtensionGDNodes" for GDExtensionGDNodes
import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/game/layout/GDNodeUtil" for GDNodeUtil
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/input/motion/gesture/observer/GDMotionGestureEventListener" for GDMotionGestureEventListener
import "../../../../org/allbinary/layer/event/LayerManagerEventHandler" for LayerManagerEventHandler
import "../../../../org/allbinary/layer/event/LayerManagerEventListener" for LayerManagerEventListener
import "../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/util/ArrayUtil" for ArrayUtil
import "../../../../org/allbinary/util/BasicArrayList" for BasicArrayList
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "./GDGameGlobals" for GDGameGlobals
import "./GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil

class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener is LayerManagerEventListener {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLayerManagerEventListener" }

  gdGameGlobals { _gdGameGlobals }
  gdGameGlobals=(value) { _gdGameGlobals = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener() {
    _gdGameGlobals = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener() {
                
  }
            
            construct new(gdGameGlobals) {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals_LayoutSceneLa63ntListener()
                _gdGameGlobals = gdGameGlobals
            }
            

            onDeleteLayerManagerEvent(layerManagerEvent) {
                var layerInterface = layerManagerEvent.getLayerInterface()
                _gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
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
<xsl:variable name="name17" select="$scene/variables[1]/name"/>
<xsl:variable name="name18" select="$scene/variables[2]/name"/>
<xsl:variable name="name19" select="$scene/variables[3]/name"/>
<xsl:variable name="name20" select="$scene/variables[4]/name"/>
<xsl:variable name="name21" select="$scene/variables[5]/name"/>
<xsl:variable name="name22" select="$scene/variables[6]/name"/>
<xsl:variable name="name23" select="$scene/variables[7]/name"/>
<xsl:variable name="name24" select="$scene/variables[8]/name"/>
<xsl:variable name="name25" select="$scene/variables[9]/name"/>
<xsl:variable name="name26" select="$scene/variables[10]/name"/>
<xsl:variable name="name27" select="$scene/variables[11]/name"/>
<xsl:variable name="name28" select="$scene/variables[12]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
