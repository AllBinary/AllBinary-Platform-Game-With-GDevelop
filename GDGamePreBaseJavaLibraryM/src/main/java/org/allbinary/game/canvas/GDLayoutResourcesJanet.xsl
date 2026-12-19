<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>#instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)

#Layout name=Phase1
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" :f_INVADER1_IMAGE_ARRAY_NAME nil :f_INVADER1_ANIMATION_NAME nil :f_INVADER1_PROCEDURAL_ANIMATION_NAME nil :f_INVADER1_RECTANGLE_NAME nil :f_INVADER2_IMAGE_ARRAY_NAME nil :f_INVADER2_ANIMATION_NAME nil :f_INVADER2_PROCEDURAL_ANIMATION_NAME nil :f_INVADER2_RECTANGLE_NAME nil :f_INVADER3_IMAGE_ARRAY_NAME nil :f_INVADER3_ANIMATION_NAME nil :f_INVADER3_PROCEDURAL_ANIMATION_NAME nil :f_INVADER3_RECTANGLE_NAME nil :f_SHIP_IMAGE_ARRAY_NAME nil :f_SHIP_ANIMATION_NAME nil :f_SHIP_PROCEDURAL_ANIMATION_NAME nil :f_SHIP_RECTANGLE_NAME nil :f_BACKGROUND_IMAGE_ARRAY_NAME nil :f_BACKGROUND_ANIMATION_NAME nil :f_BACKGROUND_PROCEDURAL_ANIMATION_NAME nil :f_BACKGROUND_RECTANGLE_NAME nil :f_BULLET_IMAGE_ARRAY_NAME nil :f_BULLET_ANIMATION_NAME nil :f_BULLET_PROCEDURAL_ANIMATION_NAME nil :f_BULLET_RECTANGLE_NAME nil :f_LEFT_IMAGE_ARRAY_NAME nil :f_LEFT_ANIMATION_NAME nil :f_LEFT_PROCEDURAL_ANIMATION_NAME nil :f_LEFT_RECTANGLE_NAME nil :f_RIGHT_IMAGE_ARRAY_NAME nil :f_RIGHT_ANIMATION_NAME nil :f_RIGHT_PROCEDURAL_ANIMATION_NAME nil :f_RIGHT_RECTANGLE_NAME nil :f_FIRE_IMAGE_ARRAY_NAME nil :f_FIRE_ANIMATION_NAME nil :f_FIRE_PROCEDURAL_ANIMATION_NAME nil :f_FIRE_RECTANGLE_NAME nil :f_SCORETEXT_IMAGE_ARRAY_NAME nil :f_SCORETEXT_ANIMATION_NAME nil :f_SCORETEXT_PROCEDURAL_ANIMATION_NAME nil :f_SCORETEXT_RECTANGLE_NAME nil :f_SCORENUM_IMAGE_ARRAY_NAME nil :f_SCORENUM_ANIMATION_NAME nil :f_SCORENUM_PROCEDURAL_ANIMATION_NAME nil :f_SCORENUM_RECTANGLE_NAME nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME nil :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME nil :f_BOMB_IMAGE_ARRAY_NAME nil :f_BOMB_ANIMATION_NAME nil :f_BOMB_PROCEDURAL_ANIMATION_NAME nil :f_BOMB_RECTANGLE_NAME nil :f_COUNT_IMAGE_ARRAY_NAME nil :f_COUNT_ANIMATION_NAME nil :f_COUNT_PROCEDURAL_ANIMATION_NAME nil :f_COUNT_RECTANGLE_NAME nil :f_BOMBTEXTNUM_IMAGE_ARRAY_NAME nil :f_BOMBTEXTNUM_ANIMATION_NAME nil :f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME nil :f_BOMBTEXTNUM_RECTANGLE_NAME nil :f_BASE_IMAGE_ARRAY_NAME nil :f_BASE_ANIMATION_NAME nil :f_BASE_PROCEDURAL_ANIMATION_NAME nil :f_BASE_RECTANGLE_NAME nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_INVADER1_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array")
    (put this :f_INVADER1_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation")
    (put this :f_INVADER1_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation")
    (put this :f_INVADER1_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle")
    (put this :f_INVADER2_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array")
    (put this :f_INVADER2_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation")
    (put this :f_INVADER2_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation")
    (put this :f_INVADER2_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle")
    (put this :f_INVADER3_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array")
    (put this :f_INVADER3_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation")
    (put this :f_INVADER3_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation")
    (put this :f_INVADER3_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle")
    (put this :f_SHIP_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array")
    (put this :f_SHIP_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation")
    (put this :f_SHIP_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation")
    (put this :f_SHIP_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle")
    (put this :f_BACKGROUND_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array")
    (put this :f_BACKGROUND_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation")
    (put this :f_BACKGROUND_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation")
    (put this :f_BACKGROUND_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle")
    (put this :f_BULLET_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array")
    (put this :f_BULLET_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation")
    (put this :f_BULLET_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation")
    (put this :f_BULLET_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle")
    (put this :f_LEFT_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array")
    (put this :f_LEFT_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation")
    (put this :f_LEFT_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation")
    (put this :f_LEFT_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle")
    (put this :f_RIGHT_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array")
    (put this :f_RIGHT_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation")
    (put this :f_RIGHT_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation")
    (put this :f_RIGHT_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle")
    (put this :f_FIRE_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array")
    (put this :f_FIRE_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation")
    (put this :f_FIRE_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation")
    (put this :f_FIRE_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle")
    (put this :f_SCORETEXT_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array")
    (put this :f_SCORETEXT_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation")
    (put this :f_SCORETEXT_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation")
    (put this :f_SCORETEXT_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle")
    (put this :f_SCORENUM_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array")
    (put this :f_SCORENUM_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation")
    (put this :f_SCORENUM_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation")
    (put this :f_SCORENUM_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle")
    (put this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array")
    (put this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation")
    (put this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation")
    (put this :f_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle")
    (put this :f_BOMB_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array")
    (put this :f_BOMB_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation")
    (put this :f_BOMB_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation")
    (put this :f_BOMB_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle")
    (put this :f_COUNT_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array")
    (put this :f_COUNT_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation")
    (put this :f_COUNT_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation")
    (put this :f_COUNT_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle")
    (put this :f_BOMBTEXTNUM_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array")
    (put this :f_BOMBTEXTNUM_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation")
    (put this :f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation")
    (put this :f_BOMBTEXTNUM_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle")
    (put this :f_BASE_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array")
    (put this :f_BASE_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation")
    (put this :f_BASE_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation")
    (put this :f_BASE_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle")
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" :java-interfaces [] } SpecialAnimation/jproto))


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>#instancesAsString=,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name12"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)

#Layout name=</xsl:text><xsl:value-of select="$name11"/><xsl:text>
# Java class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" :jname "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" :f_BACKGROUND_IMAGE_ARRAY_NAME nil :f_BACKGROUND_ANIMATION_NAME nil :f_BACKGROUND_PROCEDURAL_ANIMATION_NAME nil :f_BACKGROUND_RECTANGLE_NAME nil :f_TITLE_IMAGE_ARRAY_NAME nil :f_TITLE_ANIMATION_NAME nil :f_TITLE_PROCEDURAL_ANIMATION_NAME nil :f_TITLE_RECTANGLE_NAME nil :f_INSTRUCTION1_IMAGE_ARRAY_NAME nil :f_INSTRUCTION1_ANIMATION_NAME nil :f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME nil :f_INSTRUCTION1_RECTANGLE_NAME nil :f_INSTRUCTION2_IMAGE_ARRAY_NAME nil :f_INSTRUCTION2_ANIMATION_NAME nil :f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME nil :f_INSTRUCTION2_RECTANGLE_NAME nil :f_INSTRUCTION1B_IMAGE_ARRAY_NAME nil :f_INSTRUCTION1B_ANIMATION_NAME nil :f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME nil :f_INSTRUCTION1B_RECTANGLE_NAME nil} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    (put this :f_BACKGROUND_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array")
    (put this :f_BACKGROUND_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation")
    (put this :f_BACKGROUND_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation")
    (put this :f_BACKGROUND_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle")
    (put this :f_TITLE_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array")
    (put this :f_TITLE_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation")
    (put this :f_TITLE_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation")
    (put this :f_TITLE_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle")
    (put this :f_INSTRUCTION1_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array")
    (put this :f_INSTRUCTION1_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation")
    (put this :f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation")
    (put this :f_INSTRUCTION1_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle")
    (put this :f_INSTRUCTION2_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array")
    (put this :f_INSTRUCTION2_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation")
    (put this :f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation")
    (put this :f_INSTRUCTION2_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle")
    (put this :f_INSTRUCTION1B_IMAGE_ARRAY_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array")
    (put this :f_INSTRUCTION1B_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation")
    (put this :f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation")
    (put this :f_INSTRUCTION1B_RECTANGLE_NAME "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle")
    this))

(set jproto (table/setproto @{:java-type "GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources" :java-interfaces [] } SpecialAnimation/jproto))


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
