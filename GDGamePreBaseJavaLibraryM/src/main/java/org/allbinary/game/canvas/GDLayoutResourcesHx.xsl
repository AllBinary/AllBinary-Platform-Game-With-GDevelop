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
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;

//Layout name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimationResources extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GD0SpecialAnimationResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GD0SpecialAnimationResources;
    private static function get_instance() : GD0SpecialAnimationResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GD0SpecialAnimationResources
    #else
    private static final instance : GD0SpecialAnimationResources = new GD0SpecialAnimationResources()
    #end
    ;
    public static function getInstance() : GD0SpecialAnimationResources {
        return GD0SpecialAnimationResources.instance;
    }

    public function new() {
        super(AnimationBehavior.getInstance());
    }

    public final INVADER1_IMAGE_ARRAY_NAME : String = "Invader1_image_array";
    public final INVADER1_ANIMATION_NAME : String = "Invader1_animation";
    public final INVADER1_PROCEDURAL_ANIMATION_NAME : String = "Invader1_procedural_animation";
    public final INVADER1_RECTANGLE_NAME : String = "Invader1_rectangle";
    public final INVADER2_IMAGE_ARRAY_NAME : String = "Invader2_image_array";
    public final INVADER2_ANIMATION_NAME : String = "Invader2_animation";
    public final INVADER2_PROCEDURAL_ANIMATION_NAME : String = "Invader2_procedural_animation";
    public final INVADER2_RECTANGLE_NAME : String = "Invader2_rectangle";
    public final INVADER3_IMAGE_ARRAY_NAME : String = "Invader3_image_array";
    public final INVADER3_ANIMATION_NAME : String = "Invader3_animation";
    public final INVADER3_PROCEDURAL_ANIMATION_NAME : String = "Invader3_procedural_animation";
    public final INVADER3_RECTANGLE_NAME : String = "Invader3_rectangle";
    public final SHIP_IMAGE_ARRAY_NAME : String = "Ship_image_array";
    public final SHIP_ANIMATION_NAME : String = "Ship_animation";
    public final SHIP_PROCEDURAL_ANIMATION_NAME : String = "Ship_procedural_animation";
    public final SHIP_RECTANGLE_NAME : String = "Ship_rectangle";
    public final BACKGROUND_IMAGE_ARRAY_NAME : String = "Background_image_array";
    public final BACKGROUND_ANIMATION_NAME : String = "Background_animation";
    public final BACKGROUND_PROCEDURAL_ANIMATION_NAME : String = "Background_procedural_animation";
    public final BACKGROUND_RECTANGLE_NAME : String = "Background_rectangle";
    public final BULLET_IMAGE_ARRAY_NAME : String = "Bullet_image_array";
    public final BULLET_ANIMATION_NAME : String = "Bullet_animation";
    public final BULLET_PROCEDURAL_ANIMATION_NAME : String = "Bullet_procedural_animation";
    public final BULLET_RECTANGLE_NAME : String = "Bullet_rectangle";
    public final LEFT_IMAGE_ARRAY_NAME : String = "Left_image_array";
    public final LEFT_ANIMATION_NAME : String = "Left_animation";
    public final LEFT_PROCEDURAL_ANIMATION_NAME : String = "Left_procedural_animation";
    public final LEFT_RECTANGLE_NAME : String = "Left_rectangle";
    public final RIGHT_IMAGE_ARRAY_NAME : String = "Right_image_array";
    public final RIGHT_ANIMATION_NAME : String = "Right_animation";
    public final RIGHT_PROCEDURAL_ANIMATION_NAME : String = "Right_procedural_animation";
    public final RIGHT_RECTANGLE_NAME : String = "Right_rectangle";
    public final FIRE_IMAGE_ARRAY_NAME : String = "Fire_image_array";
    public final FIRE_ANIMATION_NAME : String = "Fire_animation";
    public final FIRE_PROCEDURAL_ANIMATION_NAME : String = "Fire_procedural_animation";
    public final FIRE_RECTANGLE_NAME : String = "Fire_rectangle";
    public final SCORETEXT_IMAGE_ARRAY_NAME : String = "ScoreTEXT_image_array";
    public final SCORETEXT_ANIMATION_NAME : String = "ScoreTEXT_animation";
    public final SCORETEXT_PROCEDURAL_ANIMATION_NAME : String = "ScoreTEXT_procedural_animation";
    public final SCORETEXT_RECTANGLE_NAME : String = "ScoreTEXT_rectangle";
    public final SCORENUM_IMAGE_ARRAY_NAME : String = "ScoreNUM_image_array";
    public final SCORENUM_ANIMATION_NAME : String = "ScoreNUM_animation";
    public final SCORENUM_PROCEDURAL_ANIMATION_NAME : String = "ScoreNUM_procedural_animation";
    public final SCORENUM_RECTANGLE_NAME : String = "ScoreNUM_rectangle";
    public final UFO_IMAGE_ARRAY_NAME : String = "UFO_image_array";
    public final UFO_ANIMATION_NAME : String = "UFO_animation";
    public final UFO_PROCEDURAL_ANIMATION_NAME : String = "UFO_procedural_animation";
    public final UFO_RECTANGLE_NAME : String = "UFO_rectangle";
    public final BOMB_IMAGE_ARRAY_NAME : String = "Bomb_image_array";
    public final BOMB_ANIMATION_NAME : String = "Bomb_animation";
    public final BOMB_PROCEDURAL_ANIMATION_NAME : String = "Bomb_procedural_animation";
    public final BOMB_RECTANGLE_NAME : String = "Bomb_rectangle";
    public final COUNT_IMAGE_ARRAY_NAME : String = "Count_image_array";
    public final COUNT_ANIMATION_NAME : String = "Count_animation";
    public final COUNT_PROCEDURAL_ANIMATION_NAME : String = "Count_procedural_animation";
    public final COUNT_RECTANGLE_NAME : String = "Count_rectangle";
    public final BOMBTEXTNUM_IMAGE_ARRAY_NAME : String = "BombTextNUM_image_array";
    public final BOMBTEXTNUM_ANIMATION_NAME : String = "BombTextNUM_animation";
    public final BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME : String = "BombTextNUM_procedural_animation";
    public final BOMBTEXTNUM_RECTANGLE_NAME : String = "BombTextNUM_rectangle";
    public final BASE_IMAGE_ARRAY_NAME : String = "Base_image_array";
    public final BASE_ANIMATION_NAME : String = "Base_animation";
    public final BASE_PROCEDURAL_ANIMATION_NAME : String = "Base_procedural_animation";
    public final BASE_RECTANGLE_NAME : String = "Base_rectangle";
}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;

