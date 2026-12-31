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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationResources* = POINTER TO RECORD (SpecialAnimation)
    f_INVADER1_IMAGE_ARRAY_NAME*: Object
    f_INVADER1_ANIMATION_NAME*: Object
    f_INVADER1_PROCEDURAL_ANIMATION_NAME*: Object
    f_INVADER1_RECTANGLE_NAME*: Object
    f_INVADER2_IMAGE_ARRAY_NAME*: Object
    f_INVADER2_ANIMATION_NAME*: Object
    f_INVADER2_PROCEDURAL_ANIMATION_NAME*: Object
    f_INVADER2_RECTANGLE_NAME*: Object
    f_INVADER3_IMAGE_ARRAY_NAME*: Object
    f_INVADER3_ANIMATION_NAME*: Object
    f_INVADER3_PROCEDURAL_ANIMATION_NAME*: Object
    f_INVADER3_RECTANGLE_NAME*: Object
    f_SHIP_IMAGE_ARRAY_NAME*: Object
    f_SHIP_ANIMATION_NAME*: Object
    f_SHIP_PROCEDURAL_ANIMATION_NAME*: Object
    f_SHIP_RECTANGLE_NAME*: Object
    f_BACKGROUND_IMAGE_ARRAY_NAME*: Object
    f_BACKGROUND_ANIMATION_NAME*: Object
    f_BACKGROUND_PROCEDURAL_ANIMATION_NAME*: Object
    f_BACKGROUND_RECTANGLE_NAME*: Object
    f_BULLET_IMAGE_ARRAY_NAME*: Object
    f_BULLET_ANIMATION_NAME*: Object
    f_BULLET_PROCEDURAL_ANIMATION_NAME*: Object
    f_BULLET_RECTANGLE_NAME*: Object
    f_LEFT_IMAGE_ARRAY_NAME*: Object
    f_LEFT_ANIMATION_NAME*: Object
    f_LEFT_PROCEDURAL_ANIMATION_NAME*: Object
    f_LEFT_RECTANGLE_NAME*: Object
    f_RIGHT_IMAGE_ARRAY_NAME*: Object
    f_RIGHT_ANIMATION_NAME*: Object
    f_RIGHT_PROCEDURAL_ANIMATION_NAME*: Object
    f_RIGHT_RECTANGLE_NAME*: Object
    f_FIRE_IMAGE_ARRAY_NAME*: Object
    f_FIRE_ANIMATION_NAME*: Object
    f_FIRE_PROCEDURAL_ANIMATION_NAME*: Object
    f_FIRE_RECTANGLE_NAME*: Object
    f_SCORETEXT_IMAGE_ARRAY_NAME*: Object
    f_SCORETEXT_ANIMATION_NAME*: Object
    f_SCORETEXT_PROCEDURAL_ANIMATION_NAME*: Object
    f_SCORETEXT_RECTANGLE_NAME*: Object
    f_SCORENUM_IMAGE_ARRAY_NAME*: Object
    f_SCORENUM_ANIMATION_NAME*: Object
    f_SCORENUM_PROCEDURAL_ANIMATION_NAME*: Object
    f_SCORENUM_RECTANGLE_NAME*: Object
    f_UFO_IMAGE_ARRAY_NAME*: Object
    f_UFO_ANIMATION_NAME*: Object
    f_UFO_PROCEDURAL_ANIMATION_NAME*: Object
    f_UFO_RECTANGLE_NAME*: Object
    f_BOMB_IMAGE_ARRAY_NAME*: Object
    f_BOMB_ANIMATION_NAME*: Object
    f_BOMB_PROCEDURAL_ANIMATION_NAME*: Object
    f_BOMB_RECTANGLE_NAME*: Object
    f_COUNT_IMAGE_ARRAY_NAME*: Object
    f_COUNT_ANIMATION_NAME*: Object
    f_COUNT_PROCEDURAL_ANIMATION_NAME*: Object
    f_COUNT_RECTANGLE_NAME*: Object
    f_BOMBTEXTNUM_IMAGE_ARRAY_NAME*: Object
    f_BOMBTEXTNUM_ANIMATION_NAME*: Object
    f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME*: Object
    f_BOMBTEXTNUM_RECTANGLE_NAME*: Object
    f_BASE_IMAGE_ARRAY_NAME*: Object
    f_BASE_ANIMATION_NAME*: Object
    f_BASE_PROCEDURAL_ANIMATION_NAME*: Object
    f_BASE_RECTANGLE_NAME*: Object
  END
