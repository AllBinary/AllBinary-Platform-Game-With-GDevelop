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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationResources* = POINTER TO GD0SpecialAnimationResourcesDesc;
  GD0SpecialAnimationResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90INVADER190IMAGE90ARRAY90NAME*: Object;
    f90INVADER190ANIMATION90NAME*: Object;
    f90INVADER190PROCEDURAL90ANIMATION90NAME*: Object;
    f90INVADER190RECTANGLE90NAME*: Object;
    f90INVADER290IMAGE90ARRAY90NAME*: Object;
    f90INVADER290ANIMATION90NAME*: Object;
    f90INVADER290PROCEDURAL90ANIMATION90NAME*: Object;
    f90INVADER290RECTANGLE90NAME*: Object;
    f90INVADER390IMAGE90ARRAY90NAME*: Object;
    f90INVADER390ANIMATION90NAME*: Object;
    f90INVADER390PROCEDURAL90ANIMATION90NAME*: Object;
    f90INVADER390RECTANGLE90NAME*: Object;
    f90SHIP90IMAGE90ARRAY90NAME*: Object;
    f90SHIP90ANIMATION90NAME*: Object;
    f90SHIP90PROCEDURAL90ANIMATION90NAME*: Object;
    f90SHIP90RECTANGLE90NAME*: Object;
    f90BACKGROUND90IMAGE90ARRAY90NAME*: Object;
    f90BACKGROUND90ANIMATION90NAME*: Object;
    f90BACKGROUND90PROCEDURAL90ANIMATION90NAME*: Object;
    f90BACKGROUND90RECTANGLE90NAME*: Object;
    f90BULLET90IMAGE90ARRAY90NAME*: Object;
    f90BULLET90ANIMATION90NAME*: Object;
    f90BULLET90PROCEDURAL90ANIMATION90NAME*: Object;
    f90BULLET90RECTANGLE90NAME*: Object;
    f90LEFT90IMAGE90ARRAY90NAME*: Object;
    f90LEFT90ANIMATION90NAME*: Object;
    f90LEFT90PROCEDURAL90ANIMATION90NAME*: Object;
    f90LEFT90RECTANGLE90NAME*: Object;
    f90RIGHT90IMAGE90ARRAY90NAME*: Object;
    f90RIGHT90ANIMATION90NAME*: Object;
    f90RIGHT90PROCEDURAL90ANIMATION90NAME*: Object;
    f90RIGHT90RECTANGLE90NAME*: Object;
    f90FIRE90IMAGE90ARRAY90NAME*: Object;
    f90FIRE90ANIMATION90NAME*: Object;
    f90FIRE90PROCEDURAL90ANIMATION90NAME*: Object;
    f90FIRE90RECTANGLE90NAME*: Object;
    f90SCORETEXT90IMAGE90ARRAY90NAME*: Object;
    f90SCORETEXT90ANIMATION90NAME*: Object;
    f90SCORETEXT90PROCEDURAL90ANIMATION90NAME*: Object;
    f90SCORETEXT90RECTANGLE90NAME*: Object;
    f90SCORENUM90IMAGE90ARRAY90NAME*: Object;
    f90SCORENUM90ANIMATION90NAME*: Object;
    f90SCORENUM90PROCEDURAL90ANIMATION90NAME*: Object;
    f90SCORENUM90RECTANGLE90NAME*: Object;
    f90UFO90IMAGE90ARRAY90NAME*: Object;
    f90UFO90ANIMATION90NAME*: Object;
    f90UFO90PROCEDURAL90ANIMATION90NAME*: Object;
    f90UFO90RECTANGLE90NAME*: Object;
    f90BOMB90IMAGE90ARRAY90NAME*: Object;
    f90BOMB90ANIMATION90NAME*: Object;
    f90BOMB90PROCEDURAL90ANIMATION90NAME*: Object;
    f90BOMB90RECTANGLE90NAME*: Object;
    f90COUNT90IMAGE90ARRAY90NAME*: Object;
    f90COUNT90ANIMATION90NAME*: Object;
    f90COUNT90PROCEDURAL90ANIMATION90NAME*: Object;
    f90COUNT90RECTANGLE90NAME*: Object;
    f90BOMBTEXTNUM90IMAGE90ARRAY90NAME*: Object;
    f90BOMBTEXTNUM90ANIMATION90NAME*: Object;
    f90BOMBTEXTNUM90PROCEDURAL90ANIMATION90NAME*: Object;
    f90BOMBTEXTNUM90RECTANGLE90NAME*: Object;
    f90BASE90IMAGE90ARRAY90NAME*: Object;
    f90BASE90ANIMATION90NAME*: Object;
    f90BASE90PROCEDURAL90ANIMATION90NAME*: Object;
    f90BASE90RECTANGLE90NAME*: Object;
  END;
