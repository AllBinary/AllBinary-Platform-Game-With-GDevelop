<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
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
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.logic.NullUtil

-module('GDGlobalsGDResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'basicColorUtil_pGDGlobalsGDResources'}, 'BasicColorUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGDGlobalsGDResources'}, 'PointFactory':getInstance()),
    erlang:put({This, 'smallBasicColorCacheFactory_pGDGlobalsGDResources'}, 'SmallBasicColorCacheFactory':getInstance()),
    erlang:put({This, 'gdUtil_pGDGlobalsGDResources'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGDGlobalsGDResources'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGDGlobalsGDResources'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGDGlobalsGDResources'}, 'GDGlobalSpecialAnimationResources':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources'}, 'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':new()),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GDGlobalsGDResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GDGlobalsGDResources', instance), 'GDGlobalsGDResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GDGlobalsGDResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGlobalsGDResources', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        (fun(Target_N67470) -&gt; (erlang:get({Target_N67470, '$class'})):putF(Target_N67470, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67435', isThreed}, false),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N67435', isThreed}, true);
            false -&gt; ok
        end,
        (fun(Target_N67775) -&gt; (erlang:get({Target_N67775, '$class'})):init(Target_N67775, (-1)) end)(erlang:get({This, 'animationInterfaceFactoryInterfaceFactory_pGDGlobalsGDResources'})),
        Scale = (fun(Target_N67825) -&gt; (erlang:get({Target_N67825, '$class'})):getGameScale(Target_N67825, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        ColorAsInt = 0,
        erlang:put({local, ?MODULE, 'N67435', basicColor}, undefined),
        Size = 0,
        (fun(Target_N67964) -&gt; (erlang:get({Target_N67964, '$class'})):putF(Target_N67964, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
