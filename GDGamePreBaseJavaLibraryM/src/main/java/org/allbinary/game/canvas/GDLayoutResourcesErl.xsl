<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'INVADER1_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"),
    erlang:put({This, 'INVADER1_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"),
    erlang:put({This, 'INVADER1_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'INVADER1_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"),
    erlang:put({This, 'INVADER2_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"),
    erlang:put({This, 'INVADER2_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"),
    erlang:put({This, 'INVADER2_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'INVADER2_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"),
    erlang:put({This, 'INVADER3_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"),
    erlang:put({This, 'INVADER3_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"),
    erlang:put({This, 'INVADER3_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'INVADER3_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"),
    erlang:put({This, 'SHIP_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"),
    erlang:put({This, 'SHIP_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"),
    erlang:put({This, 'SHIP_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'SHIP_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"),
    erlang:put({This, 'BACKGROUND_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"),
    erlang:put({This, 'BACKGROUND_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"),
    erlang:put({This, 'BACKGROUND_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'BACKGROUND_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"),
    erlang:put({This, 'BULLET_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_image_array"),
    erlang:put({This, 'BULLET_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_animation"),
    erlang:put({This, 'BULLET_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'BULLET_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name12"/><xsl:text>_rectangle"),
    erlang:put({This, 'LEFT_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_image_array"),
    erlang:put({This, 'LEFT_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_animation"),
    erlang:put({This, 'LEFT_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'LEFT_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name1"/><xsl:text>_rectangle"),
    erlang:put({This, 'RIGHT_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_image_array"),
    erlang:put({This, 'RIGHT_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_animation"),
    erlang:put({This, 'RIGHT_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'RIGHT_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name2"/><xsl:text>_rectangle"),
    erlang:put({This, 'FIRE_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_image_array"),
    erlang:put({This, 'FIRE_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_animation"),
    erlang:put({This, 'FIRE_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'FIRE_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name3"/><xsl:text>_rectangle"),
    erlang:put({This, 'SCORETEXT_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_image_array"),
    erlang:put({This, 'SCORETEXT_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_animation"),
    erlang:put({This, 'SCORETEXT_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'SCORETEXT_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name6"/><xsl:text>_rectangle"),
    erlang:put({This, 'SCORENUM_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_image_array"),
    erlang:put({This, 'SCORENUM_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_animation"),
    erlang:put({This, 'SCORENUM_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'SCORENUM_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name5"/><xsl:text>_rectangle"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_image_array"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_animation"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_procedural_animation"),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name13"/><xsl:text>_rectangle"),
    erlang:put({This, 'BOMB_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_image_array"),
    erlang:put({This, 'BOMB_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_animation"),
    erlang:put({This, 'BOMB_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'BOMB_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name14"/><xsl:text>_rectangle"),
    erlang:put({This, 'COUNT_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_image_array"),
    erlang:put({This, 'COUNT_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_animation"),
    erlang:put({This, 'COUNT_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'COUNT_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name4"/><xsl:text>_rectangle"),
    erlang:put({This, 'BOMBTEXTNUM_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_image_array"),
    erlang:put({This, 'BOMBTEXTNUM_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_animation"),
    erlang:put({This, 'BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'BOMBTEXTNUM_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name7"/><xsl:text>_rectangle"),
    erlang:put({This, 'BASE_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_image_array"),
    erlang:put({This, 'BASE_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_animation"),
    erlang:put({This, 'BASE_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'BASE_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name15"/><xsl:text>_rectangle"),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This).

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%instancesAsString=,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name9"/><xsl:text>,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':new()),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'BACKGROUND_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_image_array"),
    erlang:put({This, 'BACKGROUND_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_animation"),
    erlang:put({This, 'BACKGROUND_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'BACKGROUND_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name9"/><xsl:text>_rectangle"),
    erlang:put({This, 'TITLE_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_image_array"),
    erlang:put({This, 'TITLE_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_animation"),
    erlang:put({This, 'TITLE_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'TITLE_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name10"/><xsl:text>_rectangle"),
    erlang:put({This, 'INSTRUCTION1_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_image_array"),
    erlang:put({This, 'INSTRUCTION1_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_animation"),
    erlang:put({This, 'INSTRUCTION1_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'INSTRUCTION1_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name11"/><xsl:text>_rectangle"),
    erlang:put({This, 'INSTRUCTION2_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_image_array"),
    erlang:put({This, 'INSTRUCTION2_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_animation"),
    erlang:put({This, 'INSTRUCTION2_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'INSTRUCTION2_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name0"/><xsl:text>_rectangle"),
    erlang:put({This, 'INSTRUCTION1B_IMAGE_ARRAY_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_image_array"),
    erlang:put({This, 'INSTRUCTION1B_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_animation"),
    erlang:put({This, 'INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_procedural_animation"),
    erlang:put({This, 'INSTRUCTION1B_RECTANGLE_NAME'}, "</xsl:text><xsl:value-of select="$name8"/><xsl:text>_rectangle"),
    ok.


getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This).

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
<xsl:variable name="name9" select="$scene/objects[1]/name"/>
<xsl:variable name="name10" select="$scene/objects[2]/name"/>
<xsl:variable name="name11" select="$scene/objects[3]/name"/>
<xsl:variable name="name12" select="$scene/objects[6]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
