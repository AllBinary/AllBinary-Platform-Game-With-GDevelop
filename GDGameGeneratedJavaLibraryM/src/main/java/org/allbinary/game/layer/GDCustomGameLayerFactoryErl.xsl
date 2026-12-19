<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.special.GDCustomCollidableBehavior
% import org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil

-module('GDCustomGameLayerFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDGameLayerFactory', Function, Arguments).

init_fields(This) -&gt;
    allbinary_java:init_field(This, 'primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory', undefined),
    allbinary_java:init_field(This, 'width_pGDCustomGameLayerFactory', 0),
    allbinary_java:init_field(This, 'height_pGDCustomGameLayerFactory', 0),
    ok.


new(PrimitiveDrawingAnimationFactory, GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PrimitiveDrawingAnimationFactory, GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory),
    This.

'$init'(This, PrimitiveDrawingAnimationFactory, GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined) -&gt;
        'GDGameLayerFactory':'$init'(This, GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, AnimationBehaviorFactory, true),
        init_fields(This),
        erlang:put({This, 'primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory'}, PrimitiveDrawingAnimationFactory),
        erlang:put({This, 'width_pGDCustomGameLayerFactory'}, (erlang:get({LayerInfo, '$class'})):getWidth(LayerInfo)),
        erlang:put({This, 'height_pGDCustomGameLayerFactory'}, (erlang:get({LayerInfo, '$class'})):getHeight(LayerInfo)).

% throws Exception
create(This, LayoutIndex, Name, GdObject, ScaleX, ScaleY, CollidableBehavior) when is_integer(LayoutIndex), (is_list(Name) orelse Name =:= undefined), is_number(ScaleX), is_number(ScaleY) -&gt;
        case (not lists:prefix(erlang:get({GdObject, name}), Name)) of
            true -&gt;
            StringUtil = 'StringUtil':getInstance(),
            (fun(Target_N66792) -&gt; (erlang:get({Target_N66792, '$class'})):put(Target_N66792, (fun(Target_N66812) -&gt; (erlang:get({Target_N66812, '$class'})):toString(Target_N66812) end)((fun(Target_N66819) -&gt; (erlang:get({Target_N66819, '$class'})):append(Target_N66819, (erlang:get({StringUtil, '$class'})):toString(StringUtil, array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})))) end)((fun(Target_N66826) -&gt; (erlang:get({Target_N66826, '$class'})):append(Target_N66826, " animationInterfaceFactoryInterfaceArray[0]: ") end)((fun(Target_N66833) -&gt; (erlang:get({Target_N66833, '$class'})):appendint(Target_N66833, array:size(erlang:get({This, animationInterfaceFactoryInterfaceArray}))) end)((fun(Target_N66840) -&gt; (erlang:get({Target_N66840, '$class'})):append(Target_N66840, " animationInterfaceFactoryInterfaceArray size: ") end)((fun(Target_N66847) -&gt; (erlang:get({Target_N66847, '$class'})):append(Target_N66847, erlang:get({GdObject, name})) end)((fun(Target_N66854) -&gt; (erlang:get({Target_N66854, '$class'})):append(Target_N66854, " 0GDObject name: ") end)((fun(Target_N66861) -&gt; (erlang:get({Target_N66861, '$class'})):append(Target_N66861, Name) end)('StringMaker':new())))))))), This, "create", {'Exception'}) end)(erlang:get({This, logUtil}));
            false -&gt; ok
        end,
        GdObjectWidth = (erlang:get({GdObject, '$class'})):'Width'(GdObject, undefined),
        GdObjectHeight = (erlang:get({GdObject, '$class'})):'Height'(GdObject, undefined),
        case (((GdObjectWidth =/= 0) andalso (GdObjectHeight =/= 0)) andalso (((erlang:get({This, 'width_pGDCustomGameLayerFactory'}) =/= GdObjectWidth) orelse (erlang:get({This, 'height_pGDCustomGameLayerFactory'}) =/= GdObjectHeight)))) of
            true -&gt;
            (fun(Target_N67324) -&gt; (erlang:get({Target_N67324, '$class'})):setWidth(Target_N67324, GdObjectWidth) end)(erlang:get({This, layerInfo})),
            (fun(Target_N67358) -&gt; (erlang:get({Target_N67358, '$class'})):setHeight(Target_N67358, GdObjectHeight) end)(erlang:get({This, layerInfo}));
            false -&gt;
            (fun(Target_N67243) -&gt; (erlang:get({Target_N67243, '$class'})):setWidth(Target_N67243, erlang:get({This, 'width_pGDCustomGameLayerFactory'})) end)(erlang:get({This, layerInfo})),
            (fun(Target_N67280) -&gt; (erlang:get({Target_N67280, '$class'})):setHeight(Target_N67280, erlang:get({This, 'height_pGDCustomGameLayerFactory'})) end)(erlang:get({This, layerInfo}))
        end,
        Rectangle = (erlang:get({This, '$class'})):init(This, GdObject, ScaleX, ScaleY),
        GameLayer = 'GDCustomGameLayer':new(LayoutIndex, (fun(Target_N67508) -&gt; (erlang:get({Target_N67508, '$class'})):getInstance(Target_N67508, 0) end)(erlang:get({This, 'primitiveDrawingAnimationFactory_pGDCustomGameLayerFactory'})), erlang:get({This, gameLayerList}), erlang:get({This, gameLayerDestroyedList}), erlang:get({This, behaviorList}), erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), erlang:get({This, groupInterface}), Name, erlang:get({This, animationInterfaceFactoryInterfaceArray}), erlang:get({This, proceduralAnimationInterfaceFactoryInterfaceArray}), Rectangle, erlang:get({This, rectangleArrayOfArrays}), GdObject, (fun(Target_N67651) -&gt; (erlang:get({Target_N67651, '$class'})):create(Target_N67651) end)(erlang:get({This, animationBehaviorFactory})), erlang:get({This, resetAnimationBehavior})),
        case (erlang:get({GameLayer, '$class'})):hasCollisionMask(GameLayer) of
            true -&gt;
            (erlang:get({GameLayer, '$class'})):setCollidableInferface(GameLayer, 'GDCustomMaskCollidableBehavior':new(CollidableBehavior, true));
            false -&gt;
            (erlang:get({GameLayer, '$class'})):setCollidableInferface(GameLayer, 'GDCustomCollidableBehavior':new(CollidableBehavior, true))
        end,
        GameLayer;
create(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) -&gt;
    'GDGameLayerFactory':create(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) -&gt;
        (erlang:get({GdObject, '$class'})):updateScale(GdObject, ScaleX, ScaleY),
        Rectangle = 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), trunc((((fun(Target_N68145) -&gt; (erlang:get({Target_N68145, '$class'})):getWidth(Target_N68145) end)(erlang:get({This, layerInfo})) * ScaleX))), trunc((((fun(Target_N68189) -&gt; (erlang:get({Target_N68189, '$class'})):getHeight(Target_N68189) end)(erlang:get({This, layerInfo})) * ScaleY)))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) -&gt;
    'GDGameLayerFactory':init(This, Argument1, Argument2, Argument3).

</xsl:text>
</xsl:template></xsl:stylesheet>