VAR
  GD0SpecialAnimationResources9090sinit: BOOLEAN;
  GD0SpecialAnimationResources9090sv90instance*: Object;
PROCEDURE GD0SpecialAnimationResources9090sget90instance*(): Object; BEGIN GD0SpecialAnimationResources9090clinit(); RETURN GD0SpecialAnimationResources9090sv90instance END GD0SpecialAnimationResources9090sget90instance;
PROCEDURE GD0SpecialAnimationResources9090sset90instance*(v: Object): Object; BEGIN GD0SpecialAnimationResources9090clinit(); GD0SpecialAnimationResources9090sv90instance := v; RETURN v END GD0SpecialAnimationResources9090sset90instance;
PROCEDURE GD0SpecialAnimationResources9090clinit*();
BEGIN
    IF GD0SpecialAnimationResources9090sinit THEN RETURN END;
    GD0SpecialAnimationResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0SpecialAnimationResources9090sv90instance := GD0SpecialAnimationResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationResources9090clinit;
PROCEDURE GD0SpecialAnimationResources9090initFields*(this: GD0SpecialAnimationResources);
BEGIN
    this.f90INVADER190IMAGE90ARRAY90NAME := jr90str("Invader1_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER190ANIMATION90NAME := jr90str("Invader1_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER190PROCEDURAL90ANIMATION90NAME := jr90str("Invader1_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER190RECTANGLE90NAME := jr90str("Invader1_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER290IMAGE90ARRAY90NAME := jr90str("Invader2_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER290ANIMATION90NAME := jr90str("Invader2_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER290PROCEDURAL90ANIMATION90NAME := jr90str("Invader2_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER290RECTANGLE90NAME := jr90str("Invader2_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER390IMAGE90ARRAY90NAME := jr90str("Invader3_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER390ANIMATION90NAME := jr90str("Invader3_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER390PROCEDURAL90ANIMATION90NAME := jr90str("Invader3_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INVADER390RECTANGLE90NAME := jr90str("Invader3_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SHIP90IMAGE90ARRAY90NAME := jr90str("Ship_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SHIP90ANIMATION90NAME := jr90str("Ship_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SHIP90PROCEDURAL90ANIMATION90NAME := jr90str("Ship_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SHIP90RECTANGLE90NAME := jr90str("Ship_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90IMAGE90ARRAY90NAME := jr90str("Background_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90ANIMATION90NAME := jr90str("Background_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90PROCEDURAL90ANIMATION90NAME := jr90str("Background_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90RECTANGLE90NAME := jr90str("Background_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BULLET90IMAGE90ARRAY90NAME := jr90str("Bullet_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BULLET90ANIMATION90NAME := jr90str("Bullet_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BULLET90PROCEDURAL90ANIMATION90NAME := jr90str("Bullet_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BULLET90RECTANGLE90NAME := jr90str("Bullet_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LEFT90IMAGE90ARRAY90NAME := jr90str("Left_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LEFT90ANIMATION90NAME := jr90str("Left_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LEFT90PROCEDURAL90ANIMATION90NAME := jr90str("Left_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LEFT90RECTANGLE90NAME := jr90str("Left_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RIGHT90IMAGE90ARRAY90NAME := jr90str("Right_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RIGHT90ANIMATION90NAME := jr90str("Right_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RIGHT90PROCEDURAL90ANIMATION90NAME := jr90str("Right_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RIGHT90RECTANGLE90NAME := jr90str("Right_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FIRE90IMAGE90ARRAY90NAME := jr90str("Fire_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FIRE90ANIMATION90NAME := jr90str("Fire_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FIRE90PROCEDURAL90ANIMATION90NAME := jr90str("Fire_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FIRE90RECTANGLE90NAME := jr90str("Fire_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORETEXT90IMAGE90ARRAY90NAME := jr90str("ScoreTEXT_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORETEXT90ANIMATION90NAME := jr90str("ScoreTEXT_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORETEXT90PROCEDURAL90ANIMATION90NAME := jr90str("ScoreTEXT_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORETEXT90RECTANGLE90NAME := jr90str("ScoreTEXT_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORENUM90IMAGE90ARRAY90NAME := jr90str("ScoreNUM_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORENUM90ANIMATION90NAME := jr90str("ScoreNUM_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORENUM90PROCEDURAL90ANIMATION90NAME := jr90str("ScoreNUM_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCORENUM90RECTANGLE90NAME := jr90str("ScoreNUM_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFO90IMAGE90ARRAY90NAME := jr90str("UFO_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFO90ANIMATION90NAME := jr90str("UFO_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFO90PROCEDURAL90ANIMATION90NAME := jr90str("UFO_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90UFO90RECTANGLE90NAME := jr90str("UFO_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMB90IMAGE90ARRAY90NAME := jr90str("Bomb_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMB90ANIMATION90NAME := jr90str("Bomb_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMB90PROCEDURAL90ANIMATION90NAME := jr90str("Bomb_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMB90RECTANGLE90NAME := jr90str("Bomb_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90COUNT90IMAGE90ARRAY90NAME := jr90str("Count_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90COUNT90ANIMATION90NAME := jr90str("Count_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90COUNT90PROCEDURAL90ANIMATION90NAME := jr90str("Count_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90COUNT90RECTANGLE90NAME := jr90str("Count_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMBTEXTNUM90IMAGE90ARRAY90NAME := jr90str("BombTextNUM_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMBTEXTNUM90ANIMATION90NAME := jr90str("BombTextNUM_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMBTEXTNUM90PROCEDURAL90ANIMATION90NAME := jr90str("BombTextNUM_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMBTEXTNUM90RECTANGLE90NAME := jr90str("BombTextNUM_rectangle");
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    IF jr90exc # NIL THEN RETURN END;
    this.f90BASE90IMAGE90ARRAY90NAME := jr90str("Base_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BASE90ANIMATION90NAME := jr90str("Base_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BASE90PROCEDURAL90ANIMATION90NAME := jr90str("Base_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BASE90RECTANGLE90NAME := jr90str("Base_rectangle");
    IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationResources9090initFields;
PROCEDURE GD0SpecialAnimationResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD0SpecialAnimationResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GD0SpecialAnimationResources9090sget90instance();
    RETURN NIL;
END GD0SpecialAnimationResources9090s90getInstance9009090p;
PROCEDURE GD0SpecialAnimationResources9090init9009090p*(this: GD0SpecialAnimationResources);
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD0SpecialAnimationResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GD0SpecialAnimationResources9090init9009090p;
PROCEDURE GD0SpecialAnimationResources9090new9009090p*(): Object;
  VAR this: GD0SpecialAnimationResources;
BEGIN
    GD0SpecialAnimationResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0SpecialAnimationResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0SpecialAnimationResources9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationResources* = POINTER TO GD1SpecialAnimationResourcesDesc;
  GD1SpecialAnimationResourcesDesc* = RECORD (SpecialAnimationDesc)
    f90BACKGROUND90IMAGE90ARRAY90NAME*: Object;
    f90BACKGROUND90ANIMATION90NAME*: Object;
    f90BACKGROUND90PROCEDURAL90ANIMATION90NAME*: Object;
    f90BACKGROUND90RECTANGLE90NAME*: Object;
    f90TITLE90IMAGE90ARRAY90NAME*: Object;
    f90TITLE90ANIMATION90NAME*: Object;
    f90TITLE90PROCEDURAL90ANIMATION90NAME*: Object;
    f90TITLE90RECTANGLE90NAME*: Object;
    f90INSTRUCTION190IMAGE90ARRAY90NAME*: Object;
    f90INSTRUCTION190ANIMATION90NAME*: Object;
    f90INSTRUCTION190PROCEDURAL90ANIMATION90NAME*: Object;
    f90INSTRUCTION190RECTANGLE90NAME*: Object;
    f90INSTRUCTION290IMAGE90ARRAY90NAME*: Object;
    f90INSTRUCTION290ANIMATION90NAME*: Object;
    f90INSTRUCTION290PROCEDURAL90ANIMATION90NAME*: Object;
    f90INSTRUCTION290RECTANGLE90NAME*: Object;
    f90INSTRUCTION1B90IMAGE90ARRAY90NAME*: Object;
    f90INSTRUCTION1B90ANIMATION90NAME*: Object;
    f90INSTRUCTION1B90PROCEDURAL90ANIMATION90NAME*: Object;
    f90INSTRUCTION1B90RECTANGLE90NAME*: Object;
  END;
VAR
  GD1SpecialAnimationResources9090sinit: BOOLEAN;
  GD1SpecialAnimationResources9090sv90instance*: Object;
PROCEDURE GD1SpecialAnimationResources9090sget90instance*(): Object; BEGIN GD1SpecialAnimationResources9090clinit(); RETURN GD1SpecialAnimationResources9090sv90instance END GD1SpecialAnimationResources9090sget90instance;
PROCEDURE GD1SpecialAnimationResources9090sset90instance*(v: Object): Object; BEGIN GD1SpecialAnimationResources9090clinit(); GD1SpecialAnimationResources9090sv90instance := v; RETURN v END GD1SpecialAnimationResources9090sset90instance;
PROCEDURE GD1SpecialAnimationResources9090clinit*();
BEGIN
    IF GD1SpecialAnimationResources9090sinit THEN RETURN END;
    GD1SpecialAnimationResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1SpecialAnimationResources9090sv90instance := GD1SpecialAnimationResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationResources9090clinit;
PROCEDURE GD1SpecialAnimationResources9090initFields*(this: GD1SpecialAnimationResources);
BEGIN
    this.f90BACKGROUND90IMAGE90ARRAY90NAME := jr90str("Background_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90ANIMATION90NAME := jr90str("Background_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90PROCEDURAL90ANIMATION90NAME := jr90str("Background_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BACKGROUND90RECTANGLE90NAME := jr90str("Background_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TITLE90IMAGE90ARRAY90NAME := jr90str("Title_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TITLE90ANIMATION90NAME := jr90str("Title_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TITLE90PROCEDURAL90ANIMATION90NAME := jr90str("Title_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TITLE90RECTANGLE90NAME := jr90str("Title_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION190IMAGE90ARRAY90NAME := jr90str("Instruction1_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION190ANIMATION90NAME := jr90str("Instruction1_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION190PROCEDURAL90ANIMATION90NAME := jr90str("Instruction1_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION190RECTANGLE90NAME := jr90str("Instruction1_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION290IMAGE90ARRAY90NAME := jr90str("Instruction2_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION290ANIMATION90NAME := jr90str("Instruction2_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION290PROCEDURAL90ANIMATION90NAME := jr90str("Instruction2_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION290RECTANGLE90NAME := jr90str("Instruction2_rectangle");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION1B90IMAGE90ARRAY90NAME := jr90str("Instruction1b_image_array");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION1B90ANIMATION90NAME := jr90str("Instruction1b_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION1B90PROCEDURAL90ANIMATION90NAME := jr90str("Instruction1b_procedural_animation");
    IF jr90exc # NIL THEN RETURN END;
    this.f90INSTRUCTION1B90RECTANGLE90NAME := jr90str("Instruction1b_rectangle");
    IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationResources9090initFields;
PROCEDURE GD1SpecialAnimationResources9090s90getInstance9009090p*(): Object;
BEGIN
    GD1SpecialAnimationResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GD1SpecialAnimationResources9090sget90instance();
    RETURN NIL;
END GD1SpecialAnimationResources9090s90getInstance9009090p;
PROCEDURE GD1SpecialAnimationResources9090init9009090p*(this: GD1SpecialAnimationResources);
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GD1SpecialAnimationResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GD1SpecialAnimationResources9090init9009090p;
PROCEDURE GD1SpecialAnimationResources9090new9009090p*(): Object;
  VAR this: GD1SpecialAnimationResources;
BEGIN
    GD1SpecialAnimationResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1SpecialAnimationResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1SpecialAnimationResources9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
