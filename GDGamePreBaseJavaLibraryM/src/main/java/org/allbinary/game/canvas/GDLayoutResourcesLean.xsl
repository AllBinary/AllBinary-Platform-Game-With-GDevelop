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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationResources

def jfields (this : JV) : JM JV := do
    JR.setField this "INVADER1_IMAGE_ARRAY_NAME" (JV.str "Invader1_image_array")
    JR.setField this "INVADER1_ANIMATION_NAME" (JV.str "Invader1_animation")
    JR.setField this "INVADER1_PROCEDURAL_ANIMATION_NAME" (JV.str "Invader1_procedural_animation")
    JR.setField this "INVADER1_RECTANGLE_NAME" (JV.str "Invader1_rectangle")
    JR.setField this "INVADER2_IMAGE_ARRAY_NAME" (JV.str "Invader2_image_array")
    JR.setField this "INVADER2_ANIMATION_NAME" (JV.str "Invader2_animation")
    JR.setField this "INVADER2_PROCEDURAL_ANIMATION_NAME" (JV.str "Invader2_procedural_animation")
    JR.setField this "INVADER2_RECTANGLE_NAME" (JV.str "Invader2_rectangle")
    JR.setField this "INVADER3_IMAGE_ARRAY_NAME" (JV.str "Invader3_image_array")
    JR.setField this "INVADER3_ANIMATION_NAME" (JV.str "Invader3_animation")
    JR.setField this "INVADER3_PROCEDURAL_ANIMATION_NAME" (JV.str "Invader3_procedural_animation")
    JR.setField this "INVADER3_RECTANGLE_NAME" (JV.str "Invader3_rectangle")
    JR.setField this "SHIP_IMAGE_ARRAY_NAME" (JV.str "Ship_image_array")
    JR.setField this "SHIP_ANIMATION_NAME" (JV.str "Ship_animation")
    JR.setField this "SHIP_PROCEDURAL_ANIMATION_NAME" (JV.str "Ship_procedural_animation")
    JR.setField this "SHIP_RECTANGLE_NAME" (JV.str "Ship_rectangle")
    JR.setField this "BACKGROUND_IMAGE_ARRAY_NAME" (JV.str "Background_image_array")
    JR.setField this "BACKGROUND_ANIMATION_NAME" (JV.str "Background_animation")
    JR.setField this "BACKGROUND_PROCEDURAL_ANIMATION_NAME" (JV.str "Background_procedural_animation")
    JR.setField this "BACKGROUND_RECTANGLE_NAME" (JV.str "Background_rectangle")
    JR.setField this "BULLET_IMAGE_ARRAY_NAME" (JV.str "Bullet_image_array")
    JR.setField this "BULLET_ANIMATION_NAME" (JV.str "Bullet_animation")
    JR.setField this "BULLET_PROCEDURAL_ANIMATION_NAME" (JV.str "Bullet_procedural_animation")
    JR.setField this "BULLET_RECTANGLE_NAME" (JV.str "Bullet_rectangle")
    JR.setField this "LEFT_IMAGE_ARRAY_NAME" (JV.str "Left_image_array")
    JR.setField this "LEFT_ANIMATION_NAME" (JV.str "Left_animation")
    JR.setField this "LEFT_PROCEDURAL_ANIMATION_NAME" (JV.str "Left_procedural_animation")
    JR.setField this "LEFT_RECTANGLE_NAME" (JV.str "Left_rectangle")
    JR.setField this "RIGHT_IMAGE_ARRAY_NAME" (JV.str "Right_image_array")
    JR.setField this "RIGHT_ANIMATION_NAME" (JV.str "Right_animation")
    JR.setField this "RIGHT_PROCEDURAL_ANIMATION_NAME" (JV.str "Right_procedural_animation")
    JR.setField this "RIGHT_RECTANGLE_NAME" (JV.str "Right_rectangle")
    JR.setField this "FIRE_IMAGE_ARRAY_NAME" (JV.str "Fire_image_array")
    JR.setField this "FIRE_ANIMATION_NAME" (JV.str "Fire_animation")
    JR.setField this "FIRE_PROCEDURAL_ANIMATION_NAME" (JV.str "Fire_procedural_animation")
    JR.setField this "FIRE_RECTANGLE_NAME" (JV.str "Fire_rectangle")
    JR.setField this "SCORETEXT_IMAGE_ARRAY_NAME" (JV.str "ScoreTEXT_image_array")
    JR.setField this "SCORETEXT_ANIMATION_NAME" (JV.str "ScoreTEXT_animation")
    JR.setField this "SCORETEXT_PROCEDURAL_ANIMATION_NAME" (JV.str "ScoreTEXT_procedural_animation")
    JR.setField this "SCORETEXT_RECTANGLE_NAME" (JV.str "ScoreTEXT_rectangle")
    JR.setField this "SCORENUM_IMAGE_ARRAY_NAME" (JV.str "ScoreNUM_image_array")
    JR.setField this "SCORENUM_ANIMATION_NAME" (JV.str "ScoreNUM_animation")
    JR.setField this "SCORENUM_PROCEDURAL_ANIMATION_NAME" (JV.str "ScoreNUM_procedural_animation")
    JR.setField this "SCORENUM_RECTANGLE_NAME" (JV.str "ScoreNUM_rectangle")
    JR.setField this "UFO_IMAGE_ARRAY_NAME" (JV.str "UFO_image_array")
    JR.setField this "UFO_ANIMATION_NAME" (JV.str "UFO_animation")
    JR.setField this "UFO_PROCEDURAL_ANIMATION_NAME" (JV.str "UFO_procedural_animation")
    JR.setField this "UFO_RECTANGLE_NAME" (JV.str "UFO_rectangle")
    JR.setField this "BOMB_IMAGE_ARRAY_NAME" (JV.str "Bomb_image_array")
    JR.setField this "BOMB_ANIMATION_NAME" (JV.str "Bomb_animation")
    JR.setField this "BOMB_PROCEDURAL_ANIMATION_NAME" (JV.str "Bomb_procedural_animation")
    JR.setField this "BOMB_RECTANGLE_NAME" (JV.str "Bomb_rectangle")
    JR.setField this "COUNT_IMAGE_ARRAY_NAME" (JV.str "Count_image_array")
    JR.setField this "COUNT_ANIMATION_NAME" (JV.str "Count_animation")
    JR.setField this "COUNT_PROCEDURAL_ANIMATION_NAME" (JV.str "Count_procedural_animation")
    JR.setField this "COUNT_RECTANGLE_NAME" (JV.str "Count_rectangle")
    JR.setField this "BOMBTEXTNUM_IMAGE_ARRAY_NAME" (JV.str "BombTextNUM_image_array")
    JR.setField this "BOMBTEXTNUM_ANIMATION_NAME" (JV.str "BombTextNUM_animation")
    JR.setField this "BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME" (JV.str "BombTextNUM_procedural_animation")
    JR.setField this "BOMBTEXTNUM_RECTANGLE_NAME" (JV.str "BombTextNUM_rectangle")
    JR.setField this "BASE_IMAGE_ARRAY_NAME" (JV.str "Base_image_array")
    JR.setField this "BASE_ANIMATION_NAME" (JV.str "Base_animation")
    JR.setField this "BASE_PROCEDURAL_ANIMATION_NAME" (JV.str "Base_procedural_animation")
    JR.setField this "BASE_RECTANGLE_NAME" (JV.str "Base_rectangle")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationResources" "instance" (&lt;- JR.new "GD0SpecialAnimationResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0SpecialAnimationResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationResources",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("INVADER1_IMAGE_ARRAY_NAME", JV.null), ("INVADER1_ANIMATION_NAME", JV.null), ("INVADER1_PROCEDURAL_ANIMATION_NAME", JV.null), ("INVADER1_RECTANGLE_NAME", JV.null), ("INVADER2_IMAGE_ARRAY_NAME", JV.null), ("INVADER2_ANIMATION_NAME", JV.null), ("INVADER2_PROCEDURAL_ANIMATION_NAME", JV.null), ("INVADER2_RECTANGLE_NAME", JV.null), ("INVADER3_IMAGE_ARRAY_NAME", JV.null), ("INVADER3_ANIMATION_NAME", JV.null), ("INVADER3_PROCEDURAL_ANIMATION_NAME", JV.null), ("INVADER3_RECTANGLE_NAME", JV.null), ("SHIP_IMAGE_ARRAY_NAME", JV.null), ("SHIP_ANIMATION_NAME", JV.null), ("SHIP_PROCEDURAL_ANIMATION_NAME", JV.null), ("SHIP_RECTANGLE_NAME", JV.null), ("BACKGROUND_IMAGE_ARRAY_NAME", JV.null), ("BACKGROUND_ANIMATION_NAME", JV.null), ("BACKGROUND_PROCEDURAL_ANIMATION_NAME", JV.null), ("BACKGROUND_RECTANGLE_NAME", JV.null), ("BULLET_IMAGE_ARRAY_NAME", JV.null), ("BULLET_ANIMATION_NAME", JV.null), ("BULLET_PROCEDURAL_ANIMATION_NAME", JV.null), ("BULLET_RECTANGLE_NAME", JV.null), ("LEFT_IMAGE_ARRAY_NAME", JV.null), ("LEFT_ANIMATION_NAME", JV.null), ("LEFT_PROCEDURAL_ANIMATION_NAME", JV.null), ("LEFT_RECTANGLE_NAME", JV.null), ("RIGHT_IMAGE_ARRAY_NAME", JV.null), ("RIGHT_ANIMATION_NAME", JV.null), ("RIGHT_PROCEDURAL_ANIMATION_NAME", JV.null), ("RIGHT_RECTANGLE_NAME", JV.null), ("FIRE_IMAGE_ARRAY_NAME", JV.null), ("FIRE_ANIMATION_NAME", JV.null), ("FIRE_PROCEDURAL_ANIMATION_NAME", JV.null), ("FIRE_RECTANGLE_NAME", JV.null), ("SCORETEXT_IMAGE_ARRAY_NAME", JV.null), ("SCORETEXT_ANIMATION_NAME", JV.null), ("SCORETEXT_PROCEDURAL_ANIMATION_NAME", JV.null), ("SCORETEXT_RECTANGLE_NAME", JV.null), ("SCORENUM_IMAGE_ARRAY_NAME", JV.null), ("SCORENUM_ANIMATION_NAME", JV.null), ("SCORENUM_PROCEDURAL_ANIMATION_NAME", JV.null), ("SCORENUM_RECTANGLE_NAME", JV.null), ("UFO_IMAGE_ARRAY_NAME", JV.null), ("UFO_ANIMATION_NAME", JV.null), ("UFO_PROCEDURAL_ANIMATION_NAME", JV.null), ("UFO_RECTANGLE_NAME", JV.null), ("BOMB_IMAGE_ARRAY_NAME", JV.null), ("BOMB_ANIMATION_NAME", JV.null), ("BOMB_PROCEDURAL_ANIMATION_NAME", JV.null), ("BOMB_RECTANGLE_NAME", JV.null), ("COUNT_IMAGE_ARRAY_NAME", JV.null), ("COUNT_ANIMATION_NAME", JV.null), ("COUNT_PROCEDURAL_ANIMATION_NAME", JV.null), ("COUNT_RECTANGLE_NAME", JV.null), ("BOMBTEXTNUM_IMAGE_ARRAY_NAME", JV.null), ("BOMBTEXTNUM_ANIMATION_NAME", JV.null), ("BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME", JV.null), ("BOMBTEXTNUM_RECTANGLE_NAME", JV.null), ("BASE_IMAGE_ARRAY_NAME", JV.null), ("BASE_ANIMATION_NAME", JV.null), ("BASE_PROCEDURAL_ANIMATION_NAME", JV.null), ("BASE_RECTANGLE_NAME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationResources


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationResources

def jfields (this : JV) : JM JV := do
    JR.setField this "BACKGROUND_IMAGE_ARRAY_NAME" (JV.str "Background_image_array")
    JR.setField this "BACKGROUND_ANIMATION_NAME" (JV.str "Background_animation")
    JR.setField this "BACKGROUND_PROCEDURAL_ANIMATION_NAME" (JV.str "Background_procedural_animation")
    JR.setField this "BACKGROUND_RECTANGLE_NAME" (JV.str "Background_rectangle")
    JR.setField this "TITLE_IMAGE_ARRAY_NAME" (JV.str "Title_image_array")
    JR.setField this "TITLE_ANIMATION_NAME" (JV.str "Title_animation")
    JR.setField this "TITLE_PROCEDURAL_ANIMATION_NAME" (JV.str "Title_procedural_animation")
    JR.setField this "TITLE_RECTANGLE_NAME" (JV.str "Title_rectangle")
    JR.setField this "INSTRUCTION1_IMAGE_ARRAY_NAME" (JV.str "Instruction1_image_array")
    JR.setField this "INSTRUCTION1_ANIMATION_NAME" (JV.str "Instruction1_animation")
    JR.setField this "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME" (JV.str "Instruction1_procedural_animation")
    JR.setField this "INSTRUCTION1_RECTANGLE_NAME" (JV.str "Instruction1_rectangle")
    JR.setField this "INSTRUCTION2_IMAGE_ARRAY_NAME" (JV.str "Instruction2_image_array")
    JR.setField this "INSTRUCTION2_ANIMATION_NAME" (JV.str "Instruction2_animation")
    JR.setField this "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME" (JV.str "Instruction2_procedural_animation")
    JR.setField this "INSTRUCTION2_RECTANGLE_NAME" (JV.str "Instruction2_rectangle")
    JR.setField this "INSTRUCTION1B_IMAGE_ARRAY_NAME" (JV.str "Instruction1b_image_array")
    JR.setField this "INSTRUCTION1B_ANIMATION_NAME" (JV.str "Instruction1b_animation")
    JR.setField this "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME" (JV.str "Instruction1b_procedural_animation")
    JR.setField this "INSTRUCTION1B_RECTANGLE_NAME" (JV.str "Instruction1b_rectangle")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationResources" "instance" (&lt;- JR.new "GD1SpecialAnimationResources" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1SpecialAnimationResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationResources",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("BACKGROUND_IMAGE_ARRAY_NAME", JV.null), ("BACKGROUND_ANIMATION_NAME", JV.null), ("BACKGROUND_PROCEDURAL_ANIMATION_NAME", JV.null), ("BACKGROUND_RECTANGLE_NAME", JV.null), ("TITLE_IMAGE_ARRAY_NAME", JV.null), ("TITLE_ANIMATION_NAME", JV.null), ("TITLE_PROCEDURAL_ANIMATION_NAME", JV.null), ("TITLE_RECTANGLE_NAME", JV.null), ("INSTRUCTION1_IMAGE_ARRAY_NAME", JV.null), ("INSTRUCTION1_ANIMATION_NAME", JV.null), ("INSTRUCTION1_PROCEDURAL_ANIMATION_NAME", JV.null), ("INSTRUCTION1_RECTANGLE_NAME", JV.null), ("INSTRUCTION2_IMAGE_ARRAY_NAME", JV.null), ("INSTRUCTION2_ANIMATION_NAME", JV.null), ("INSTRUCTION2_PROCEDURAL_ANIMATION_NAME", JV.null), ("INSTRUCTION2_RECTANGLE_NAME", JV.null), ("INSTRUCTION1B_IMAGE_ARRAY_NAME", JV.null), ("INSTRUCTION1B_ANIMATION_NAME", JV.null), ("INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME", JV.null), ("INSTRUCTION1B_RECTANGLE_NAME", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationResources


</xsl:text>
</xsl:template>
</xsl:stylesheet>