VAR
  GD0SpecialAnimationResources__sinit: BOOLEAN
  GD0SpecialAnimationResources__sv_instance*: Object
PROCEDURE GD0SpecialAnimationResources__sget_instance*(): Object; BEGIN GD0SpecialAnimationResources__clinit(); RETURN GD0SpecialAnimationResources__sv_instance END GD0SpecialAnimationResources__sget_instance;
PROCEDURE GD0SpecialAnimationResources__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationResources__clinit(); GD0SpecialAnimationResources__sv_instance := v; RETURN v END GD0SpecialAnimationResources__sset_instance;
PROCEDURE GD0SpecialAnimationResources__clinit*();
BEGIN
    IF GD0SpecialAnimationResources__sinit THEN RETURN END
    GD0SpecialAnimationResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationResources__sv_instance := GD0SpecialAnimationResources__new_0__h()
END GD0SpecialAnimationResources__clinit;
PROCEDURE GD0SpecialAnimationResources__initFields*(this: GD0SpecialAnimationResources);
BEGIN
    this.f_INVADER1_IMAGE_ARRAY_NAME := jr_str("Invader1_image_array")
    this.f_INVADER1_ANIMATION_NAME := jr_str("Invader1_animation")
    this.f_INVADER1_PROCEDURAL_ANIMATION_NAME := jr_str("Invader1_procedural_animation")
    this.f_INVADER1_RECTANGLE_NAME := jr_str("Invader1_rectangle")
    this.f_INVADER2_IMAGE_ARRAY_NAME := jr_str("Invader2_image_array")
    this.f_INVADER2_ANIMATION_NAME := jr_str("Invader2_animation")
    this.f_INVADER2_PROCEDURAL_ANIMATION_NAME := jr_str("Invader2_procedural_animation")
    this.f_INVADER2_RECTANGLE_NAME := jr_str("Invader2_rectangle")
    this.f_INVADER3_IMAGE_ARRAY_NAME := jr_str("Invader3_image_array")
    this.f_INVADER3_ANIMATION_NAME := jr_str("Invader3_animation")
    this.f_INVADER3_PROCEDURAL_ANIMATION_NAME := jr_str("Invader3_procedural_animation")
    this.f_INVADER3_RECTANGLE_NAME := jr_str("Invader3_rectangle")
    this.f_SHIP_IMAGE_ARRAY_NAME := jr_str("Ship_image_array")
    this.f_SHIP_ANIMATION_NAME := jr_str("Ship_animation")
    this.f_SHIP_PROCEDURAL_ANIMATION_NAME := jr_str("Ship_procedural_animation")
    this.f_SHIP_RECTANGLE_NAME := jr_str("Ship_rectangle")
    this.f_BACKGROUND_IMAGE_ARRAY_NAME := jr_str("Background_image_array")
    this.f_BACKGROUND_ANIMATION_NAME := jr_str("Background_animation")
    this.f_BACKGROUND_PROCEDURAL_ANIMATION_NAME := jr_str("Background_procedural_animation")
    this.f_BACKGROUND_RECTANGLE_NAME := jr_str("Background_rectangle")
    this.f_BULLET_IMAGE_ARRAY_NAME := jr_str("Bullet_image_array")
    this.f_BULLET_ANIMATION_NAME := jr_str("Bullet_animation")
    this.f_BULLET_PROCEDURAL_ANIMATION_NAME := jr_str("Bullet_procedural_animation")
    this.f_BULLET_RECTANGLE_NAME := jr_str("Bullet_rectangle")
    this.f_LEFT_IMAGE_ARRAY_NAME := jr_str("Left_image_array")
    this.f_LEFT_ANIMATION_NAME := jr_str("Left_animation")
    this.f_LEFT_PROCEDURAL_ANIMATION_NAME := jr_str("Left_procedural_animation")
    this.f_LEFT_RECTANGLE_NAME := jr_str("Left_rectangle")
    this.f_RIGHT_IMAGE_ARRAY_NAME := jr_str("Right_image_array")
    this.f_RIGHT_ANIMATION_NAME := jr_str("Right_animation")
    this.f_RIGHT_PROCEDURAL_ANIMATION_NAME := jr_str("Right_procedural_animation")
    this.f_RIGHT_RECTANGLE_NAME := jr_str("Right_rectangle")
    this.f_FIRE_IMAGE_ARRAY_NAME := jr_str("Fire_image_array")
    this.f_FIRE_ANIMATION_NAME := jr_str("Fire_animation")
    this.f_FIRE_PROCEDURAL_ANIMATION_NAME := jr_str("Fire_procedural_animation")
    this.f_FIRE_RECTANGLE_NAME := jr_str("Fire_rectangle")
    this.f_SCORETEXT_IMAGE_ARRAY_NAME := jr_str("ScoreTEXT_image_array")
    this.f_SCORETEXT_ANIMATION_NAME := jr_str("ScoreTEXT_animation")
    this.f_SCORETEXT_PROCEDURAL_ANIMATION_NAME := jr_str("ScoreTEXT_procedural_animation")
    this.f_SCORETEXT_RECTANGLE_NAME := jr_str("ScoreTEXT_rectangle")
    this.f_SCORENUM_IMAGE_ARRAY_NAME := jr_str("ScoreNUM_image_array")
    this.f_SCORENUM_ANIMATION_NAME := jr_str("ScoreNUM_animation")
    this.f_SCORENUM_PROCEDURAL_ANIMATION_NAME := jr_str("ScoreNUM_procedural_animation")
    this.f_SCORENUM_RECTANGLE_NAME := jr_str("ScoreNUM_rectangle")
    this.f_UFO_IMAGE_ARRAY_NAME := jr_str("UFO_image_array")
    this.f_UFO_ANIMATION_NAME := jr_str("UFO_animation")
    this.f_UFO_PROCEDURAL_ANIMATION_NAME := jr_str("UFO_procedural_animation")
    this.f_UFO_RECTANGLE_NAME := jr_str("UFO_rectangle")
    this.f_BOMB_IMAGE_ARRAY_NAME := jr_str("Bomb_image_array")
    this.f_BOMB_ANIMATION_NAME := jr_str("Bomb_animation")
    this.f_BOMB_PROCEDURAL_ANIMATION_NAME := jr_str("Bomb_procedural_animation")
    this.f_BOMB_RECTANGLE_NAME := jr_str("Bomb_rectangle")
    this.f_COUNT_IMAGE_ARRAY_NAME := jr_str("Count_image_array")
    this.f_COUNT_ANIMATION_NAME := jr_str("Count_animation")
    this.f_COUNT_PROCEDURAL_ANIMATION_NAME := jr_str("Count_procedural_animation")
    this.f_COUNT_RECTANGLE_NAME := jr_str("Count_rectangle")
    this.f_BOMBTEXTNUM_IMAGE_ARRAY_NAME := jr_str("BombTextNUM_image_array")
    this.f_BOMBTEXTNUM_ANIMATION_NAME := jr_str("BombTextNUM_animation")
    this.f_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME := jr_str("BombTextNUM_procedural_animation")
    this.f_BOMBTEXTNUM_RECTANGLE_NAME := jr_str("BombTextNUM_rectangle")
    this.f_BASE_IMAGE_ARRAY_NAME := jr_str("Base_image_array")
    this.f_BASE_ANIMATION_NAME := jr_str("Base_animation")
    this.f_BASE_PROCEDURAL_ANIMATION_NAME := jr_str("Base_procedural_animation")
    this.f_BASE_RECTANGLE_NAME := jr_str("Base_rectangle")
