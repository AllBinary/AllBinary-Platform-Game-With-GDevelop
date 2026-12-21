<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:choose>
<xsl:when test="$index = 0"><xsl:text>;;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>
(ns GD0SpecialAnimationResources)

(JR/register 'GD0SpecialAnimationResources 'SpecialAnimation '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GD0SpecialAnimationResources/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :INVADER1_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :INVADER1_ANIMATION_NAME nil)
  (JR/fdefault this :INVADER1_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :INVADER1_RECTANGLE_NAME nil)
  (JR/fdefault this :INVADER2_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :INVADER2_ANIMATION_NAME nil)
  (JR/fdefault this :INVADER2_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :INVADER2_RECTANGLE_NAME nil)
  (JR/fdefault this :INVADER3_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :INVADER3_ANIMATION_NAME nil)
  (JR/fdefault this :INVADER3_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :INVADER3_RECTANGLE_NAME nil)
  (JR/fdefault this :SHIP_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :SHIP_ANIMATION_NAME nil)
  (JR/fdefault this :SHIP_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :SHIP_RECTANGLE_NAME nil)
  (JR/fdefault this :BACKGROUND_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :BACKGROUND_ANIMATION_NAME nil)
  (JR/fdefault this :BACKGROUND_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :BACKGROUND_RECTANGLE_NAME nil)
  (JR/fdefault this :BULLET_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :BULLET_ANIMATION_NAME nil)
  (JR/fdefault this :BULLET_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :BULLET_RECTANGLE_NAME nil)
  (JR/fdefault this :LEFT_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :LEFT_ANIMATION_NAME nil)
  (JR/fdefault this :LEFT_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :LEFT_RECTANGLE_NAME nil)
  (JR/fdefault this :RIGHT_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :RIGHT_ANIMATION_NAME nil)
  (JR/fdefault this :RIGHT_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :RIGHT_RECTANGLE_NAME nil)
  (JR/fdefault this :FIRE_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :FIRE_ANIMATION_NAME nil)
  (JR/fdefault this :FIRE_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :FIRE_RECTANGLE_NAME nil)
  (JR/fdefault this :SCORETEXT_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :SCORETEXT_ANIMATION_NAME nil)
  (JR/fdefault this :SCORETEXT_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :SCORETEXT_RECTANGLE_NAME nil)
  (JR/fdefault this :SCORENUM_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :SCORENUM_ANIMATION_NAME nil)
  (JR/fdefault this :SCORENUM_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :SCORENUM_RECTANGLE_NAME nil)
  (JR/fdefault this :UFO_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :UFO_ANIMATION_NAME nil)
  (JR/fdefault this :UFO_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :UFO_RECTANGLE_NAME nil)
  (JR/fdefault this :BOMB_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :BOMB_ANIMATION_NAME nil)
  (JR/fdefault this :BOMB_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :BOMB_RECTANGLE_NAME nil)
  (JR/fdefault this :COUNT_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :COUNT_ANIMATION_NAME nil)
  (JR/fdefault this :COUNT_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :COUNT_RECTANGLE_NAME nil)
  (JR/fdefault this :BOMBTEXTNUM_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :BOMBTEXTNUM_ANIMATION_NAME nil)
  (JR/fdefault this :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :BOMBTEXTNUM_RECTANGLE_NAME nil)
  (JR/fdefault this :BASE_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :BASE_ANIMATION_NAME nil)
  (JR/fdefault this :BASE_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :BASE_RECTANGLE_NAME nil)
    (JR/fset this :INVADER1_IMAGE_ARRAY_NAME "Invader1_image_array")
    (JR/fset this :INVADER1_ANIMATION_NAME "Invader1_animation")
    (JR/fset this :INVADER1_PROCEDURAL_ANIMATION_NAME "Invader1_procedural_animation")
    (JR/fset this :INVADER1_RECTANGLE_NAME "Invader1_rectangle")
    (JR/fset this :INVADER2_IMAGE_ARRAY_NAME "Invader2_image_array")
    (JR/fset this :INVADER2_ANIMATION_NAME "Invader2_animation")
    (JR/fset this :INVADER2_PROCEDURAL_ANIMATION_NAME "Invader2_procedural_animation")
    (JR/fset this :INVADER2_RECTANGLE_NAME "Invader2_rectangle")
    (JR/fset this :INVADER3_IMAGE_ARRAY_NAME "Invader3_image_array")
    (JR/fset this :INVADER3_ANIMATION_NAME "Invader3_animation")
    (JR/fset this :INVADER3_PROCEDURAL_ANIMATION_NAME "Invader3_procedural_animation")
    (JR/fset this :INVADER3_RECTANGLE_NAME "Invader3_rectangle")
    (JR/fset this :SHIP_IMAGE_ARRAY_NAME "Ship_image_array")
    (JR/fset this :SHIP_ANIMATION_NAME "Ship_animation")
    (JR/fset this :SHIP_PROCEDURAL_ANIMATION_NAME "Ship_procedural_animation")
    (JR/fset this :SHIP_RECTANGLE_NAME "Ship_rectangle")
    (JR/fset this :BACKGROUND_IMAGE_ARRAY_NAME "Background_image_array")
    (JR/fset this :BACKGROUND_ANIMATION_NAME "Background_animation")
    (JR/fset this :BACKGROUND_PROCEDURAL_ANIMATION_NAME "Background_procedural_animation")
    (JR/fset this :BACKGROUND_RECTANGLE_NAME "Background_rectangle")
    (JR/fset this :BULLET_IMAGE_ARRAY_NAME "Bullet_image_array")
    (JR/fset this :BULLET_ANIMATION_NAME "Bullet_animation")
    (JR/fset this :BULLET_PROCEDURAL_ANIMATION_NAME "Bullet_procedural_animation")
    (JR/fset this :BULLET_RECTANGLE_NAME "Bullet_rectangle")
    (JR/fset this :LEFT_IMAGE_ARRAY_NAME "Left_image_array")
    (JR/fset this :LEFT_ANIMATION_NAME "Left_animation")
    (JR/fset this :LEFT_PROCEDURAL_ANIMATION_NAME "Left_procedural_animation")
    (JR/fset this :LEFT_RECTANGLE_NAME "Left_rectangle")
    (JR/fset this :RIGHT_IMAGE_ARRAY_NAME "Right_image_array")
    (JR/fset this :RIGHT_ANIMATION_NAME "Right_animation")
    (JR/fset this :RIGHT_PROCEDURAL_ANIMATION_NAME "Right_procedural_animation")
    (JR/fset this :RIGHT_RECTANGLE_NAME "Right_rectangle")
    (JR/fset this :FIRE_IMAGE_ARRAY_NAME "Fire_image_array")
    (JR/fset this :FIRE_ANIMATION_NAME "Fire_animation")
    (JR/fset this :FIRE_PROCEDURAL_ANIMATION_NAME "Fire_procedural_animation")
    (JR/fset this :FIRE_RECTANGLE_NAME "Fire_rectangle")
    (JR/fset this :SCORETEXT_IMAGE_ARRAY_NAME "ScoreTEXT_image_array")
    (JR/fset this :SCORETEXT_ANIMATION_NAME "ScoreTEXT_animation")
    (JR/fset this :SCORETEXT_PROCEDURAL_ANIMATION_NAME "ScoreTEXT_procedural_animation")
    (JR/fset this :SCORETEXT_RECTANGLE_NAME "ScoreTEXT_rectangle")
    (JR/fset this :SCORENUM_IMAGE_ARRAY_NAME "ScoreNUM_image_array")
    (JR/fset this :SCORENUM_ANIMATION_NAME "ScoreNUM_animation")
    (JR/fset this :SCORENUM_PROCEDURAL_ANIMATION_NAME "ScoreNUM_procedural_animation")
    (JR/fset this :SCORENUM_RECTANGLE_NAME "ScoreNUM_rectangle")
    (JR/fset this :UFO_IMAGE_ARRAY_NAME "UFO_image_array")
    (JR/fset this :UFO_ANIMATION_NAME "UFO_animation")
    (JR/fset this :UFO_PROCEDURAL_ANIMATION_NAME "UFO_procedural_animation")
    (JR/fset this :UFO_RECTANGLE_NAME "UFO_rectangle")
    (JR/fset this :BOMB_IMAGE_ARRAY_NAME "Bomb_image_array")
    (JR/fset this :BOMB_ANIMATION_NAME "Bomb_animation")
    (JR/fset this :BOMB_PROCEDURAL_ANIMATION_NAME "Bomb_procedural_animation")
    (JR/fset this :BOMB_RECTANGLE_NAME "Bomb_rectangle")
    (JR/fset this :COUNT_IMAGE_ARRAY_NAME "Count_image_array")
    (JR/fset this :COUNT_ANIMATION_NAME "Count_animation")
    (JR/fset this :COUNT_PROCEDURAL_ANIMATION_NAME "Count_procedural_animation")
    (JR/fset this :COUNT_RECTANGLE_NAME "Count_rectangle")
    (JR/fset this :BOMBTEXTNUM_IMAGE_ARRAY_NAME "BombTextNUM_image_array")
    (JR/fset this :BOMBTEXTNUM_ANIMATION_NAME "BombTextNUM_animation")
    (JR/fset this :BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME "BombTextNUM_procedural_animation")
    (JR/fset this :BOMBTEXTNUM_RECTANGLE_NAME "BombTextNUM_rectangle")
    (JR/fset this :BASE_IMAGE_ARRAY_NAME "Base_image_array")
    (JR/fset this :BASE_ANIMATION_NAME "Base_animation")
    (JR/fset this :BASE_PROCEDURAL_ANIMATION_NAME "Base_procedural_animation")
    (JR/fset this :BASE_RECTANGLE_NAME "Base_rectangle")
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD0SpecialAnimationResources/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD0SpecialAnimationResources)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;;Layout name=Title
(ns GD1SpecialAnimationResources)