//Layout name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimationResources extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GD1SpecialAnimationResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GD1SpecialAnimationResources;
    private static function get_instance() : GD1SpecialAnimationResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GD1SpecialAnimationResources
    #else
    private static final instance : GD1SpecialAnimationResources = new GD1SpecialAnimationResources()
    #end
    ;
    public static function getInstance() : GD1SpecialAnimationResources {
        return GD1SpecialAnimationResources.instance;
    }

    public function new() {
        super(AnimationBehavior.getInstance());
    }

    public final BACKGROUND_IMAGE_ARRAY_NAME : String = "Background_image_array";
    public final BACKGROUND_ANIMATION_NAME : String = "Background_animation";
    public final BACKGROUND_PROCEDURAL_ANIMATION_NAME : String = "Background_procedural_animation";
    public final BACKGROUND_RECTANGLE_NAME : String = "Background_rectangle";
    public final TITLE_IMAGE_ARRAY_NAME : String = "Title_image_array";
    public final TITLE_ANIMATION_NAME : String = "Title_animation";
    public final TITLE_PROCEDURAL_ANIMATION_NAME : String = "Title_procedural_animation";
    public final TITLE_RECTANGLE_NAME : String = "Title_rectangle";
    public final INSTRUCTION1_IMAGE_ARRAY_NAME : String = "Instruction1_image_array";
    public final INSTRUCTION1_ANIMATION_NAME : String = "Instruction1_animation";
    public final INSTRUCTION1_PROCEDURAL_ANIMATION_NAME : String = "Instruction1_procedural_animation";
    public final INSTRUCTION1_RECTANGLE_NAME : String = "Instruction1_rectangle";
    public final INSTRUCTION2_IMAGE_ARRAY_NAME : String = "Instruction2_image_array";
    public final INSTRUCTION2_ANIMATION_NAME : String = "Instruction2_animation";
    public final INSTRUCTION2_PROCEDURAL_ANIMATION_NAME : String = "Instruction2_procedural_animation";
    public final INSTRUCTION2_RECTANGLE_NAME : String = "Instruction2_rectangle";
    public final INSTRUCTION1B_IMAGE_ARRAY_NAME : String = "Instruction1b_image_array";
    public final INSTRUCTION1B_ANIMATION_NAME : String = "Instruction1b_animation";
    public final INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME : String = "Instruction1b_procedural_animation";
    public final INSTRUCTION1B_RECTANGLE_NAME : String = "Instruction1b_rectangle";
}</xsl:text>
</xsl:template>
</xsl:stylesheet>
