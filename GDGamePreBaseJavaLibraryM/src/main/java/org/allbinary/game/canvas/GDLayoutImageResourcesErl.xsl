<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.PlatformAssetManager
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.logic.NullUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, 'imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'ImageScaleUtil':getInstance()),
    erlang:put({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'GDResources':getInstance()),
    erlang:put({This, 'platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'PlatformAssetManager':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList'}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray', undefined),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance)).

getEnemyWidth(This, CreateIndex) when is_integer(CreateIndex) -&gt;
        trunc(((fun(Target_N66941) -&gt; (erlang:get({Target_N66941, '$class'})):getWidth(Target_N66941) end)(array:get(0, ((fun(Target_N66961) -&gt; (erlang:get({Target_N66961, '$class'})):get(Target_N66961, CreateIndex) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList'})))))));
getEnemyWidth(This, Argument1) -&gt;
    'SpecialAnimation':getEnemyWidth(This, Argument1).

getEnemyHeight(This, CreateIndex) when is_integer(CreateIndex) -&gt;
        trunc(((fun(Target_N67074) -&gt; (erlang:get({Target_N67074, '$class'})):getHeight(Target_N67074) end)(array:get(0, ((fun(Target_N67094) -&gt; (erlang:get({Target_N67094, '$class'})):get(Target_N67094, CreateIndex) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList'})))))));
getEnemyHeight(This, Argument1) -&gt;
    'SpecialAnimation':getEnemyHeight(This, Argument1).

'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67272) -&gt; (erlang:get({Target_N67272, '$class'})):getWidth(Target_N67272) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67349) -&gt; (erlang:get({Target_N67349, '$class'})):getHeight(Target_N67349) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67536) -&gt; (erlang:get({Target_N67536, '$class'})):getWidth(Target_N67536) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67613) -&gt; (erlang:get({Target_N67613, '$class'})):getHeight(Target_N67613) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67800) -&gt; (erlang:get({Target_N67800, '$class'})):getWidth(Target_N67800) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67877) -&gt; (erlang:get({Target_N67877, '$class'})):getHeight(Target_N67877) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68064) -&gt; (erlang:get({Target_N68064, '$class'})):getWidth(Target_N68064) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68141) -&gt; (erlang:get({Target_N68141, '$class'})):getHeight(Target_N68141) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68328) -&gt; (erlang:get({Target_N68328, '$class'})):getWidth(Target_N68328) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68405) -&gt; (erlang:get({Target_N68405, '$class'})):getHeight(Target_N68405) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68592) -&gt; (erlang:get({Target_N68592, '$class'})):getWidth(Target_N68592) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68669) -&gt; (erlang:get({Target_N68669, '$class'})):getHeight(Target_N68669) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68856) -&gt; (erlang:get({Target_N68856, '$class'})):getWidth(Target_N68856) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N68933) -&gt; (erlang:get({Target_N68933, '$class'})):getHeight(Target_N68933) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69120) -&gt; (erlang:get({Target_N69120, '$class'})):getWidth(Target_N69120) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69197) -&gt; (erlang:get({Target_N69197, '$class'})):getHeight(Target_N69197) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69384) -&gt; (erlang:get({Target_N69384, '$class'})):getWidth(Target_N69384) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69461) -&gt; (erlang:get({Target_N69461, '$class'})):getHeight(Target_N69461) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69718) -&gt; (erlang:get({Target_N69718, '$class'})):getWidth(Target_N69718) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69795) -&gt; (erlang:get({Target_N69795, '$class'})):getHeight(Target_N69795) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N69982) -&gt; (erlang:get({Target_N69982, '$class'})):getWidth(Target_N69982) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N70059) -&gt; (erlang:get({Target_N70059, '$class'})):getHeight(Target_N70059) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height'(This, Argument1).

'</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N70316) -&gt; (erlang:get({Target_N70316, '$class'})):getWidth(Target_N70316) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N70393) -&gt; (erlang:get({Target_N70393, '$class'})):getHeight(Target_N70393) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height'(This, Argument1).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        (fun(Target_N70533) -&gt; (erlang:get({Target_N70533, '$class'})):putF(Target_N70533, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        PointFactory = 'PointFactory':getInstance(),
        HashTable = (fun(Target_N70669) -&gt; (erlang:get({Target_N70669, '$class'})):getHashtableP(Target_N70669) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = 1.0,
        erlang:put({local, ?MODULE, 'N70498', size}, 0),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'A18_25_SPACE_SHIPS_05'})])),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = (fun(Target_N70966) -&gt; (erlang:get({Target_N70966, '$class'})):getWithKey(Target_N70966, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N71089 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'INVADER1_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N71125 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N71125) end, OutArrayCall_N71089 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N71191) -&gt; (erlang:get({Target_N71191, '$class'})):getWidth(Target_N71191) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N71218) -&gt; (erlang:get({Target_N71218, '$class'})):getHeight(Target_N71218) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'A18_25_SPACE_SHIPS_29'})])),
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0 = (fun(Target_N71335) -&gt; (erlang:get({Target_N71335, '$class'})):getWithKey(Target_N71335, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N71458 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'INVADER2_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N71494 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N71494) end, OutArrayCall_N71458 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N71560) -&gt; (erlang:get({Target_N71560, '$class'})):getWidth(Target_N71560) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N71587) -&gt; (erlang:get({Target_N71587, '$class'})):getHeight(Target_N71587) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'A18_25_SPACE_SHIPS_44'})])),
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0 = (fun(Target_N71704) -&gt; (erlang:get({Target_N71704, '$class'})):getWithKey(Target_N71704, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N71827 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'INVADER3_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N71863 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N71863) end, OutArrayCall_N71827 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N71929) -&gt; (erlang:get({Target_N71929, '$class'})):getWidth(Target_N71929) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N71956) -&gt; (erlang:get({Target_N71956, '$class'})):getHeight(Target_N71956) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'PLAYER_18_25_SPACE_SHIPS_46'})])),
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0 = (fun(Target_N72073) -&gt; (erlang:get({Target_N72073, '$class'})):getWithKey(Target_N72073, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N72196 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'SHIP_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N72232 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N72232) end, OutArrayCall_N72196 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N72298) -&gt; (erlang:get({Target_N72298, '$class'})):getWidth(Target_N72298) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N72325) -&gt; (erlang:get({Target_N72325, '$class'})):getHeight(Target_N72325) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BG_2'})])),
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0 = (fun(Target_N72442) -&gt; (erlang:get({Target_N72442, '$class'})):getWithKey(Target_N72442, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N72565 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BACKGROUND_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N72601 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N72601) end, OutArrayCall_N72565 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N72667) -&gt; (erlang:get({Target_N72667, '$class'})):getWidth(Target_N72667) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N72694) -&gt; (erlang:get({Target_N72694, '$class'})):getHeight(Target_N72694) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'LASER'})])),
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0 = (fun(Target_N72811) -&gt; (erlang:get({Target_N72811, '$class'})):getWithKey(Target_N72811, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N72934 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BULLET_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N72970 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N72970) end, OutArrayCall_N72934 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N73036) -&gt; (erlang:get({Target_N73036, '$class'})):getWidth(Target_N73036) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N73063) -&gt; (erlang:get({Target_N73063, '$class'})):getHeight(Target_N73063) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'LEFT'})])),
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0 = (fun(Target_N73180) -&gt; (erlang:get({Target_N73180, '$class'})):getWithKey(Target_N73180, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N73303 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'LEFT_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N73339 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N73339) end, OutArrayCall_N73303 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N73405) -&gt; (erlang:get({Target_N73405, '$class'})):getWidth(Target_N73405) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N73432) -&gt; (erlang:get({Target_N73432, '$class'})):getHeight(Target_N73432) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'RIGHT'})])),
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0 = (fun(Target_N73549) -&gt; (erlang:get({Target_N73549, '$class'})):getWithKey(Target_N73549, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N73672 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'RIGHT_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N73708 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N73708) end, OutArrayCall_N73672 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N73774) -&gt; (erlang:get({Target_N73774, '$class'})):getWidth(Target_N73774) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N73801) -&gt; (erlang:get({Target_N73801, '$class'})):getHeight(Target_N73801) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'FIRE'})])),
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0 = (fun(Target_N73918) -&gt; (erlang:get({Target_N73918, '$class'})):getWithKey(Target_N73918, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N74041 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'FIRE_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N74077 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N74077) end, OutArrayCall_N74041 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N74143) -&gt; (erlang:get({Target_N74143, '$class'})):getWidth(Target_N74143) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N74170) -&gt; (erlang:get({Target_N74170, '$class'})):getHeight(Target_N74170) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'SPACESTATION_002'})])),
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0 = (fun(Target_N74415) -&gt; (erlang:get({Target_N74415, '$class'})):getWithKey(Target_N74415, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N74538 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N74574 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N74574) end, OutArrayCall_N74538 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N74640) -&gt; (erlang:get({Target_N74640, '$class'})):getWidth(Target_N74640) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N74667) -&gt; (erlang:get({Target_N74667, '$class'})):getHeight(Target_N74667) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BOMB'})])),
        </xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0 = (fun(Target_N74784) -&gt; (erlang:get({Target_N74784, '$class'})):getWithKey(Target_N74784, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N74907 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BOMB_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N74943 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N74943) end, OutArrayCall_N74907 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N75009) -&gt; (erlang:get({Target_N75009, '$class'})):getWidth(Target_N75009) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N75036) -&gt; (erlang:get({Target_N75036, '$class'})):getHeight(Target_N75036) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BASE'})])),
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0 = (fun(Target_N75281) -&gt; (erlang:get({Target_N75281, '$class'})):getWithKey(Target_N75281, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N75404 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BASE_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N75440 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N75440) end, OutArrayCall_N75404 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N75506) -&gt; (erlang:get({Target_N75506, '$class'})):getWidth(Target_N75506) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N75533) -&gt; (erlang:get({Target_N75533, '$class'})):getHeight(Target_N75533) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        begin erlang:erase({'$out_array', 'add', 1, 1}), erlang:put({'$out_array_taking', 'add', 1, 1}, true), OutArrayCall_N75567 = (fun(Target_N75567) -&gt; (erlang:get({Target_N75567, '$class'})):add(Target_N75567, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList'})), erlang:erase({'$out_array_taking', 'add', 1, 1}), case erlang:erase({'$out_array', 'add', 1, 1}) of undefined -&gt; ok; OutArray_N75587 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N75587) end, OutArrayCall_N75567 end,
        begin erlang:erase({'$out_array', 'add', 1, 1}), erlang:put({'$out_array_taking', 'add', 1, 1}, true), OutArrayCall_N75608 = (fun(Target_N75608) -&gt; (erlang:get({Target_N75608, '$class'})):add(Target_N75608, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList'})), erlang:erase({'$out_array_taking', 'add', 1, 1}), case erlang:erase({'$out_array', 'add', 1, 1}) of undefined -&gt; ok; OutArray_N75628 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N75628) end, OutArrayCall_N75608 end,
        begin erlang:erase({'$out_array', 'add', 1, 1}), erlang:put({'$out_array_taking', 'add', 1, 1}, true), OutArrayCall_N75645 = (fun(Target_N75645) -&gt; (erlang:get({Target_N75645, '$class'})):add(Target_N75645, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList'})), erlang:erase({'$out_array_taking', 'add', 1, 1}), case erlang:erase({'$out_array', 'add', 1, 1}) of undefined -&gt; ok; OutArray_N75665 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N75665) end, OutArrayCall_N75645 end.

validateSprites(This, Name, ResourceArray, ImageArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(ResourceArray) orelse ResourceArray =:= undefined), (is_tuple(ImageArray) orelse ImageArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N75708'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N75708'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N75708', image}]] end,
        try
        CommonSeps = 'CommonSeps':getInstance(),
        Size = array:size(ImageArray),
        erlang:put({local, ?MODULE, 'N75708', image}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N75708', image}, array:get(Index, ImageArray)),
            case (((fun(Target_N75896) -&gt; (erlang:get({Target_N75896, '$class'})):getWidth(Target_N75896) end)(erlang:get({local, ?MODULE, 'N75708', image})) &gt; (fun(Target_N75912) -&gt; (erlang:get({Target_N75912, '$class'})):getHeight(Target_N75912) end)(erlang:get({local, ?MODULE, 'N75708', image}))) andalso (((fun(Target_N75937) -&gt; (erlang:get({Target_N75937, '$class'})):getWidth(Target_N75937) end)(erlang:get({local, ?MODULE, 'N75708', image})) rem (fun(Target_N75953) -&gt; (erlang:get({Target_N75953, '$class'})):getHeight(Target_N75953) end)(erlang:get({local, ?MODULE, 'N75708', image}))) =/= 0)) of
                true -&gt;
                (fun(Target_N75984) -&gt; (erlang:get({Target_N75984, '$class'})):put(Target_N75984, (fun(Target_N76004) -&gt; (erlang:get({Target_N76004, '$class'})):toString(Target_N76004) end)((fun(Target_N76011) -&gt; (erlang:get({Target_N76011, '$class'})):appendint(Target_N76011, trunc((fun(Target_N76124) -&gt; (erlang:get({Target_N76124, '$class'})):getHeight(Target_N76124) end)(erlang:get({local, ?MODULE, 'N75708', image})))) end)((fun(Target_N76018) -&gt; (erlang:get({Target_N76018, '$class'})):append(Target_N76018, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N76025) -&gt; (erlang:get({Target_N76025, '$class'})):appendint(Target_N76025, trunc((fun(Target_N76084) -&gt; (erlang:get({Target_N76084, '$class'})):getWidth(Target_N76084) end)(erlang:get({local, ?MODULE, 'N75708', image})))) end)((fun(Target_N76032) -&gt; (erlang:get({Target_N76032, '$class'})):append(Target_N76032, Name) end)((fun(Target_N76039) -&gt; (erlang:get({Target_N76039, '$class'})):appendint(Target_N76039, Index) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), {'Exception'}) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N75708'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
validateSprites(This, Argument1, Argument2, Argument3) -&gt;
    'SpecialAnimation':validateSprites(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.PlatformAssetManager
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.logic.NullUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, 'imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'ImageScaleUtil':getInstance()),
    erlang:put({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'GDResources':getInstance()),
    erlang:put({This, 'platformAssetManager_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'PlatformAssetManager':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':getInstance()),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle', undefined),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources', instance)).

'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N66960) -&gt; (erlang:get({Target_N66960, '$class'})):getWidth(Target_N66960) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width'(This, Argument1).

'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height'(This, Index) when is_integer(Index) -&gt;
        (fun(Target_N67037) -&gt; (erlang:get({Target_N67037, '$class'})):getHeight(Target_N67037) end)(array:get(Index, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})));
'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height'(This, Argument1) -&gt;
    'SpecialAnimation':'</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height'(This, Argument1).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        (fun(Target_N67317) -&gt; (erlang:get({Target_N67317, '$class'})):putF(Target_N67317, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        PointFactory = 'PointFactory':getInstance(),
        HashTable = (fun(Target_N67453) -&gt; (erlang:get({Target_N67453, '$class'})):getHashtableP(Target_N67453) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = (fun(Target_N67621) -&gt; (erlang:get({Target_N67621, '$class'})):getGameScale(Target_N67621, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        erlang:put({local, ?MODULE, 'N67282', size}, 0),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray'}, array:from_list([erlang:get({erlang:get({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BG_2'})])),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0 = (fun(Target_N67785) -&gt; (erlang:get({Target_N67785, '$class'})):getWithKey(Target_N67785, array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray'}))) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, array:from_list([</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0])),
        begin erlang:erase({'$out_array', 'put', 2, 2}), erlang:put({'$out_array_taking', 'put', 2, 2}, true), OutArrayCall_N67908 = (erlang:get({HashTable, '$class'})):put(HashTable, erlang:get({erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}), 'BACKGROUND_IMAGE_ARRAY_NAME'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'})), erlang:erase({'$out_array_taking', 'put', 2, 2}), case erlang:erase({'$out_array', 'put', 2, 2}) of undefined -&gt; ok; OutArray_N67944 -&gt; erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}, OutArray_N67944) end, OutArrayCall_N67908 end,
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), (fun(Target_N68010) -&gt; (erlang:get({Target_N68010, '$class'})):getWidth(Target_N68010) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))), (fun(Target_N68037) -&gt; (erlang:get({Target_N68037, '$class'})):getHeight(Target_N68037) end)(array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources'}))))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle'}, 'GameRectangle':new(erlang:get({PointFactory, 'ZERO_ZERO'}), 0, 0)).

validateSprites(This, Name, ResourceArray, ImageArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(ResourceArray) orelse ResourceArray =:= undefined), (is_tuple(ImageArray) orelse ImageArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68353'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68353'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68353', image}]] end,
        try
        CommonSeps = 'CommonSeps':getInstance(),
        Size = array:size(ImageArray),
        erlang:put({local, ?MODULE, 'N68353', image}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N68353', image}, array:get(Index, ImageArray)),
            case (((fun(Target_N68541) -&gt; (erlang:get({Target_N68541, '$class'})):getWidth(Target_N68541) end)(erlang:get({local, ?MODULE, 'N68353', image})) &gt; (fun(Target_N68557) -&gt; (erlang:get({Target_N68557, '$class'})):getHeight(Target_N68557) end)(erlang:get({local, ?MODULE, 'N68353', image}))) andalso (((fun(Target_N68582) -&gt; (erlang:get({Target_N68582, '$class'})):getWidth(Target_N68582) end)(erlang:get({local, ?MODULE, 'N68353', image})) rem (fun(Target_N68598) -&gt; (erlang:get({Target_N68598, '$class'})):getHeight(Target_N68598) end)(erlang:get({local, ?MODULE, 'N68353', image}))) =/= 0)) of
                true -&gt;
                (fun(Target_N68629) -&gt; (erlang:get({Target_N68629, '$class'})):put(Target_N68629, (fun(Target_N68649) -&gt; (erlang:get({Target_N68649, '$class'})):toString(Target_N68649) end)((fun(Target_N68656) -&gt; (erlang:get({Target_N68656, '$class'})):appendint(Target_N68656, trunc((fun(Target_N68769) -&gt; (erlang:get({Target_N68769, '$class'})):getHeight(Target_N68769) end)(erlang:get({local, ?MODULE, 'N68353', image})))) end)((fun(Target_N68663) -&gt; (erlang:get({Target_N68663, '$class'})):append(Target_N68663, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N68670) -&gt; (erlang:get({Target_N68670, '$class'})):appendint(Target_N68670, trunc((fun(Target_N68729) -&gt; (erlang:get({Target_N68729, '$class'})):getWidth(Target_N68729) end)(erlang:get({local, ?MODULE, 'N68353', image})))) end)((fun(Target_N68677) -&gt; (erlang:get({Target_N68677, '$class'})):append(Target_N68677, Name) end)((fun(Target_N68684) -&gt; (erlang:get({Target_N68684, '$class'})):appendint(Target_N68684, Index) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), {'Exception'}) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68353'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
validateSprites(This, Argument1, Argument2, Argument3) -&gt;
    'SpecialAnimation':validateSprites(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