(JR/register 'GD1SpecialAnimationResources 'SpecialAnimation '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GD1SpecialAnimationResources/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :BACKGROUND_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :BACKGROUND_ANIMATION_NAME nil)
  (JR/fdefault this :BACKGROUND_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :BACKGROUND_RECTANGLE_NAME nil)
  (JR/fdefault this :TITLE_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :TITLE_ANIMATION_NAME nil)
  (JR/fdefault this :TITLE_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :TITLE_RECTANGLE_NAME nil)
  (JR/fdefault this :INSTRUCTION1_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :INSTRUCTION1_ANIMATION_NAME nil)
  (JR/fdefault this :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :INSTRUCTION1_RECTANGLE_NAME nil)
  (JR/fdefault this :INSTRUCTION2_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :INSTRUCTION2_ANIMATION_NAME nil)
  (JR/fdefault this :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :INSTRUCTION2_RECTANGLE_NAME nil)
  (JR/fdefault this :INSTRUCTION1B_IMAGE_ARRAY_NAME nil)
  (JR/fdefault this :INSTRUCTION1B_ANIMATION_NAME nil)
  (JR/fdefault this :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME nil)
  (JR/fdefault this :INSTRUCTION1B_RECTANGLE_NAME nil)
    (JR/fset this :BACKGROUND_IMAGE_ARRAY_NAME "Background_image_array")
    (JR/fset this :BACKGROUND_ANIMATION_NAME "Background_animation")
    (JR/fset this :BACKGROUND_PROCEDURAL_ANIMATION_NAME "Background_procedural_animation")
    (JR/fset this :BACKGROUND_RECTANGLE_NAME "Background_rectangle")
    (JR/fset this :TITLE_IMAGE_ARRAY_NAME "Title_image_array")
    (JR/fset this :TITLE_ANIMATION_NAME "Title_animation")
    (JR/fset this :TITLE_PROCEDURAL_ANIMATION_NAME "Title_procedural_animation")
    (JR/fset this :TITLE_RECTANGLE_NAME "Title_rectangle")
    (JR/fset this :INSTRUCTION1_IMAGE_ARRAY_NAME "Instruction1_image_array")
    (JR/fset this :INSTRUCTION1_ANIMATION_NAME "Instruction1_animation")
    (JR/fset this :INSTRUCTION1_PROCEDURAL_ANIMATION_NAME "Instruction1_procedural_animation")
    (JR/fset this :INSTRUCTION1_RECTANGLE_NAME "Instruction1_rectangle")
    (JR/fset this :INSTRUCTION2_IMAGE_ARRAY_NAME "Instruction2_image_array")
    (JR/fset this :INSTRUCTION2_ANIMATION_NAME "Instruction2_animation")
    (JR/fset this :INSTRUCTION2_PROCEDURAL_ANIMATION_NAME "Instruction2_procedural_animation")
    (JR/fset this :INSTRUCTION2_RECTANGLE_NAME "Instruction2_rectangle")
    (JR/fset this :INSTRUCTION1B_IMAGE_ARRAY_NAME "Instruction1b_image_array")
    (JR/fset this :INSTRUCTION1B_ANIMATION_NAME "Instruction1b_animation")
    (JR/fset this :INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME "Instruction1b_procedural_animation")
    (JR/fset this :INSTRUCTION1B_RECTANGLE_NAME "Instruction1b_rectangle")
  this)

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GD1SpecialAnimationResources/jstatic_instance)))

    
(defn jinit_0 [this]
  (let []
        (SpecialAnimation/jinit_1 this (JR/scall 'AnimationBehavior :jm_getInstance_0)) (jinitfields this))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GD1SpecialAnimationResources)] (jinit_0 o) o))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