END GD0SpecialAnimationResources__initFields;
PROCEDURE GD0SpecialAnimationResources__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationResources__clinit()
        RETURN GD0SpecialAnimationResources__sget_instance()
    RETURN NIL
END GD0SpecialAnimationResources__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationResources__init_0__p*(this: GD0SpecialAnimationResources);
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationResources__initFields(this)
END GD0SpecialAnimationResources__init_0__p;
PROCEDURE GD0SpecialAnimationResources__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationResources
BEGIN
    GD0SpecialAnimationResources__clinit()
    NEW(this)
    GD0SpecialAnimationResources__init_0__p(this)
    RETURN this
END GD0SpecialAnimationResources__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationResources* = POINTER TO RECORD (SpecialAnimation)
    f_BACKGROUND_IMAGE_ARRAY_NAME*: Object
    f_BACKGROUND_ANIMATION_NAME*: Object
    f_BACKGROUND_PROCEDURAL_ANIMATION_NAME*: Object
    f_BACKGROUND_RECTANGLE_NAME*: Object
    f_TITLE_IMAGE_ARRAY_NAME*: Object
    f_TITLE_ANIMATION_NAME*: Object
    f_TITLE_PROCEDURAL_ANIMATION_NAME*: Object
    f_TITLE_RECTANGLE_NAME*: Object
    f_INSTRUCTION1_IMAGE_ARRAY_NAME*: Object
    f_INSTRUCTION1_ANIMATION_NAME*: Object
    f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME*: Object
    f_INSTRUCTION1_RECTANGLE_NAME*: Object
    f_INSTRUCTION2_IMAGE_ARRAY_NAME*: Object
    f_INSTRUCTION2_ANIMATION_NAME*: Object
    f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME*: Object
    f_INSTRUCTION2_RECTANGLE_NAME*: Object
    f_INSTRUCTION1B_IMAGE_ARRAY_NAME*: Object
    f_INSTRUCTION1B_ANIMATION_NAME*: Object
    f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME*: Object
    f_INSTRUCTION1B_RECTANGLE_NAME*: Object
  END
