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
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation

//Layout name=Phase1
@global export class GD0SpecialAnimationResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationResources.jclinitDone = true;
        GD0SpecialAnimationResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD0SpecialAnimationResources | null = null;
    static get instance(): GD0SpecialAnimationResources | null {
        GD0SpecialAnimationResources.jclinit();
        return GD0SpecialAnimationResources.jv_instance;
    }
    static set instance(value: GD0SpecialAnimationResources | null) {
        GD0SpecialAnimationResources.jclinit();
        GD0SpecialAnimationResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationResources.jv_instance = new GD0SpecialAnimationResources().jinit_GD0SpecialAnimationResources_0();
    }
    INVADER1_IMAGE_ARRAY_NAME: string | null = null;
    INVADER1_ANIMATION_NAME: string | null = null;
    INVADER1_PROCEDURAL_ANIMATION_NAME: string | null = null;
    INVADER1_RECTANGLE_NAME: string | null = null;
    INVADER2_IMAGE_ARRAY_NAME: string | null = null;
    INVADER2_ANIMATION_NAME: string | null = null;
    INVADER2_PROCEDURAL_ANIMATION_NAME: string | null = null;
    INVADER2_RECTANGLE_NAME: string | null = null;
    INVADER3_IMAGE_ARRAY_NAME: string | null = null;
    INVADER3_ANIMATION_NAME: string | null = null;
    INVADER3_PROCEDURAL_ANIMATION_NAME: string | null = null;
    INVADER3_RECTANGLE_NAME: string | null = null;
    SHIP_IMAGE_ARRAY_NAME: string | null = null;
    SHIP_ANIMATION_NAME: string | null = null;
    SHIP_PROCEDURAL_ANIMATION_NAME: string | null = null;
    SHIP_RECTANGLE_NAME: string | null = null;
    BACKGROUND_IMAGE_ARRAY_NAME: string | null = null;
    BACKGROUND_ANIMATION_NAME: string | null = null;
    BACKGROUND_PROCEDURAL_ANIMATION_NAME: string | null = null;
    BACKGROUND_RECTANGLE_NAME: string | null = null;
    BULLET_IMAGE_ARRAY_NAME: string | null = null;
    BULLET_ANIMATION_NAME: string | null = null;
    BULLET_PROCEDURAL_ANIMATION_NAME: string | null = null;
    BULLET_RECTANGLE_NAME: string | null = null;
    LEFT_IMAGE_ARRAY_NAME: string | null = null;
    LEFT_ANIMATION_NAME: string | null = null;
    LEFT_PROCEDURAL_ANIMATION_NAME: string | null = null;
    LEFT_RECTANGLE_NAME: string | null = null;
    RIGHT_IMAGE_ARRAY_NAME: string | null = null;
    RIGHT_ANIMATION_NAME: string | null = null;
    RIGHT_PROCEDURAL_ANIMATION_NAME: string | null = null;
    RIGHT_RECTANGLE_NAME: string | null = null;
    FIRE_IMAGE_ARRAY_NAME: string | null = null;
    FIRE_ANIMATION_NAME: string | null = null;
    FIRE_PROCEDURAL_ANIMATION_NAME: string | null = null;
    FIRE_RECTANGLE_NAME: string | null = null;
    SCORETEXT_IMAGE_ARRAY_NAME: string | null = null;
    SCORETEXT_ANIMATION_NAME: string | null = null;
    SCORETEXT_PROCEDURAL_ANIMATION_NAME: string | null = null;
    SCORETEXT_RECTANGLE_NAME: string | null = null;
    SCORENUM_IMAGE_ARRAY_NAME: string | null = null;
    SCORENUM_ANIMATION_NAME: string | null = null;
    SCORENUM_PROCEDURAL_ANIMATION_NAME: string | null = null;
    SCORENUM_RECTANGLE_NAME: string | null = null;
    UFO_IMAGE_ARRAY_NAME: string | null = null;
    UFO_ANIMATION_NAME: string | null = null;
    UFO_PROCEDURAL_ANIMATION_NAME: string | null = null;
    UFO_RECTANGLE_NAME: string | null = null;
    BOMB_IMAGE_ARRAY_NAME: string | null = null;
    BOMB_ANIMATION_NAME: string | null = null;
    BOMB_PROCEDURAL_ANIMATION_NAME: string | null = null;
    BOMB_RECTANGLE_NAME: string | null = null;
    COUNT_IMAGE_ARRAY_NAME: string | null = null;
    COUNT_ANIMATION_NAME: string | null = null;
    COUNT_PROCEDURAL_ANIMATION_NAME: string | null = null;
    COUNT_RECTANGLE_NAME: string | null = null;
    BOMBTEXTNUM_IMAGE_ARRAY_NAME: string | null = null;
    BOMBTEXTNUM_ANIMATION_NAME: string | null = null;
    BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME: string | null = null;
    BOMBTEXTNUM_RECTANGLE_NAME: string | null = null;
    BASE_IMAGE_ARRAY_NAME: string | null = null;
    BASE_ANIMATION_NAME: string | null = null;
    BASE_PROCEDURAL_ANIMATION_NAME: string | null = null;
    BASE_RECTANGLE_NAME: string | null = null;

    jfields_GD0SpecialAnimationResources(): void {
    this.INVADER1_IMAGE_ARRAY_NAME = "Invader1_image_array";
    this.INVADER1_ANIMATION_NAME = "Invader1_animation";
    this.INVADER1_PROCEDURAL_ANIMATION_NAME = "Invader1_procedural_animation";
    this.INVADER1_RECTANGLE_NAME = "Invader1_rectangle";
    this.INVADER2_IMAGE_ARRAY_NAME = "Invader2_image_array";
    this.INVADER2_ANIMATION_NAME = "Invader2_animation";
    this.INVADER2_PROCEDURAL_ANIMATION_NAME = "Invader2_procedural_animation";
    this.INVADER2_RECTANGLE_NAME = "Invader2_rectangle";
    this.INVADER3_IMAGE_ARRAY_NAME = "Invader3_image_array";
    this.INVADER3_ANIMATION_NAME = "Invader3_animation";
    this.INVADER3_PROCEDURAL_ANIMATION_NAME = "Invader3_procedural_animation";
    this.INVADER3_RECTANGLE_NAME = "Invader3_rectangle";
    this.SHIP_IMAGE_ARRAY_NAME = "Ship_image_array";
    this.SHIP_ANIMATION_NAME = "Ship_animation";
    this.SHIP_PROCEDURAL_ANIMATION_NAME = "Ship_procedural_animation";
    this.SHIP_RECTANGLE_NAME = "Ship_rectangle";
    this.BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array";
    this.BACKGROUND_ANIMATION_NAME = "Background_animation";
    this.BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation";
    this.BACKGROUND_RECTANGLE_NAME = "Background_rectangle";
    this.BULLET_IMAGE_ARRAY_NAME = "Bullet_image_array";
    this.BULLET_ANIMATION_NAME = "Bullet_animation";
    this.BULLET_PROCEDURAL_ANIMATION_NAME = "Bullet_procedural_animation";
    this.BULLET_RECTANGLE_NAME = "Bullet_rectangle";
    this.LEFT_IMAGE_ARRAY_NAME = "Left_image_array";
    this.LEFT_ANIMATION_NAME = "Left_animation";
    this.LEFT_PROCEDURAL_ANIMATION_NAME = "Left_procedural_animation";
    this.LEFT_RECTANGLE_NAME = "Left_rectangle";
    this.RIGHT_IMAGE_ARRAY_NAME = "Right_image_array";
    this.RIGHT_ANIMATION_NAME = "Right_animation";
    this.RIGHT_PROCEDURAL_ANIMATION_NAME = "Right_procedural_animation";
    this.RIGHT_RECTANGLE_NAME = "Right_rectangle";
    this.FIRE_IMAGE_ARRAY_NAME = "Fire_image_array";
    this.FIRE_ANIMATION_NAME = "Fire_animation";
    this.FIRE_PROCEDURAL_ANIMATION_NAME = "Fire_procedural_animation";
    this.FIRE_RECTANGLE_NAME = "Fire_rectangle";
    this.SCORETEXT_IMAGE_ARRAY_NAME = "ScoreTEXT_image_array";
    this.SCORETEXT_ANIMATION_NAME = "ScoreTEXT_animation";
    this.SCORETEXT_PROCEDURAL_ANIMATION_NAME = "ScoreTEXT_procedural_animation";
    this.SCORETEXT_RECTANGLE_NAME = "ScoreTEXT_rectangle";
    this.SCORENUM_IMAGE_ARRAY_NAME = "ScoreNUM_image_array";
    this.SCORENUM_ANIMATION_NAME = "ScoreNUM_animation";
    this.SCORENUM_PROCEDURAL_ANIMATION_NAME = "ScoreNUM_procedural_animation";
    this.SCORENUM_RECTANGLE_NAME = "ScoreNUM_rectangle";
    this.UFO_IMAGE_ARRAY_NAME = "UFO_image_array";
    this.UFO_ANIMATION_NAME = "UFO_animation";
    this.UFO_PROCEDURAL_ANIMATION_NAME = "UFO_procedural_animation";
    this.UFO_RECTANGLE_NAME = "UFO_rectangle";
    this.BOMB_IMAGE_ARRAY_NAME = "Bomb_image_array";
    this.BOMB_ANIMATION_NAME = "Bomb_animation";
    this.BOMB_PROCEDURAL_ANIMATION_NAME = "Bomb_procedural_animation";
    this.BOMB_RECTANGLE_NAME = "Bomb_rectangle";
    this.COUNT_IMAGE_ARRAY_NAME = "Count_image_array";
    this.COUNT_ANIMATION_NAME = "Count_animation";
    this.COUNT_PROCEDURAL_ANIMATION_NAME = "Count_procedural_animation";
    this.COUNT_RECTANGLE_NAME = "Count_rectangle";
    this.BOMBTEXTNUM_IMAGE_ARRAY_NAME = "BombTextNUM_image_array";
    this.BOMBTEXTNUM_ANIMATION_NAME = "BombTextNUM_animation";
    this.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = "BombTextNUM_procedural_animation";
    this.BOMBTEXTNUM_RECTANGLE_NAME = "BombTextNUM_rectangle";
    this.BASE_IMAGE_ARRAY_NAME = "Base_image_array";
    this.BASE_ANIMATION_NAME = "Base_animation";
    this.BASE_PROCEDURAL_ANIMATION_NAME = "Base_procedural_animation";
    this.BASE_RECTANGLE_NAME = "Base_rectangle";
    }
    

    static getInstance(): GD0SpecialAnimationResources | null {
        return GD0SpecialAnimationResources.instance;
    }
    

    jinit_GD0SpecialAnimationResources_0(): GD0SpecialAnimationResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationResources(); if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation

//Layout name=Title
@global export class GD1SpecialAnimationResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationResources.jclinitDone = true;
        GD1SpecialAnimationResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD1SpecialAnimationResources | null = null;
    static get instance(): GD1SpecialAnimationResources | null {
        GD1SpecialAnimationResources.jclinit();
        return GD1SpecialAnimationResources.jv_instance;
    }
    static set instance(value: GD1SpecialAnimationResources | null) {
        GD1SpecialAnimationResources.jclinit();
        GD1SpecialAnimationResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationResources.jv_instance = new GD1SpecialAnimationResources().jinit_GD1SpecialAnimationResources_0();
    }
    BACKGROUND_IMAGE_ARRAY_NAME: string | null = null;
    BACKGROUND_ANIMATION_NAME: string | null = null;
    BACKGROUND_PROCEDURAL_ANIMATION_NAME: string | null = null;
    BACKGROUND_RECTANGLE_NAME: string | null = null;
    TITLE_IMAGE_ARRAY_NAME: string | null = null;
    TITLE_ANIMATION_NAME: string | null = null;
    TITLE_PROCEDURAL_ANIMATION_NAME: string | null = null;
    TITLE_RECTANGLE_NAME: string | null = null;
    INSTRUCTION1_IMAGE_ARRAY_NAME: string | null = null;
    INSTRUCTION1_ANIMATION_NAME: string | null = null;
    INSTRUCTION1_PROCEDURAL_ANIMATION_NAME: string | null = null;
    INSTRUCTION1_RECTANGLE_NAME: string | null = null;
    INSTRUCTION2_IMAGE_ARRAY_NAME: string | null = null;
    INSTRUCTION2_ANIMATION_NAME: string | null = null;
    INSTRUCTION2_PROCEDURAL_ANIMATION_NAME: string | null = null;
    INSTRUCTION2_RECTANGLE_NAME: string | null = null;
    INSTRUCTION1B_IMAGE_ARRAY_NAME: string | null = null;
    INSTRUCTION1B_ANIMATION_NAME: string | null = null;
    INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME: string | null = null;
    INSTRUCTION1B_RECTANGLE_NAME: string | null = null;

    jfields_GD1SpecialAnimationResources(): void {
    this.BACKGROUND_IMAGE_ARRAY_NAME = "Background_image_array";
    this.BACKGROUND_ANIMATION_NAME = "Background_animation";
    this.BACKGROUND_PROCEDURAL_ANIMATION_NAME = "Background_procedural_animation";
    this.BACKGROUND_RECTANGLE_NAME = "Background_rectangle";
    this.TITLE_IMAGE_ARRAY_NAME = "Title_image_array";
    this.TITLE_ANIMATION_NAME = "Title_animation";
    this.TITLE_PROCEDURAL_ANIMATION_NAME = "Title_procedural_animation";
    this.TITLE_RECTANGLE_NAME = "Title_rectangle";
    this.INSTRUCTION1_IMAGE_ARRAY_NAME = "Instruction1_image_array";
    this.INSTRUCTION1_ANIMATION_NAME = "Instruction1_animation";
    this.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = "Instruction1_procedural_animation";
    this.INSTRUCTION1_RECTANGLE_NAME = "Instruction1_rectangle";
    this.INSTRUCTION2_IMAGE_ARRAY_NAME = "Instruction2_image_array";
    this.INSTRUCTION2_ANIMATION_NAME = "Instruction2_animation";
    this.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = "Instruction2_procedural_animation";
    this.INSTRUCTION2_RECTANGLE_NAME = "Instruction2_rectangle";
    this.INSTRUCTION1B_IMAGE_ARRAY_NAME = "Instruction1b_image_array";
    this.INSTRUCTION1B_ANIMATION_NAME = "Instruction1b_animation";
    this.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = "Instruction1b_procedural_animation";
    this.INSTRUCTION1B_RECTANGLE_NAME = "Instruction1b_rectangle";
    }
    

    static getInstance(): GD1SpecialAnimationResources | null {
        return GD1SpecialAnimationResources.instance;
    }
    

    jinit_GD1SpecialAnimationResources_0(): GD1SpecialAnimationResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationResources(); if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
