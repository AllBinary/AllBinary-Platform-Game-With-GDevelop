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
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources INVADER1_IMAGE_ARRAY_NAME INVADER1_ANIMATION_NAME INVADER1_PROCEDURAL_ANIMATION_NAME INVADER1_RECTANGLE_NAME INVADER2_IMAGE_ARRAY_NAME INVADER2_ANIMATION_NAME INVADER2_PROCEDURAL_ANIMATION_NAME INVADER2_RECTANGLE_NAME INVADER3_IMAGE_ARRAY_NAME INVADER3_ANIMATION_NAME INVADER3_PROCEDURAL_ANIMATION_NAME INVADER3_RECTANGLE_NAME SHIP_IMAGE_ARRAY_NAME SHIP_ANIMATION_NAME SHIP_PROCEDURAL_ANIMATION_NAME SHIP_RECTANGLE_NAME BACKGROUND_IMAGE_ARRAY_NAME BACKGROUND_ANIMATION_NAME BACKGROUND_PROCEDURAL_ANIMATION_NAME BACKGROUND_RECTANGLE_NAME BULLET_IMAGE_ARRAY_NAME BULLET_ANIMATION_NAME BULLET_PROCEDURAL_ANIMATION_NAME BULLET_RECTANGLE_NAME LEFT_IMAGE_ARRAY_NAME LEFT_ANIMATION_NAME LEFT_PROCEDURAL_ANIMATION_NAME LEFT_RECTANGLE_NAME RIGHT_IMAGE_ARRAY_NAME RIGHT_ANIMATION_NAME RIGHT_PROCEDURAL_ANIMATION_NAME RIGHT_RECTANGLE_NAME FIRE_IMAGE_ARRAY_NAME FIRE_ANIMATION_NAME FIRE_PROCEDURAL_ANIMATION_NAME FIRE_RECTANGLE_NAME SCORETEXT_IMAGE_ARRAY_NAME SCORETEXT_ANIMATION_NAME SCORETEXT_PROCEDURAL_ANIMATION_NAME SCORETEXT_RECTANGLE_NAME SCORENUM_IMAGE_ARRAY_NAME SCORENUM_ANIMATION_NAME SCORENUM_PROCEDURAL_ANIMATION_NAME SCORENUM_RECTANGLE_NAME </xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME </xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME </xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME </xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME BOMB_IMAGE_ARRAY_NAME BOMB_ANIMATION_NAME BOMB_PROCEDURAL_ANIMATION_NAME BOMB_RECTANGLE_NAME COUNT_IMAGE_ARRAY_NAME COUNT_ANIMATION_NAME COUNT_PROCEDURAL_ANIMATION_NAME COUNT_RECTANGLE_NAME BOMBTEXTNUM_IMAGE_ARRAY_NAME BOMBTEXTNUM_ANIMATION_NAME BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME BOMBTEXTNUM_RECTANGLE_NAME BASE_IMAGE_ARRAY_NAME BASE_ANIMATION_NAME BASE_PROCEDURAL_ANIMATION_NAME BASE_RECTANGLE_NAME
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__new_0();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER1_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER1_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER1_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER1_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER2_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER2_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER2_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER2_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER3_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER3_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER3_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INVADER3_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SHIP_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SHIP_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SHIP_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SHIP_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BULLET_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BULLET_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BULLET_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BULLET_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_LEFT_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_LEFT_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_LEFT_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_LEFT_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_RIGHT_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_RIGHT_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_RIGHT_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_RIGHT_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_FIRE_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_FIRE_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_FIRE_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_FIRE_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORETEXT_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORETEXT_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORETEXT_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORETEXT_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORENUM_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORENUM_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORENUM_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_SCORENUM_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMB_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMB_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMB_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMB_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_COUNT_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_COUNT_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_COUNT_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_COUNT_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMBTEXTNUM_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMBTEXTNUM_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BOMBTEXTNUM_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BASE_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BASE_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BASE_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BASE_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *instancesAsString=,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name12"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources BACKGROUND_IMAGE_ARRAY_NAME BACKGROUND_ANIMATION_NAME BACKGROUND_PROCEDURAL_ANIMATION_NAME BACKGROUND_RECTANGLE_NAME TITLE_IMAGE_ARRAY_NAME TITLE_ANIMATION_NAME TITLE_PROCEDURAL_ANIMATION_NAME TITLE_RECTANGLE_NAME INSTRUCTION1_IMAGE_ARRAY_NAME INSTRUCTION1_ANIMATION_NAME INSTRUCTION1_PROCEDURAL_ANIMATION_NAME INSTRUCTION1_RECTANGLE_NAME INSTRUCTION2_IMAGE_ARRAY_NAME INSTRUCTION2_ANIMATION_NAME INSTRUCTION2_PROCEDURAL_ANIMATION_NAME INSTRUCTION2_RECTANGLE_NAME INSTRUCTION1B_IMAGE_ARRAY_NAME INSTRUCTION1B_ANIMATION_NAME INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME INSTRUCTION1B_RECTANGLE_NAME
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sv_instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__new_0();
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_BACKGROUND_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_TITLE_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_TITLE_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_TITLE_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_TITLE_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION2_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION2_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION2_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1B_IMAGE_ARRAY_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1B_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__uset_INSTRUCTION1B_RECTANGLE_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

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
