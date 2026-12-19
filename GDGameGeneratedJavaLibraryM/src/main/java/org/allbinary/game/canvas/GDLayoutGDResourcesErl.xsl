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
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'PointFactory':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':new()),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList'}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays', undefined),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        (fun(Target_N71283) -&gt; (erlang:get({Target_N71283, '$class'})):putF(Target_N71283, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Scale = (fun(Target_N71369) -&gt; (erlang:get({Target_N71369, '$class'})):getScaleThreed(Target_N71369, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale})) end)('GDConfig':getInstance()),
        (fun(Target_N71435) -&gt; (erlang:get({Target_N71435, '$class'})):init(Target_N71435, 0) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({local, ?MODULE, 'N71248', colorAsInt}, 0),
        erlang:put({local, ?MODULE, 'N71248', basicColor}, undefined),
        Size = 0,
        AnimationInterfaceFactoryInterfaceComposite1 = (fun(Target_N71564) -&gt; (erlang:get({Target_N71564, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N71564, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER1_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite1, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite1)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite1 = ((fun(Target_N71711) -&gt; (erlang:get({Target_N71711, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N71711, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER1_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite1, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite1)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo'}, (fun(Target_N71849) -&gt; (erlang:get({Target_N71849, '$class'})):getRectangle(Target_N71849, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER1_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N71910) -&gt; (erlang:get({Target_N71910, '$class'})):getRectangleArrayOfArrays(Target_N71910, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER1_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite2 = (fun(Target_N72241) -&gt; (erlang:get({Target_N72241, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N72241, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER2_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite2, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite2)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite2 = ((fun(Target_N72388) -&gt; (erlang:get({Target_N72388, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N72388, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER2_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite2, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite2)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo'}, (fun(Target_N72526) -&gt; (erlang:get({Target_N72526, '$class'})):getRectangle(Target_N72526, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER2_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N72587) -&gt; (erlang:get({Target_N72587, '$class'})):getRectangleArrayOfArrays(Target_N72587, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER2_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite3 = (fun(Target_N72918) -&gt; (erlang:get({Target_N72918, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N72918, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER3_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite3, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite3)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite3 = ((fun(Target_N73065) -&gt; (erlang:get({Target_N73065, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N73065, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER3_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite3, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite3)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo'}, (fun(Target_N73203) -&gt; (erlang:get({Target_N73203, '$class'})):getRectangle(Target_N73203, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER3_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N73264) -&gt; (erlang:get({Target_N73264, '$class'})):getRectangleArrayOfArrays(Target_N73264, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INVADER3_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite4 = (fun(Target_N73595) -&gt; (erlang:get({Target_N73595, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N73595, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SHIP_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite4, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite4)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite4 = ((fun(Target_N73742) -&gt; (erlang:get({Target_N73742, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N73742, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SHIP_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite4, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite4)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo'}, (fun(Target_N73880) -&gt; (erlang:get({Target_N73880, '$class'})):getRectangle(Target_N73880, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SHIP_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N73941) -&gt; (erlang:get({Target_N73941, '$class'})):getRectangleArrayOfArrays(Target_N73941, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SHIP_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite5 = (fun(Target_N74253) -&gt; (erlang:get({Target_N74253, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N74253, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite5, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite5)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite5 = ((fun(Target_N74400) -&gt; (erlang:get({Target_N74400, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N74400, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite5, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite5)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo'}, (fun(Target_N74538) -&gt; (erlang:get({Target_N74538, '$class'})):getRectangle(Target_N74538, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N74599) -&gt; (erlang:get({Target_N74599, '$class'})):getRectangleArrayOfArrays(Target_N74599, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite6 = (fun(Target_N74911) -&gt; (erlang:get({Target_N74911, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N74911, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BULLET_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite6, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite6)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite6 = ((fun(Target_N75058) -&gt; (erlang:get({Target_N75058, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N75058, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BULLET_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite6, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite6)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo'}, (fun(Target_N75196) -&gt; (erlang:get({Target_N75196, '$class'})):getRectangle(Target_N75196, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BULLET_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N75257) -&gt; (erlang:get({Target_N75257, '$class'})):getRectangleArrayOfArrays(Target_N75257, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BULLET_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name7"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite7 = (fun(Target_N75573) -&gt; (erlang:get({Target_N75573, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N75573, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'LEFT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite7, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite7)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite7 = ((fun(Target_N75720) -&gt; (erlang:get({Target_N75720, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N75720, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'LEFT_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite7, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite7)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo'}, (fun(Target_N75858) -&gt; (erlang:get({Target_N75858, '$class'})):getRectangle(Target_N75858, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'LEFT_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N75919) -&gt; (erlang:get({Target_N75919, '$class'})):getRectangleArrayOfArrays(Target_N75919, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'LEFT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name8"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite8 = (fun(Target_N76231) -&gt; (erlang:get({Target_N76231, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N76231, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'RIGHT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite8, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite8)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite8 = ((fun(Target_N76378) -&gt; (erlang:get({Target_N76378, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N76378, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'RIGHT_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite8, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite8)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo'}, (fun(Target_N76516) -&gt; (erlang:get({Target_N76516, '$class'})):getRectangle(Target_N76516, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'RIGHT_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N76577) -&gt; (erlang:get({Target_N76577, '$class'})):getRectangleArrayOfArrays(Target_N76577, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'RIGHT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name9"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite9 = (fun(Target_N76889) -&gt; (erlang:get({Target_N76889, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N76889, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'FIRE_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite9, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite9)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite9 = ((fun(Target_N77036) -&gt; (erlang:get({Target_N77036, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N77036, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'FIRE_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite9, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite9)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo'}, (fun(Target_N77174) -&gt; (erlang:get({Target_N77174, '$class'})):getRectangle(Target_N77174, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'FIRE_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N77235) -&gt; (erlang:get({Target_N77235, '$class'})):getRectangleArrayOfArrays(Target_N77235, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'FIRE_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name10"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite10 = (fun(Target_N77547) -&gt; (erlang:get({Target_N77547, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N77547, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORETEXT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite10, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite10)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite10 = ((fun(Target_N77694) -&gt; (erlang:get({Target_N77694, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N77694, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORETEXT_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite10, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite10)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo'}, (fun(Target_N77832) -&gt; (erlang:get({Target_N77832, '$class'})):getRectangle(Target_N77832, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORETEXT_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N77893) -&gt; (erlang:get({Target_N77893, '$class'})):getRectangleArrayOfArrays(Target_N77893, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORETEXT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N71248', colorAsInt}, (fun(Target_N77997) -&gt; (erlang:get({Target_N77997, '$class'})):getARGB(Target_N77997, 255, 255, 255, 255) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N71248', basicColor}, (fun(Target_N78052) -&gt; (erlang:get({Target_N78052, '$class'})):getAndOrCreate(Target_N78052, erlang:get({local, ?MODULE, 'N71248', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N71248', basicColor})),
        (fun(Target_N78189) -&gt; (erlang:get({Target_N78189, '$class'})):setWidth(Target_N78189, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo'})),
        (fun(Target_N78256) -&gt; (erlang:get({Target_N78256, '$class'})):setHeight(Target_N78256, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name11"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite11 = (fun(Target_N78540) -&gt; (erlang:get({Target_N78540, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N78540, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORENUM_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite11, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite11)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite11 = ((fun(Target_N78687) -&gt; (erlang:get({Target_N78687, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N78687, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORENUM_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite11, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite11)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo'}, (fun(Target_N78825) -&gt; (erlang:get({Target_N78825, '$class'})):getRectangle(Target_N78825, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORENUM_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N78886) -&gt; (erlang:get({Target_N78886, '$class'})):getRectangleArrayOfArrays(Target_N78886, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'SCORENUM_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N71248', colorAsInt}, (fun(Target_N78990) -&gt; (erlang:get({Target_N78990, '$class'})):getARGB(Target_N78990, 255, 255, 255, 255) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N71248', basicColor}, (fun(Target_N79045) -&gt; (erlang:get({Target_N79045, '$class'})):getAndOrCreate(Target_N79045, erlang:get({local, ?MODULE, 'N71248', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N71248', basicColor})),
        (fun(Target_N79182) -&gt; (erlang:get({Target_N79182, '$class'})):setWidth(Target_N79182, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo'})),
        (fun(Target_N79249) -&gt; (erlang:get({Target_N79249, '$class'})):setHeight(Target_N79249, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name12"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite12 = (fun(Target_N79533) -&gt; (erlang:get({Target_N79533, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N79533, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite12, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite12)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite12 = ((fun(Target_N79680) -&gt; (erlang:get({Target_N79680, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N79680, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite12, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite12)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo'}, (fun(Target_N79818) -&gt; (erlang:get({Target_N79818, '$class'})):getRectangle(Target_N79818, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N79879) -&gt; (erlang:get({Target_N79879, '$class'})):getRectangleArrayOfArrays(Target_N79879, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name13"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite13 = (fun(Target_N80195) -&gt; (erlang:get({Target_N80195, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N80195, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMB_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite13, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite13)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite13 = ((fun(Target_N80342) -&gt; (erlang:get({Target_N80342, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N80342, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMB_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite13, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite13)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo'}, (fun(Target_N80480) -&gt; (erlang:get({Target_N80480, '$class'})):getRectangle(Target_N80480, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMB_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N80541) -&gt; (erlang:get({Target_N80541, '$class'})):getRectangleArrayOfArrays(Target_N80541, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMB_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name14"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite14 = (fun(Target_N80853) -&gt; (erlang:get({Target_N80853, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N80853, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'COUNT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite14, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite14)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite14 = ((fun(Target_N81000) -&gt; (erlang:get({Target_N81000, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N81000, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'COUNT_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite14, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite14)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo'}, (fun(Target_N81138) -&gt; (erlang:get({Target_N81138, '$class'})):getRectangle(Target_N81138, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'COUNT_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N81199) -&gt; (erlang:get({Target_N81199, '$class'})):getRectangleArrayOfArrays(Target_N81199, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'COUNT_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N71248', colorAsInt}, (fun(Target_N81303) -&gt; (erlang:get({Target_N81303, '$class'})):getARGB(Target_N81303, 255, 255, 255, 255) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N71248', basicColor}, (fun(Target_N81358) -&gt; (erlang:get({Target_N81358, '$class'})):getAndOrCreate(Target_N81358, erlang:get({local, ?MODULE, 'N71248', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N71248', basicColor})),
        (fun(Target_N81495) -&gt; (erlang:get({Target_N81495, '$class'})):setWidth(Target_N81495, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo'})),
        (fun(Target_N81562) -&gt; (erlang:get({Target_N81562, '$class'})):setHeight(Target_N81562, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name15"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite15 = (fun(Target_N81846) -&gt; (erlang:get({Target_N81846, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N81846, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMBTEXTNUM_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite15, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite15)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite15 = ((fun(Target_N81993) -&gt; (erlang:get({Target_N81993, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N81993, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite15, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite15)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo'}, (fun(Target_N82131) -&gt; (erlang:get({Target_N82131, '$class'})):getRectangle(Target_N82131, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMBTEXTNUM_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N82192) -&gt; (erlang:get({Target_N82192, '$class'})):getRectangleArrayOfArrays(Target_N82192, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BOMBTEXTNUM_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N71248', colorAsInt}, (fun(Target_N82296) -&gt; (erlang:get({Target_N82296, '$class'})):getARGB(Target_N82296, 255, 255, 255, 255) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N71248', basicColor}, (fun(Target_N82351) -&gt; (erlang:get({Target_N82351, '$class'})):getAndOrCreate(Target_N82351, erlang:get({local, ?MODULE, 'N71248', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N71248', basicColor})),
        (fun(Target_N82488) -&gt; (erlang:get({Target_N82488, '$class'})):setWidth(Target_N82488, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo'})),
        (fun(Target_N82555) -&gt; (erlang:get({Target_N82555, '$class'})):setHeight(Target_N82555, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name16"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite16 = (fun(Target_N82839) -&gt; (erlang:get({Target_N82839, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N82839, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BASE_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite16, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite16)),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite16 = ((fun(Target_N82986) -&gt; (erlang:get({Target_N82986, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N82986, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BASE_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite16, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite16)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo'}, (fun(Target_N83124) -&gt; (erlang:get({Target_N83124, '$class'})):getRectangle(Target_N83124, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BASE_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N83185) -&gt; (erlang:get({Target_N83185, '$class'})):getRectangleArrayOfArrays(Target_N83185, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BASE_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name1"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        (fun(Target_N83479) -&gt; (erlang:get({Target_N83479, '$class'})):add(Target_N83479, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList'})),
        (fun(Target_N83520) -&gt; (erlang:get({Target_N83520, '$class'})):add(Target_N83520, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList'})),
        (fun(Target_N83557) -&gt; (erlang:get({Target_N83557, '$class'})):add(Target_N83557, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory'})) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerFactoryList'})),
        (fun(Target_N83594) -&gt; (erlang:get({Target_N83594, '$class'})):putF(Target_N83594, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name11"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name12"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name15"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4
%objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$name1"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name16"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'PointFactory':getInstance()),
    erlang:put({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':new()),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo', undefined),
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays', undefined),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory'}, erlang:get(allbinary_java:static_key('NullGDGameLayerFactory', 'NULL_GD_GAME_LAYER_FACTORY'))),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        (fun(Target_N68901) -&gt; (erlang:get({Target_N68901, '$class'})):putF(Target_N68901, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Scale = (fun(Target_N68987) -&gt; (erlang:get({Target_N68987, '$class'})):getScaleThreed(Target_N68987, erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale})) end)('GDConfig':getInstance()),
        (fun(Target_N69053) -&gt; (erlang:get({Target_N69053, '$class'})):init(Target_N69053, 1) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({local, ?MODULE, 'N68866', colorAsInt}, 0),
        erlang:put({local, ?MODULE, 'N68866', basicColor}, undefined),
        Size = 0,
        AnimationInterfaceFactoryInterfaceComposite1 = (fun(Target_N69182) -&gt; (erlang:get({Target_N69182, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N69182, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite1, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite1)),
        BaseAnimationInterfaceFactoryInterfaceComposite1 = ((fun(Target_N69329) -&gt; (erlang:get({Target_N69329, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N69329, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({BaseAnimationInterfaceFactoryInterfaceComposite1, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(BaseAnimationInterfaceFactoryInterfaceComposite1)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo'}, (fun(Target_N69467) -&gt; (erlang:get({Target_N69467, '$class'})):getRectangle(Target_N69467, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N69528) -&gt; (erlang:get({Target_N69528, '$class'})):getRectangleArrayOfArrays(Target_N69528, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'BACKGROUND_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerFactory'}, 'GDCustomGameLayerFactory':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name2"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleArrayOfArrays'}), 'GDRotationBehaviorFactory':getInstance())),
        AnimationInterfaceFactoryInterfaceComposite2 = (fun(Target_N69840) -&gt; (erlang:get({Target_N69840, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N69840, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'TITLE_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite2, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite2)),
        BaseAnimationInterfaceFactoryInterfaceComposite2 = ((fun(Target_N69987) -&gt; (erlang:get({Target_N69987, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N69987, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'TITLE_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({BaseAnimationInterfaceFactoryInterfaceComposite2, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(BaseAnimationInterfaceFactoryInterfaceComposite2)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo'}, (fun(Target_N70125) -&gt; (erlang:get({Target_N70125, '$class'})):getRectangle(Target_N70125, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'TITLE_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N70186) -&gt; (erlang:get({Target_N70186, '$class'})):getRectangleArrayOfArrays(Target_N70186, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'TITLE_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68866', colorAsInt}, (fun(Target_N70290) -&gt; (erlang:get({Target_N70290, '$class'})):getARGB(Target_N70290, 255, 178, 0, 0) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N68866', basicColor}, (fun(Target_N70345) -&gt; (erlang:get({Target_N70345, '$class'})):getAndOrCreate(Target_N70345, erlang:get({local, ?MODULE, 'N68866', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N68866', basicColor})),
        (fun(Target_N70482) -&gt; (erlang:get({Target_N70482, '$class'})):setWidth(Target_N70482, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo'})),
        (fun(Target_N70549) -&gt; (erlang:get({Target_N70549, '$class'})):setHeight(Target_N70549, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name3"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite3 = (fun(Target_N70833) -&gt; (erlang:get({Target_N70833, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N70833, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite3, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite3)),
        BaseAnimationInterfaceFactoryInterfaceComposite3 = ((fun(Target_N70980) -&gt; (erlang:get({Target_N70980, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N70980, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({BaseAnimationInterfaceFactoryInterfaceComposite3, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(BaseAnimationInterfaceFactoryInterfaceComposite3)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo'}, (fun(Target_N71118) -&gt; (erlang:get({Target_N71118, '$class'})):getRectangle(Target_N71118, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N71179) -&gt; (erlang:get({Target_N71179, '$class'})):getRectangleArrayOfArrays(Target_N71179, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68866', colorAsInt}, (fun(Target_N71283) -&gt; (erlang:get({Target_N71283, '$class'})):getARGB(Target_N71283, 255, 250, 251, 133) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N68866', basicColor}, (fun(Target_N71338) -&gt; (erlang:get({Target_N71338, '$class'})):getAndOrCreate(Target_N71338, erlang:get({local, ?MODULE, 'N68866', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N68866', basicColor})),
        (fun(Target_N71475) -&gt; (erlang:get({Target_N71475, '$class'})):setWidth(Target_N71475, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo'})),
        (fun(Target_N71542) -&gt; (erlang:get({Target_N71542, '$class'})):setHeight(Target_N71542, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name4"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite4 = (fun(Target_N71826) -&gt; (erlang:get({Target_N71826, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N71826, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION2_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite4, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite4)),
        BaseAnimationInterfaceFactoryInterfaceComposite4 = ((fun(Target_N71973) -&gt; (erlang:get({Target_N71973, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N71973, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION2_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({BaseAnimationInterfaceFactoryInterfaceComposite4, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(BaseAnimationInterfaceFactoryInterfaceComposite4)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo'}, (fun(Target_N72111) -&gt; (erlang:get({Target_N72111, '$class'})):getRectangle(Target_N72111, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION2_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N72172) -&gt; (erlang:get({Target_N72172, '$class'})):getRectangleArrayOfArrays(Target_N72172, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION2_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68866', colorAsInt}, (fun(Target_N72276) -&gt; (erlang:get({Target_N72276, '$class'})):getARGB(Target_N72276, 255, 145, 218, 76) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N68866', basicColor}, (fun(Target_N72331) -&gt; (erlang:get({Target_N72331, '$class'})):getAndOrCreate(Target_N72331, erlang:get({local, ?MODULE, 'N68866', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N68866', basicColor})),
        (fun(Target_N72468) -&gt; (erlang:get({Target_N72468, '$class'})):setWidth(Target_N72468, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo'})),
        (fun(Target_N72535) -&gt; (erlang:get({Target_N72535, '$class'})):setHeight(Target_N72535, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name5"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, Scale)),
        AnimationInterfaceFactoryInterfaceComposite5 = (fun(Target_N72819) -&gt; (erlang:get({Target_N72819, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N72819, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1B_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}, (erlang:get({AnimationInterfaceFactoryInterfaceComposite5, '$class'})):getAnimationInterfaceFactoryInterfaceArray(AnimationInterfaceFactoryInterfaceComposite5)),
        BaseAnimationInterfaceFactoryInterfaceComposite5 = ((fun(Target_N72966) -&gt; (erlang:get({Target_N72966, '$class'})):getBasicAnimationInterfaceFactoryInstance(Target_N72966, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}, (erlang:get({BaseAnimationInterfaceFactoryInterfaceComposite5, '$class'})):getBasicAnimationInterfaceFactoryInterfaceArray(BaseAnimationInterfaceFactoryInterfaceComposite5)),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo'}, (fun(Target_N73104) -&gt; (erlang:get({Target_N73104, '$class'})):getRectangle(Target_N73104, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1B_RECTANGLE_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays'}, (fun(Target_N73165) -&gt; (erlang:get({Target_N73165, '$class'})):getRectangleArrayOfArrays(Target_N73165, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), 'INSTRUCTION1B_ANIMATION_NAME'})) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68866', colorAsInt}, (fun(Target_N73269) -&gt; (erlang:get({Target_N73269, '$class'})):getARGB(Target_N73269, 255, 250, 251, 133) end)(erlang:get({This, 'basicColorUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        erlang:put({local, ?MODULE, 'N68866', basicColor}, (fun(Target_N73324) -&gt; (erlang:get({Target_N73324, '$class'})):getAndOrCreate(Target_N73324, erlang:get({local, ?MODULE, 'N68866', colorAsInt})) end)(erlang:get({This, 'smallBasicColorCacheFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}))),
        </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory = array:get(0, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'})),
        erlang:put({</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, basicColor}, erlang:get({local, ?MODULE, 'N68866', basicColor})),
        (fun(Target_N73461) -&gt; (erlang:get({Target_N73461, '$class'})):setWidth(Target_N73461, trunc((((erlang:get({</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, '$class'})):getWidth(</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory) / Scale)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo'})),
        (fun(Target_N73528) -&gt; (erlang:get({Target_N73528, '$class'})):setHeight(Target_N73528, trunc(((erlang:get({</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, '$class'})):getHeight(</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory)))) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo'})),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerFactory'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4':new('NullAnimationFactory':getFactoryInstance(), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList'}), erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList'}), array:from_list([erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources'}), '</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface'})]), </xsl:text><xsl:value-of select="$name6"/><xsl:text>BehaviorList, erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>LayerInfo'}), erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleArrayOfArrays'}), 'GDAnimationBehaviorBaseFactory':getInstance(), </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, Scale)),
        (fun(Target_N73794) -&gt; (erlang:get({Target_N73794, '$class'})):putF(Target_N73794, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name3"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_1'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name4"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_2'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name5"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_3'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


% GD_MODULE GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4
%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4').
-allbinary_package('org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) -&gt;
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory'}, </xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -&gt; (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, '</xsl:text><xsl:value-of select="$name6"/><xsl:text>CustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources_Anon_init_4'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -&gt; (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -&gt; (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[16]/name"/>
<xsl:variable name="name2" select="$scene/objects[1]/name"/>
<xsl:variable name="name3" select="$scene/objects[2]/name"/>
<xsl:variable name="name4" select="$scene/objects[3]/name"/>
<xsl:variable name="name5" select="$scene/objects[4]/name"/>
<xsl:variable name="name6" select="$scene/objects[5]/name"/>
<xsl:variable name="name7" select="$scene/objects[6]/name"/>
<xsl:variable name="name8" select="$scene/objects[7]/name"/>
<xsl:variable name="name9" select="$scene/objects[8]/name"/>
<xsl:variable name="name10" select="$scene/objects[9]/name"/>
<xsl:variable name="name11" select="$scene/objects[10]/name"/>
<xsl:variable name="name12" select="$scene/objects[11]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[14]/name"/>
<xsl:variable name="name16" select="$scene/objects[15]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