VAR
  GD1SpecialAnimationResources__sinit: BOOLEAN
  GD1SpecialAnimationResources__sv_instance*: Object
PROCEDURE GD1SpecialAnimationResources__sget_instance*(): Object; BEGIN GD1SpecialAnimationResources__clinit(); RETURN GD1SpecialAnimationResources__sv_instance END GD1SpecialAnimationResources__sget_instance;
PROCEDURE GD1SpecialAnimationResources__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationResources__clinit(); GD1SpecialAnimationResources__sv_instance := v; RETURN v END GD1SpecialAnimationResources__sset_instance;
PROCEDURE GD1SpecialAnimationResources__clinit*();
BEGIN
    IF GD1SpecialAnimationResources__sinit THEN RETURN END
    GD1SpecialAnimationResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationResources__sv_instance := GD1SpecialAnimationResources__new_0__h()
END GD1SpecialAnimationResources__clinit;
PROCEDURE GD1SpecialAnimationResources__initFields*(this: GD1SpecialAnimationResources);
BEGIN
    this.f_BACKGROUND_IMAGE_ARRAY_NAME := jr_str("Background_image_array")
    this.f_BACKGROUND_ANIMATION_NAME := jr_str("Background_animation")
    this.f_BACKGROUND_PROCEDURAL_ANIMATION_NAME := jr_str("Background_procedural_animation")
    this.f_BACKGROUND_RECTANGLE_NAME := jr_str("Background_rectangle")
    this.f_TITLE_IMAGE_ARRAY_NAME := jr_str("Title_image_array")
    this.f_TITLE_ANIMATION_NAME := jr_str("Title_animation")
    this.f_TITLE_PROCEDURAL_ANIMATION_NAME := jr_str("Title_procedural_animation")
    this.f_TITLE_RECTANGLE_NAME := jr_str("Title_rectangle")
    this.f_INSTRUCTION1_IMAGE_ARRAY_NAME := jr_str("Instruction1_image_array")
    this.f_INSTRUCTION1_ANIMATION_NAME := jr_str("Instruction1_animation")
    this.f_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME := jr_str("Instruction1_procedural_animation")
    this.f_INSTRUCTION1_RECTANGLE_NAME := jr_str("Instruction1_rectangle")
    this.f_INSTRUCTION2_IMAGE_ARRAY_NAME := jr_str("Instruction2_image_array")
    this.f_INSTRUCTION2_ANIMATION_NAME := jr_str("Instruction2_animation")
    this.f_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME := jr_str("Instruction2_procedural_animation")
    this.f_INSTRUCTION2_RECTANGLE_NAME := jr_str("Instruction2_rectangle")
    this.f_INSTRUCTION1B_IMAGE_ARRAY_NAME := jr_str("Instruction1b_image_array")
    this.f_INSTRUCTION1B_ANIMATION_NAME := jr_str("Instruction1b_animation")
    this.f_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME := jr_str("Instruction1b_procedural_animation")
    this.f_INSTRUCTION1B_RECTANGLE_NAME := jr_str("Instruction1b_rectangle")
END GD1SpecialAnimationResources__initFields;
PROCEDURE GD1SpecialAnimationResources__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationResources__clinit()
        RETURN GD1SpecialAnimationResources__sget_instance()
    RETURN NIL
END GD1SpecialAnimationResources__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationResources__init_0__p*(this: GD1SpecialAnimationResources);
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationResources__initFields(this)
END GD1SpecialAnimationResources__init_0__p;
PROCEDURE GD1SpecialAnimationResources__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationResources
BEGIN
    GD1SpecialAnimationResources__clinit()
    NEW(this)
    GD1SpecialAnimationResources__init_0__p(this)
    RETURN this
END GD1SpecialAnimationResources__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
