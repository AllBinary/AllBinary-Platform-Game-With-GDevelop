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
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD0SpecialAnimationResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "INVADER1_IMAGE_ARRAY_NAME", jr.JStr("Invader1_image_array"))
    jr.set_field(this, "INVADER1_ANIMATION_NAME", jr.JStr("Invader1_animation"))
    jr.set_field(this, "INVADER1_PROCEDURAL_ANIMATION_NAME", jr.JStr("Invader1_procedural_animation"))
    jr.set_field(this, "INVADER1_RECTANGLE_NAME", jr.JStr("Invader1_rectangle"))
    jr.set_field(this, "INVADER2_IMAGE_ARRAY_NAME", jr.JStr("Invader2_image_array"))
    jr.set_field(this, "INVADER2_ANIMATION_NAME", jr.JStr("Invader2_animation"))
    jr.set_field(this, "INVADER2_PROCEDURAL_ANIMATION_NAME", jr.JStr("Invader2_procedural_animation"))
    jr.set_field(this, "INVADER2_RECTANGLE_NAME", jr.JStr("Invader2_rectangle"))
    jr.set_field(this, "INVADER3_IMAGE_ARRAY_NAME", jr.JStr("Invader3_image_array"))
    jr.set_field(this, "INVADER3_ANIMATION_NAME", jr.JStr("Invader3_animation"))
    jr.set_field(this, "INVADER3_PROCEDURAL_ANIMATION_NAME", jr.JStr("Invader3_procedural_animation"))
    jr.set_field(this, "INVADER3_RECTANGLE_NAME", jr.JStr("Invader3_rectangle"))
    jr.set_field(this, "SHIP_IMAGE_ARRAY_NAME", jr.JStr("Ship_image_array"))
    jr.set_field(this, "SHIP_ANIMATION_NAME", jr.JStr("Ship_animation"))
    jr.set_field(this, "SHIP_PROCEDURAL_ANIMATION_NAME", jr.JStr("Ship_procedural_animation"))
    jr.set_field(this, "SHIP_RECTANGLE_NAME", jr.JStr("Ship_rectangle"))
    jr.set_field(this, "BACKGROUND_IMAGE_ARRAY_NAME", jr.JStr("Background_image_array"))
    jr.set_field(this, "BACKGROUND_ANIMATION_NAME", jr.JStr("Background_animation"))
    jr.set_field(this, "BACKGROUND_PROCEDURAL_ANIMATION_NAME", jr.JStr("Background_procedural_animation"))
    jr.set_field(this, "BACKGROUND_RECTANGLE_NAME", jr.JStr("Background_rectangle"))
    jr.set_field(this, "BULLET_IMAGE_ARRAY_NAME", jr.JStr("Bullet_image_array"))
    jr.set_field(this, "BULLET_ANIMATION_NAME", jr.JStr("Bullet_animation"))
    jr.set_field(this, "BULLET_PROCEDURAL_ANIMATION_NAME", jr.JStr("Bullet_procedural_animation"))
    jr.set_field(this, "BULLET_RECTANGLE_NAME", jr.JStr("Bullet_rectangle"))
    jr.set_field(this, "LEFT_IMAGE_ARRAY_NAME", jr.JStr("Left_image_array"))
    jr.set_field(this, "LEFT_ANIMATION_NAME", jr.JStr("Left_animation"))
    jr.set_field(this, "LEFT_PROCEDURAL_ANIMATION_NAME", jr.JStr("Left_procedural_animation"))
    jr.set_field(this, "LEFT_RECTANGLE_NAME", jr.JStr("Left_rectangle"))
    jr.set_field(this, "RIGHT_IMAGE_ARRAY_NAME", jr.JStr("Right_image_array"))
    jr.set_field(this, "RIGHT_ANIMATION_NAME", jr.JStr("Right_animation"))
    jr.set_field(this, "RIGHT_PROCEDURAL_ANIMATION_NAME", jr.JStr("Right_procedural_animation"))
    jr.set_field(this, "RIGHT_RECTANGLE_NAME", jr.JStr("Right_rectangle"))
    jr.set_field(this, "FIRE_IMAGE_ARRAY_NAME", jr.JStr("Fire_image_array"))
    jr.set_field(this, "FIRE_ANIMATION_NAME", jr.JStr("Fire_animation"))
    jr.set_field(this, "FIRE_PROCEDURAL_ANIMATION_NAME", jr.JStr("Fire_procedural_animation"))
    jr.set_field(this, "FIRE_RECTANGLE_NAME", jr.JStr("Fire_rectangle"))
    jr.set_field(this, "SCORETEXT_IMAGE_ARRAY_NAME", jr.JStr("ScoreTEXT_image_array"))
    jr.set_field(this, "SCORETEXT_ANIMATION_NAME", jr.JStr("ScoreTEXT_animation"))
    jr.set_field(this, "SCORETEXT_PROCEDURAL_ANIMATION_NAME", jr.JStr("ScoreTEXT_procedural_animation"))
    jr.set_field(this, "SCORETEXT_RECTANGLE_NAME", jr.JStr("ScoreTEXT_rectangle"))
    jr.set_field(this, "SCORENUM_IMAGE_ARRAY_NAME", jr.JStr("ScoreNUM_image_array"))
    jr.set_field(this, "SCORENUM_ANIMATION_NAME", jr.JStr("ScoreNUM_animation"))
    jr.set_field(this, "SCORENUM_PROCEDURAL_ANIMATION_NAME", jr.JStr("ScoreNUM_procedural_animation"))
    jr.set_field(this, "SCORENUM_RECTANGLE_NAME", jr.JStr("ScoreNUM_rectangle"))
    jr.set_field(this, "UFO_IMAGE_ARRAY_NAME", jr.JStr("UFO_image_array"))
    jr.set_field(this, "UFO_ANIMATION_NAME", jr.JStr("UFO_animation"))
    jr.set_field(this, "UFO_PROCEDURAL_ANIMATION_NAME", jr.JStr("UFO_procedural_animation"))
    jr.set_field(this, "UFO_RECTANGLE_NAME", jr.JStr("UFO_rectangle"))
    jr.set_field(this, "BOMB_IMAGE_ARRAY_NAME", jr.JStr("Bomb_image_array"))
    jr.set_field(this, "BOMB_ANIMATION_NAME", jr.JStr("Bomb_animation"))
    jr.set_field(this, "BOMB_PROCEDURAL_ANIMATION_NAME", jr.JStr("Bomb_procedural_animation"))
    jr.set_field(this, "BOMB_RECTANGLE_NAME", jr.JStr("Bomb_rectangle"))
    jr.set_field(this, "COUNT_IMAGE_ARRAY_NAME", jr.JStr("Count_image_array"))
    jr.set_field(this, "COUNT_ANIMATION_NAME", jr.JStr("Count_animation"))
    jr.set_field(this, "COUNT_PROCEDURAL_ANIMATION_NAME", jr.JStr("Count_procedural_animation"))
    jr.set_field(this, "COUNT_RECTANGLE_NAME", jr.JStr("Count_rectangle"))
    jr.set_field(this, "BOMBTEXTNUM_IMAGE_ARRAY_NAME", jr.JStr("BombTextNUM_image_array"))
    jr.set_field(this, "BOMBTEXTNUM_ANIMATION_NAME", jr.JStr("BombTextNUM_animation"))
    jr.set_field(this, "BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME", jr.JStr("BombTextNUM_procedural_animation"))
    jr.set_field(this, "BOMBTEXTNUM_RECTANGLE_NAME", jr.JStr("BombTextNUM_rectangle"))
    jr.set_field(this, "BASE_IMAGE_ARRAY_NAME", jr.JStr("Base_image_array"))
    jr.set_field(this, "BASE_ANIMATION_NAME", jr.JStr("Base_animation"))
    jr.set_field(this, "BASE_PROCEDURAL_ANIMATION_NAME", jr.JStr("Base_procedural_animation"))
    jr.set_field(this, "BASE_RECTANGLE_NAME", jr.JStr("Base_rectangle"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationResources", "instance", jr.new("GD0SpecialAnimationResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD0SpecialAnimationResources", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationResources",
        "org.allbinary.game.canvas.GD0SpecialAnimationResources",
        "SpecialAnimation",
        [],
        False,
        [#("INVADER1_IMAGE_ARRAY_NAME", jr.JNull), #("INVADER1_ANIMATION_NAME", jr.JNull), #("INVADER1_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INVADER1_RECTANGLE_NAME", jr.JNull), #("INVADER2_IMAGE_ARRAY_NAME", jr.JNull), #("INVADER2_ANIMATION_NAME", jr.JNull), #("INVADER2_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INVADER2_RECTANGLE_NAME", jr.JNull), #("INVADER3_IMAGE_ARRAY_NAME", jr.JNull), #("INVADER3_ANIMATION_NAME", jr.JNull), #("INVADER3_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INVADER3_RECTANGLE_NAME", jr.JNull), #("SHIP_IMAGE_ARRAY_NAME", jr.JNull), #("SHIP_ANIMATION_NAME", jr.JNull), #("SHIP_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("SHIP_RECTANGLE_NAME", jr.JNull), #("BACKGROUND_IMAGE_ARRAY_NAME", jr.JNull), #("BACKGROUND_ANIMATION_NAME", jr.JNull), #("BACKGROUND_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BACKGROUND_RECTANGLE_NAME", jr.JNull), #("BULLET_IMAGE_ARRAY_NAME", jr.JNull), #("BULLET_ANIMATION_NAME", jr.JNull), #("BULLET_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BULLET_RECTANGLE_NAME", jr.JNull), #("LEFT_IMAGE_ARRAY_NAME", jr.JNull), #("LEFT_ANIMATION_NAME", jr.JNull), #("LEFT_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("LEFT_RECTANGLE_NAME", jr.JNull), #("RIGHT_IMAGE_ARRAY_NAME", jr.JNull), #("RIGHT_ANIMATION_NAME", jr.JNull), #("RIGHT_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("RIGHT_RECTANGLE_NAME", jr.JNull), #("FIRE_IMAGE_ARRAY_NAME", jr.JNull), #("FIRE_ANIMATION_NAME", jr.JNull), #("FIRE_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("FIRE_RECTANGLE_NAME", jr.JNull), #("SCORETEXT_IMAGE_ARRAY_NAME", jr.JNull), #("SCORETEXT_ANIMATION_NAME", jr.JNull), #("SCORETEXT_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("SCORETEXT_RECTANGLE_NAME", jr.JNull), #("SCORENUM_IMAGE_ARRAY_NAME", jr.JNull), #("SCORENUM_ANIMATION_NAME", jr.JNull), #("SCORENUM_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("SCORENUM_RECTANGLE_NAME", jr.JNull), #("UFO_IMAGE_ARRAY_NAME", jr.JNull), #("UFO_ANIMATION_NAME", jr.JNull), #("UFO_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("UFO_RECTANGLE_NAME", jr.JNull), #("BOMB_IMAGE_ARRAY_NAME", jr.JNull), #("BOMB_ANIMATION_NAME", jr.JNull), #("BOMB_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BOMB_RECTANGLE_NAME", jr.JNull), #("COUNT_IMAGE_ARRAY_NAME", jr.JNull), #("COUNT_ANIMATION_NAME", jr.JNull), #("COUNT_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("COUNT_RECTANGLE_NAME", jr.JNull), #("BOMBTEXTNUM_IMAGE_ARRAY_NAME", jr.JNull), #("BOMBTEXTNUM_ANIMATION_NAME", jr.JNull), #("BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BOMBTEXTNUM_RECTANGLE_NAME", jr.JNull), #("BASE_IMAGE_ARRAY_NAME", jr.JNull), #("BASE_ANIMATION_NAME", jr.JNull), #("BASE_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BASE_RECTANGLE_NAME", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "BACKGROUND_IMAGE_ARRAY_NAME", jr.JStr("Background_image_array"))
    jr.set_field(this, "BACKGROUND_ANIMATION_NAME", jr.JStr("Background_animation"))
    jr.set_field(this, "BACKGROUND_PROCEDURAL_ANIMATION_NAME", jr.JStr("Background_procedural_animation"))
    jr.set_field(this, "BACKGROUND_RECTANGLE_NAME", jr.JStr("Background_rectangle"))
    jr.set_field(this, "TITLE_IMAGE_ARRAY_NAME", jr.JStr("Title_image_array"))
    jr.set_field(this, "TITLE_ANIMATION_NAME", jr.JStr("Title_animation"))
    jr.set_field(this, "TITLE_PROCEDURAL_ANIMATION_NAME", jr.JStr("Title_procedural_animation"))
    jr.set_field(this, "TITLE_RECTANGLE_NAME", jr.JStr("Title_rectangle"))
    jr.set_field(this, "INSTRUCTION1_IMAGE_ARRAY_NAME", jr.JStr("Instruction1_image_array"))
    jr.set_field(this, "INSTRUCTION1_ANIMATION_NAME", jr.JStr("Instruction1_animation"))
    jr.set_field(this, "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME", jr.JStr("Instruction1_procedural_animation"))
    jr.set_field(this, "INSTRUCTION1_RECTANGLE_NAME", jr.JStr("Instruction1_rectangle"))
    jr.set_field(this, "INSTRUCTION2_IMAGE_ARRAY_NAME", jr.JStr("Instruction2_image_array"))
    jr.set_field(this, "INSTRUCTION2_ANIMATION_NAME", jr.JStr("Instruction2_animation"))
    jr.set_field(this, "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME", jr.JStr("Instruction2_procedural_animation"))
    jr.set_field(this, "INSTRUCTION2_RECTANGLE_NAME", jr.JStr("Instruction2_rectangle"))
    jr.set_field(this, "INSTRUCTION1B_IMAGE_ARRAY_NAME", jr.JStr("Instruction1b_image_array"))
    jr.set_field(this, "INSTRUCTION1B_ANIMATION_NAME", jr.JStr("Instruction1b_animation"))
    jr.set_field(this, "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME", jr.JStr("Instruction1b_procedural_animation"))
    jr.set_field(this, "INSTRUCTION1B_RECTANGLE_NAME", jr.JStr("Instruction1b_rectangle"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationResources", "instance", jr.new("GD1SpecialAnimationResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD1SpecialAnimationResources", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD1SpecialAnimationResources",
        "org.allbinary.game.canvas.GD1SpecialAnimationResources",
        "SpecialAnimation",
        [],
        False,
        [#("BACKGROUND_IMAGE_ARRAY_NAME", jr.JNull), #("BACKGROUND_ANIMATION_NAME", jr.JNull), #("BACKGROUND_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BACKGROUND_RECTANGLE_NAME", jr.JNull), #("TITLE_IMAGE_ARRAY_NAME", jr.JNull), #("TITLE_ANIMATION_NAME", jr.JNull), #("TITLE_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("TITLE_RECTANGLE_NAME", jr.JNull), #("INSTRUCTION1_IMAGE_ARRAY_NAME", jr.JNull), #("INSTRUCTION1_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1_RECTANGLE_NAME", jr.JNull), #("INSTRUCTION2_IMAGE_ARRAY_NAME", jr.JNull), #("INSTRUCTION2_ANIMATION_NAME", jr.JNull), #("INSTRUCTION2_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INSTRUCTION2_RECTANGLE_NAME", jr.JNull), #("INSTRUCTION1B_IMAGE_ARRAY_NAME", jr.JNull), #("INSTRUCTION1B_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1B_RECTANGLE_NAME", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
