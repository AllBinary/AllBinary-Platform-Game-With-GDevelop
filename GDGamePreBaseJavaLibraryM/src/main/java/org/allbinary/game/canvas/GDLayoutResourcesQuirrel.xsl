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

//Layout name=Phase1
::GD0SpecialAnimationResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationResources"];
    INVADER1_IMAGE_ARRAY_NAME = null;
    INVADER1_ANIMATION_NAME = null;
    INVADER1_PROCEDURAL_ANIMATION_NAME = null;
    INVADER1_RECTANGLE_NAME = null;
    INVADER2_IMAGE_ARRAY_NAME = null;
    INVADER2_ANIMATION_NAME = null;
    INVADER2_PROCEDURAL_ANIMATION_NAME = null;
    INVADER2_RECTANGLE_NAME = null;
    INVADER3_IMAGE_ARRAY_NAME = null;
    INVADER3_ANIMATION_NAME = null;
    INVADER3_PROCEDURAL_ANIMATION_NAME = null;
    INVADER3_RECTANGLE_NAME = null;
    SHIP_IMAGE_ARRAY_NAME = null;
    SHIP_ANIMATION_NAME = null;
    SHIP_PROCEDURAL_ANIMATION_NAME = null;
    SHIP_RECTANGLE_NAME = null;
    BACKGROUND_IMAGE_ARRAY_NAME = null;
    BACKGROUND_ANIMATION_NAME = null;
    BACKGROUND_PROCEDURAL_ANIMATION_NAME = null;
    BACKGROUND_RECTANGLE_NAME = null;
    BULLET_IMAGE_ARRAY_NAME = null;
    BULLET_ANIMATION_NAME = null;
    BULLET_PROCEDURAL_ANIMATION_NAME = null;
    BULLET_RECTANGLE_NAME = null;
    LEFT_IMAGE_ARRAY_NAME = null;
    LEFT_ANIMATION_NAME = null;
    LEFT_PROCEDURAL_ANIMATION_NAME = null;
    LEFT_RECTANGLE_NAME = null;
    RIGHT_IMAGE_ARRAY_NAME = null;
    RIGHT_ANIMATION_NAME = null;
    RIGHT_PROCEDURAL_ANIMATION_NAME = null;
    RIGHT_RECTANGLE_NAME = null;
    FIRE_IMAGE_ARRAY_NAME = null;
    FIRE_ANIMATION_NAME = null;
    FIRE_PROCEDURAL_ANIMATION_NAME = null;
    FIRE_RECTANGLE_NAME = null;
    SCORETEXT_IMAGE_ARRAY_NAME = null;
    SCORETEXT_ANIMATION_NAME = null;
    SCORETEXT_PROCEDURAL_ANIMATION_NAME = null;
    SCORETEXT_RECTANGLE_NAME = null;
    SCORENUM_IMAGE_ARRAY_NAME = null;
    SCORENUM_ANIMATION_NAME = null;
    SCORENUM_PROCEDURAL_ANIMATION_NAME = null;
    SCORENUM_RECTANGLE_NAME = null;
    UFO_IMAGE_ARRAY_NAME = null;
    UFO_ANIMATION_NAME = null;
    UFO_PROCEDURAL_ANIMATION_NAME = null;
    UFO_RECTANGLE_NAME = null;
    BOMB_IMAGE_ARRAY_NAME = null;
    BOMB_ANIMATION_NAME = null;
    BOMB_PROCEDURAL_ANIMATION_NAME = null;
    BOMB_RECTANGLE_NAME = null;
    COUNT_IMAGE_ARRAY_NAME = null;
    COUNT_ANIMATION_NAME = null;
    COUNT_PROCEDURAL_ANIMATION_NAME = null;
    COUNT_RECTANGLE_NAME = null;
    BOMBTEXTNUM_IMAGE_ARRAY_NAME = null;
    BOMBTEXTNUM_ANIMATION_NAME = null;
    BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME = null;
    BOMBTEXTNUM_RECTANGLE_NAME = null;
    BASE_IMAGE_ARRAY_NAME = null;
    BASE_ANIMATION_NAME = null;
    BASE_PROCEDURAL_ANIMATION_NAME = null;
    BASE_RECTANGLE_NAME = null;

    function initFields_GD0SpecialAnimationResources() {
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
    function staticGet_instance() {
        if (::GD0SpecialAnimationResources.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationResources);
            if (!("GD0SpecialAnimationResources.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationResources.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationResources.instance"] &lt;- ::GD0SpecialAnimationResources().jinit_GD0SpecialAnimationResources_0();
            }
        }
        return ::jstatic["GD0SpecialAnimationResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationResources);
        ::jstatic["GD0SpecialAnimationResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GD0SpecialAnimationResources.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationResources_0() {
        if (::GD0SpecialAnimationResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationResources();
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

//Layout name=Title
::GD1SpecialAnimationResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationResources"];
    BACKGROUND_IMAGE_ARRAY_NAME = null;
    BACKGROUND_ANIMATION_NAME = null;
    BACKGROUND_PROCEDURAL_ANIMATION_NAME = null;
    BACKGROUND_RECTANGLE_NAME = null;
    TITLE_IMAGE_ARRAY_NAME = null;
    TITLE_ANIMATION_NAME = null;
    TITLE_PROCEDURAL_ANIMATION_NAME = null;
    TITLE_RECTANGLE_NAME = null;
    INSTRUCTION1_IMAGE_ARRAY_NAME = null;
    INSTRUCTION1_ANIMATION_NAME = null;
    INSTRUCTION1_PROCEDURAL_ANIMATION_NAME = null;
    INSTRUCTION1_RECTANGLE_NAME = null;
    INSTRUCTION2_IMAGE_ARRAY_NAME = null;
    INSTRUCTION2_ANIMATION_NAME = null;
    INSTRUCTION2_PROCEDURAL_ANIMATION_NAME = null;
    INSTRUCTION2_RECTANGLE_NAME = null;
    INSTRUCTION1B_IMAGE_ARRAY_NAME = null;
    INSTRUCTION1B_ANIMATION_NAME = null;
    INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME = null;
    INSTRUCTION1B_RECTANGLE_NAME = null;

    function initFields_GD1SpecialAnimationResources() {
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
    function staticGet_instance() {
        if (::GD1SpecialAnimationResources.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationResources);
            if (!("GD1SpecialAnimationResources.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationResources.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationResources.instance"] &lt;- ::GD1SpecialAnimationResources().jinit_GD1SpecialAnimationResources_0();
            }
        }
        return ::jstatic["GD1SpecialAnimationResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationResources);
        ::jstatic["GD1SpecialAnimationResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GD1SpecialAnimationResources.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationResources_0() {
        if (::GD1SpecialAnimationResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationResources();
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
