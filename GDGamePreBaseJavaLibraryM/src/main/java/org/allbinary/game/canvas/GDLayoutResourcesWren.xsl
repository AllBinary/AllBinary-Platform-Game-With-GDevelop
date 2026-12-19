<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Layout name=Phase1
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  INVADER1_IMAGE_ARRAY_NAME { _INVADER1_IMAGE_ARRAY_NAME }
  INVADER1_IMAGE_ARRAY_NAME=(value) { _INVADER1_IMAGE_ARRAY_NAME = value }
  INVADER1_ANIMATION_NAME { _INVADER1_ANIMATION_NAME }
  INVADER1_ANIMATION_NAME=(value) { _INVADER1_ANIMATION_NAME = value }
  INVADER1_PROCEDURAL_ANIMATION_NAME { _INVADER1_PROCEDURAL_ANIMATION_NAME }
  INVADER1_PROCEDURAL_ANIMATION_NAME=(value) { _INVADER1_PROCEDURAL_ANIMATION_NAME = value }
  INVADER1_RECTANGLE_NAME { _INVADER1_RECTANGLE_NAME }
  INVADER1_RECTANGLE_NAME=(value) { _INVADER1_RECTANGLE_NAME = value }
  INVADER2_IMAGE_ARRAY_NAME { _INVADER2_IMAGE_ARRAY_NAME }
  INVADER2_IMAGE_ARRAY_NAME=(value) { _INVADER2_IMAGE_ARRAY_NAME = value }
  INVADER2_ANIMATION_NAME { _INVADER2_ANIMATION_NAME }
  INVADER2_ANIMATION_NAME=(value) { _INVADER2_ANIMATION_NAME = value }
  INVADER2_PROCEDURAL_ANIMATION_NAME { _INVADER2_PROCEDURAL_ANIMATION_NAME }
  INVADER2_PROCEDURAL_ANIMATION_NAME=(value) { _INVADER2_PROCEDURAL_ANIMATION_NAME = value }
  INVADER2_RECTANGLE_NAME { _INVADER2_RECTANGLE_NAME }
  INVADER2_RECTANGLE_NAME=(value) { _INVADER2_RECTANGLE_NAME = value }
  INVADER3_IMAGE_ARRAY_NAME { _INVADER3_IMAGE_ARRAY_NAME }
  INVADER3_IMAGE_ARRAY_NAME=(value) { _INVADER3_IMAGE_ARRAY_NAME = value }
  INVADER3_ANIMATION_NAME { _INVADER3_ANIMATION_NAME }
  INVADER3_ANIMATION_NAME=(value) { _INVADER3_ANIMATION_NAME = value }
  INVADER3_PROCEDURAL_ANIMATION_NAME { _INVADER3_PROCEDURAL_ANIMATION_NAME }
  INVADER3_PROCEDURAL_ANIMATION_NAME=(value) { _INVADER3_PROCEDURAL_ANIMATION_NAME = value }
  INVADER3_RECTANGLE_NAME { _INVADER3_RECTANGLE_NAME }
  INVADER3_RECTANGLE_NAME=(value) { _INVADER3_RECTANGLE_NAME = value }
  SHIP_IMAGE_ARRAY_NAME { _SHIP_IMAGE_ARRAY_NAME }
  SHIP_IMAGE_ARRAY_NAME=(value) { _SHIP_IMAGE_ARRAY_NAME = value }
  SHIP_ANIMATION_NAME { _SHIP_ANIMATION_NAME }
  SHIP_ANIMATION_NAME=(value) { _SHIP_ANIMATION_NAME = value }
  SHIP_PROCEDURAL_ANIMATION_NAME { _SHIP_PROCEDURAL_ANIMATION_NAME }
  SHIP_PROCEDURAL_ANIMATION_NAME=(value) { _SHIP_PROCEDURAL_ANIMATION_NAME = value }
  SHIP_RECTANGLE_NAME { _SHIP_RECTANGLE_NAME }
  SHIP_RECTANGLE_NAME=(value) { _SHIP_RECTANGLE_NAME = value }
  BACKGROUND_IMAGE_ARRAY_NAME { _BACKGROUND_IMAGE_ARRAY_NAME }
  BACKGROUND_IMAGE_ARRAY_NAME=(value) { _BACKGROUND_IMAGE_ARRAY_NAME = value }
  BACKGROUND_ANIMATION_NAME { _BACKGROUND_ANIMATION_NAME }
  BACKGROUND_ANIMATION_NAME=(value) { _BACKGROUND_ANIMATION_NAME = value }
  BACKGROUND_PROCEDURAL_ANIMATION_NAME { _BACKGROUND_PROCEDURAL_ANIMATION_NAME }
  BACKGROUND_PROCEDURAL_ANIMATION_NAME=(value) { _BACKGROUND_PROCEDURAL_ANIMATION_NAME = value }
  BACKGROUND_RECTANGLE_NAME { _BACKGROUND_RECTANGLE_NAME }
  BACKGROUND_RECTANGLE_NAME=(value) { _BACKGROUND_RECTANGLE_NAME = value }
  BULLET_IMAGE_ARRAY_NAME { _BULLET_IMAGE_ARRAY_NAME }
  BULLET_IMAGE_ARRAY_NAME=(value) { _BULLET_IMAGE_ARRAY_NAME = value }
  BULLET_ANIMATION_NAME { _BULLET_ANIMATION_NAME }
  BULLET_ANIMATION_NAME=(value) { _BULLET_ANIMATION_NAME = value }
  BULLET_PROCEDURAL_ANIMATION_NAME { _BULLET_PROCEDURAL_ANIMATION_NAME }
  BULLET_PROCEDURAL_ANIMATION_NAME=(value) { _BULLET_PROCEDURAL_ANIMATION_NAME = value }
  BULLET_RECTANGLE_NAME { _BULLET_RECTANGLE_NAME }
  BULLET_RECTANGLE_NAME=(value) { _BULLET_RECTANGLE_NAME = value }
  LEFT_IMAGE_ARRAY_NAME { _LEFT_IMAGE_ARRAY_NAME }
  LEFT_IMAGE_ARRAY_NAME=(value) { _LEFT_IMAGE_ARRAY_NAME = value }
  LEFT_ANIMATION_NAME { _LEFT_ANIMATION_NAME }
  LEFT_ANIMATION_NAME=(value) { _LEFT_ANIMATION_NAME = value }
  LEFT_PROCEDURAL_ANIMATION_NAME { _LEFT_PROCEDURAL_ANIMATION_NAME }
  LEFT_PROCEDURAL_ANIMATION_NAME=(value) { _LEFT_PROCEDURAL_ANIMATION_NAME = value }
  LEFT_RECTANGLE_NAME { _LEFT_RECTANGLE_NAME }
  LEFT_RECTANGLE_NAME=(value) { _LEFT_RECTANGLE_NAME = value }
  RIGHT_IMAGE_ARRAY_NAME { _RIGHT_IMAGE_ARRAY_NAME }
  RIGHT_IMAGE_ARRAY_NAME=(value) { _RIGHT_IMAGE_ARRAY_NAME = value }
  RIGHT_ANIMATION_NAME { _RIGHT_ANIMATION_NAME }
  RIGHT_ANIMATION_NAME=(value) { _RIGHT_ANIMATION_NAME = value }
  RIGHT_PROCEDURAL_ANIMATION_NAME { _RIGHT_PROCEDURAL_ANIMATION_NAME }
  RIGHT_PROCEDURAL_ANIMATION_NAME=(value) { _RIGHT_PROCEDURAL_ANIMATION_NAME = value }
  RIGHT_RECTANGLE_NAME { _RIGHT_RECTANGLE_NAME }
  RIGHT_RECTANGLE_NAME=(value) { _RIGHT_RECTANGLE_NAME = value }
  FIRE_IMAGE_ARRAY_NAME { _FIRE_IMAGE_ARRAY_NAME }
  FIRE_IMAGE_ARRAY_NAME=(value) { _FIRE_IMAGE_ARRAY_NAME = value }
  FIRE_ANIMATION_NAME { _FIRE_ANIMATION_NAME }
  FIRE_ANIMATION_NAME=(value) { _FIRE_ANIMATION_NAME = value }
  FIRE_PROCEDURAL_ANIMATION_NAME { _FIRE_PROCEDURAL_ANIMATION_NAME }
  FIRE_PROCEDURAL_ANIMATION_NAME=(value) { _FIRE_PROCEDURAL_ANIMATION_NAME = value }
  FIRE_RECTANGLE_NAME { _FIRE_RECTANGLE_NAME }
  FIRE_RECTANGLE_NAME=(value) { _FIRE_RECTANGLE_NAME = value }
  SCORETEXT_IMAGE_ARRAY_NAME { _SCORETEXT_IMAGE_ARRAY_NAME }
  SCORETEXT_IMAGE_ARRAY_NAME=(value) { _SCORETEXT_IMAGE_ARRAY_NAME = value }
  SCORETEXT_ANIMATION_NAME { _SCORETEXT_ANIMATION_NAME }
  SCORETEXT_ANIMATION_NAME=(value) { _SCORETEXT_ANIMATION_NAME = value }
  SCORETEXT_PROCEDURAL_ANIMATION_NAME { _SCORETEXT_PROCEDURAL_ANIMATION_NAME }
  SCORETEXT_PROCEDURAL_ANIMATION_NAME=(value) { _SCORETEXT_PROCEDURAL_ANIMATION_NAME = value }
  SCORETEXT_RECTANGLE_NAME { _SCORETEXT_RECTANGLE_NAME }
  SCORETEXT_RECTANGLE_NAME=(value) { _SCORETEXT_RECTANGLE_NAME = value }
  SCORENUM_IMAGE_ARRAY_NAME { _SCORENUM_IMAGE_ARRAY_NAME }
  SCORENUM_IMAGE_ARRAY_NAME=(value) { _SCORENUM_IMAGE_ARRAY_NAME = value }
  SCORENUM_ANIMATION_NAME { _SCORENUM_ANIMATION_NAME }
  SCORENUM_ANIMATION_NAME=(value) { _SCORENUM_ANIMATION_NAME = value }
  SCORENUM_PROCEDURAL_ANIMATION_NAME { _SCORENUM_PROCEDURAL_ANIMATION_NAME }
  SCORENUM_PROCEDURAL_ANIMATION_NAME=(value) { _SCORENUM_PROCEDURAL_ANIMATION_NAME = value }
  SCORENUM_RECTANGLE_NAME { _SCORENUM_RECTANGLE_NAME }
  SCORENUM_RECTANGLE_NAME=(value) { _SCORENUM_RECTANGLE_NAME = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = value }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME }
  </xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME=(value) { _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME = value }
  BOMB_IMAGE_ARRAY_NAME { _BOMB_IMAGE_ARRAY_NAME }
  BOMB_IMAGE_ARRAY_NAME=(value) { _BOMB_IMAGE_ARRAY_NAME = value }
  BOMB_ANIMATION_NAME { _BOMB_ANIMATION_NAME }
  BOMB_ANIMATION_NAME=(value) { _BOMB_ANIMATION_NAME = value }
  BOMB_PROCEDURAL_ANIMATION_NAME { _BOMB_PROCEDURAL_ANIMATION_NAME }
  BOMB_PROCEDURAL_ANIMATION_NAME=(value) { _BOMB_PROCEDURAL_ANIMATION_NAME = value }
  BOMB_RECTANGLE_NAME { _BOMB_RECTANGLE_NAME }
  BOMB_RECTANGLE_NAME=(value) { _BOMB_RECTANGLE_NAME = value }
  COUNT_IMAGE_ARRAY_NAME { _COUNT_IMAGE_ARRAY_NAME }
  COUNT_IMAGE_ARRAY_NAME=(value) { _COUNT_IMAGE_ARRAY_NAME = value }
  COUNT_ANIMATION_NAME { _COUNT_ANIMATION_NAME }
  COUNT_ANIMATION_NAME=(value) { _COUNT_ANIMATION_NAME = value }
  COUNT_PROCEDURAL_ANIMATION_NAME { _COUNT_PROCEDURAL_ANIMATION_NAME }
  COUNT_PROCEDURAL_ANIMATION_NAME=(value) { _COUNT_PROCEDURAL_ANIMATION_NAME = value }
  COUNT_RECTANGLE_NAME { _COUNT_RECTANGLE_NAME }
  COUNT_RECTANGLE_NAME=(value) { _COUNT_RECTANGLE_NAME = value }
  BOMBTEXTNUM_IMAGE_ARRAY_NAME { _BOMBTEXTNUM_IMAGE_ARRAY_NAME }
  BOMBTEXTNUM_IMAGE_ARRAY_NAME=(value) { _BOMBTEXTNUM_IMAGE_ARRAY_NAME = value }
  BOMBTEXTNUM_ANIMATION_NAME { _BOMBTEXTNUM_ANIMATION_NAME }
  BOMBTEXTNUM_ANIMATION_NAME=(value) { _BOMBTEXTNUM_ANIMATION_NAME = value }
  BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME { _BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME }
  BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME=(value) { _BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = value }
  BOMBTEXTNUM_RECTANGLE_NAME { _BOMBTEXTNUM_RECTANGLE_NAME }
  BOMBTEXTNUM_RECTANGLE_NAME=(value) { _BOMBTEXTNUM_RECTANGLE_NAME = value }
  BASE_IMAGE_ARRAY_NAME { _BASE_IMAGE_ARRAY_NAME }
  BASE_IMAGE_ARRAY_NAME=(value) { _BASE_IMAGE_ARRAY_NAME = value }
  BASE_ANIMATION_NAME { _BASE_ANIMATION_NAME }
  BASE_ANIMATION_NAME=(value) { _BASE_ANIMATION_NAME = value }
  BASE_PROCEDURAL_ANIMATION_NAME { _BASE_PROCEDURAL_ANIMATION_NAME }
  BASE_PROCEDURAL_ANIMATION_NAME=(value) { _BASE_PROCEDURAL_ANIMATION_NAME = value }
  BASE_RECTANGLE_NAME { _BASE_RECTANGLE_NAME }
  BASE_RECTANGLE_NAME=(value) { _BASE_RECTANGLE_NAME = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources() {
    _INVADER1_IMAGE_ARRAY_NAME = null
    _INVADER1_ANIMATION_NAME = null
    _INVADER1_PROCEDURAL_ANIMATION_NAME = null
    _INVADER1_RECTANGLE_NAME = null
    _INVADER2_IMAGE_ARRAY_NAME = null
    _INVADER2_ANIMATION_NAME = null
    _INVADER2_PROCEDURAL_ANIMATION_NAME = null
    _INVADER2_RECTANGLE_NAME = null
    _INVADER3_IMAGE_ARRAY_NAME = null
    _INVADER3_ANIMATION_NAME = null
    _INVADER3_PROCEDURAL_ANIMATION_NAME = null
    _INVADER3_RECTANGLE_NAME = null
    _SHIP_IMAGE_ARRAY_NAME = null
    _SHIP_ANIMATION_NAME = null
    _SHIP_PROCEDURAL_ANIMATION_NAME = null
    _SHIP_RECTANGLE_NAME = null
    _BACKGROUND_IMAGE_ARRAY_NAME = null
    _BACKGROUND_ANIMATION_NAME = null
    _BACKGROUND_PROCEDURAL_ANIMATION_NAME = null
    _BACKGROUND_RECTANGLE_NAME = null
    _BULLET_IMAGE_ARRAY_NAME = null
    _BULLET_ANIMATION_NAME = null
    _BULLET_PROCEDURAL_ANIMATION_NAME = null
    _BULLET_RECTANGLE_NAME = null
    _LEFT_IMAGE_ARRAY_NAME = null
    _LEFT_ANIMATION_NAME = null
    _LEFT_PROCEDURAL_ANIMATION_NAME = null
    _LEFT_RECTANGLE_NAME = null
    _RIGHT_IMAGE_ARRAY_NAME = null
    _RIGHT_ANIMATION_NAME = null
    _RIGHT_PROCEDURAL_ANIMATION_NAME = null
    _RIGHT_RECTANGLE_NAME = null
    _FIRE_IMAGE_ARRAY_NAME = null
    _FIRE_ANIMATION_NAME = null
    _FIRE_PROCEDURAL_ANIMATION_NAME = null
    _FIRE_RECTANGLE_NAME = null
    _SCORETEXT_IMAGE_ARRAY_NAME = null
    _SCORETEXT_ANIMATION_NAME = null
    _SCORETEXT_PROCEDURAL_ANIMATION_NAME = null
    _SCORETEXT_RECTANGLE_NAME = null
    _SCORENUM_IMAGE_ARRAY_NAME = null
    _SCORENUM_ANIMATION_NAME = null
    _SCORENUM_PROCEDURAL_ANIMATION_NAME = null
    _SCORENUM_RECTANGLE_NAME = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = null
    _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME = null
    _BOMB_IMAGE_ARRAY_NAME = null
    _BOMB_ANIMATION_NAME = null
    _BOMB_PROCEDURAL_ANIMATION_NAME = null
    _BOMB_RECTANGLE_NAME = null
    _COUNT_IMAGE_ARRAY_NAME = null
    _COUNT_ANIMATION_NAME = null
    _COUNT_PROCEDURAL_ANIMATION_NAME = null
    _COUNT_RECTANGLE_NAME = null
    _BOMBTEXTNUM_IMAGE_ARRAY_NAME = null
    _BOMBTEXTNUM_ANIMATION_NAME = null
    _BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = null
    _BOMBTEXTNUM_RECTANGLE_NAME = null
    _BASE_IMAGE_ARRAY_NAME = null
    _BASE_ANIMATION_NAME = null
    _BASE_PROCEDURAL_ANIMATION_NAME = null
    _BASE_RECTANGLE_NAME = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources() {
        _INVADER1_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"
        _INVADER1_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"
        _INVADER1_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"
        _INVADER1_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"
        _INVADER2_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"
        _INVADER2_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"
        _INVADER2_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"
        _INVADER2_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"
        _INVADER3_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"
        _INVADER3_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"
        _INVADER3_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"
        _INVADER3_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"
        _SHIP_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"
        _SHIP_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"
        _SHIP_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"
        _SHIP_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"
        _BACKGROUND_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"
        _BACKGROUND_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"
        _BACKGROUND_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"
        _BACKGROUND_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"
        _BULLET_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array"
        _BULLET_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation"
        _BULLET_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation"
        _BULLET_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle"
        _LEFT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array"
        _LEFT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation"
        _LEFT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation"
        _LEFT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle"
        _RIGHT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array"
        _RIGHT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation"
        _RIGHT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation"
        _RIGHT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle"
        _FIRE_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array"
        _FIRE_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation"
        _FIRE_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation"
        _FIRE_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle"
        _SCORETEXT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array"
        _SCORETEXT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation"
        _SCORETEXT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation"
        _SCORETEXT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle"
        _SCORENUM_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array"
        _SCORENUM_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation"
        _SCORENUM_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation"
        _SCORENUM_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle"
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"
        _</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"
        _BOMB_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array"
        _BOMB_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation"
        _BOMB_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation"
        _BOMB_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle"
        _COUNT_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array"
        _COUNT_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation"
        _COUNT_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation"
        _COUNT_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle"
        _BOMBTEXTNUM_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array"
        _BOMBTEXTNUM_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation"
        _BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation"
        _BOMBTEXTNUM_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle"
        _BASE_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array"
        _BASE_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation"
        _BASE_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation"
        _BASE_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle"
  }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources()
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name12"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR
import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation

//Layout name=</xsl:text><xsl:value-of select="$name11"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources is SpecialAnimation {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  BACKGROUND_IMAGE_ARRAY_NAME { _BACKGROUND_IMAGE_ARRAY_NAME }
  BACKGROUND_IMAGE_ARRAY_NAME=(value) { _BACKGROUND_IMAGE_ARRAY_NAME = value }
  BACKGROUND_ANIMATION_NAME { _BACKGROUND_ANIMATION_NAME }
  BACKGROUND_ANIMATION_NAME=(value) { _BACKGROUND_ANIMATION_NAME = value }
  BACKGROUND_PROCEDURAL_ANIMATION_NAME { _BACKGROUND_PROCEDURAL_ANIMATION_NAME }
  BACKGROUND_PROCEDURAL_ANIMATION_NAME=(value) { _BACKGROUND_PROCEDURAL_ANIMATION_NAME = value }
  BACKGROUND_RECTANGLE_NAME { _BACKGROUND_RECTANGLE_NAME }
  BACKGROUND_RECTANGLE_NAME=(value) { _BACKGROUND_RECTANGLE_NAME = value }
  TITLE_IMAGE_ARRAY_NAME { _TITLE_IMAGE_ARRAY_NAME }
  TITLE_IMAGE_ARRAY_NAME=(value) { _TITLE_IMAGE_ARRAY_NAME = value }
  TITLE_ANIMATION_NAME { _TITLE_ANIMATION_NAME }
  TITLE_ANIMATION_NAME=(value) { _TITLE_ANIMATION_NAME = value }
  TITLE_PROCEDURAL_ANIMATION_NAME { _TITLE_PROCEDURAL_ANIMATION_NAME }
  TITLE_PROCEDURAL_ANIMATION_NAME=(value) { _TITLE_PROCEDURAL_ANIMATION_NAME = value }
  TITLE_RECTANGLE_NAME { _TITLE_RECTANGLE_NAME }
  TITLE_RECTANGLE_NAME=(value) { _TITLE_RECTANGLE_NAME = value }
  INSTRUCTION1_IMAGE_ARRAY_NAME { _INSTRUCTION1_IMAGE_ARRAY_NAME }
  INSTRUCTION1_IMAGE_ARRAY_NAME=(value) { _INSTRUCTION1_IMAGE_ARRAY_NAME = value }
  INSTRUCTION1_ANIMATION_NAME { _INSTRUCTION1_ANIMATION_NAME }
  INSTRUCTION1_ANIMATION_NAME=(value) { _INSTRUCTION1_ANIMATION_NAME = value }
  INSTRUCTION1_PROCEDURAL_ANIMATION_NAME { _INSTRUCTION1_PROCEDURAL_ANIMATION_NAME }
  INSTRUCTION1_PROCEDURAL_ANIMATION_NAME=(value) { _INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = value }
  INSTRUCTION1_RECTANGLE_NAME { _INSTRUCTION1_RECTANGLE_NAME }
  INSTRUCTION1_RECTANGLE_NAME=(value) { _INSTRUCTION1_RECTANGLE_NAME = value }
  INSTRUCTION2_IMAGE_ARRAY_NAME { _INSTRUCTION2_IMAGE_ARRAY_NAME }
  INSTRUCTION2_IMAGE_ARRAY_NAME=(value) { _INSTRUCTION2_IMAGE_ARRAY_NAME = value }
  INSTRUCTION2_ANIMATION_NAME { _INSTRUCTION2_ANIMATION_NAME }
  INSTRUCTION2_ANIMATION_NAME=(value) { _INSTRUCTION2_ANIMATION_NAME = value }
  INSTRUCTION2_PROCEDURAL_ANIMATION_NAME { _INSTRUCTION2_PROCEDURAL_ANIMATION_NAME }
  INSTRUCTION2_PROCEDURAL_ANIMATION_NAME=(value) { _INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = value }
  INSTRUCTION2_RECTANGLE_NAME { _INSTRUCTION2_RECTANGLE_NAME }
  INSTRUCTION2_RECTANGLE_NAME=(value) { _INSTRUCTION2_RECTANGLE_NAME = value }
  INSTRUCTION1B_IMAGE_ARRAY_NAME { _INSTRUCTION1B_IMAGE_ARRAY_NAME }
  INSTRUCTION1B_IMAGE_ARRAY_NAME=(value) { _INSTRUCTION1B_IMAGE_ARRAY_NAME = value }
  INSTRUCTION1B_ANIMATION_NAME { _INSTRUCTION1B_ANIMATION_NAME }
  INSTRUCTION1B_ANIMATION_NAME=(value) { _INSTRUCTION1B_ANIMATION_NAME = value }
  INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME { _INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME }
  INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME=(value) { _INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = value }
  INSTRUCTION1B_RECTANGLE_NAME { _INSTRUCTION1B_RECTANGLE_NAME }
  INSTRUCTION1B_RECTANGLE_NAME=(value) { _INSTRUCTION1B_RECTANGLE_NAME = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources() {
    _BACKGROUND_IMAGE_ARRAY_NAME = null
    _BACKGROUND_ANIMATION_NAME = null
    _BACKGROUND_PROCEDURAL_ANIMATION_NAME = null
    _BACKGROUND_RECTANGLE_NAME = null
    _TITLE_IMAGE_ARRAY_NAME = null
    _TITLE_ANIMATION_NAME = null
    _TITLE_PROCEDURAL_ANIMATION_NAME = null
    _TITLE_RECTANGLE_NAME = null
    _INSTRUCTION1_IMAGE_ARRAY_NAME = null
    _INSTRUCTION1_ANIMATION_NAME = null
    _INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = null
    _INSTRUCTION1_RECTANGLE_NAME = null
    _INSTRUCTION2_IMAGE_ARRAY_NAME = null
    _INSTRUCTION2_ANIMATION_NAME = null
    _INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = null
    _INSTRUCTION2_RECTANGLE_NAME = null
    _INSTRUCTION1B_IMAGE_ARRAY_NAME = null
    _INSTRUCTION1B_ANIMATION_NAME = null
    _INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = null
    _INSTRUCTION1B_RECTANGLE_NAME = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources() {
        _BACKGROUND_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"
        _BACKGROUND_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"
        _BACKGROUND_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"
        _BACKGROUND_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"
        _TITLE_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"
        _TITLE_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"
        _TITLE_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"
        _TITLE_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"
        _INSTRUCTION1_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"
        _INSTRUCTION1_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"
        _INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"
        _INSTRUCTION1_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"
        _INSTRUCTION2_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"
        _INSTRUCTION2_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"
        _INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"
        _INSTRUCTION2_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"
        _INSTRUCTION1B_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"
        _INSTRUCTION1B_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"
        _INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"
        _INSTRUCTION1B_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"
  }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources()
        super(AnimationBehavior.getInstance())
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources()
    }
}

import "../../../../org/allbinary/animation/AnimationBehavior" for AnimationBehavior

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[12]/name"/>
<xsl:variable name="name10" select="$scene/objects[1]/name"/>
<xsl:variable name="name11" select="$scene/objects[2]/name"/>
<xsl:variable name="name12" select="$scene/objects[3]/name"/>
<xsl:variable name="name13" select="$scene/objects[6]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
