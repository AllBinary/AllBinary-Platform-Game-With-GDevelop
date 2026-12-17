%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layout
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.behavior.GDBehavior
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.NoDecimalTrigTable
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonLabels

-module('GDObject').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'noDecimalTrigTable_pGDObject'}, 'NoDecimalTrigTable':getInstance()),
    erlang:put({This, initialVariables}, 'GDInitialVariables':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, type, undefined),
    erlang:put({This, behaviorArray}, array:new(erlang:get({'GDBehaviorUtil':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This, isBehaviorEnabledArray}, array:new(10, {default, false})),
    erlang:put({This, hasBehaviorArray}, array:new(10, {default, false})),
    allbinary_java:init_field(This, 'offsetBehavior_pGDObject', undefined),
    allbinary_java:init_field(This, xP, 0),
    allbinary_java:init_field(This, yP, 0),
    allbinary_java:init_field(This, zOrder, 0),
    allbinary_java:init_field(This, rotationP, 0.0),
    allbinary_java:init_field(This, rotationZP, 0.0),
    allbinary_java:init_field(This, angleP, 0),
    allbinary_java:init_field(This, movement_angle, 0),
    erlang:put({This, scaleX}, 1.0),
    erlang:put({This, scaleY}, 1.0),
    erlang:put({This, initScaleX}, 1.0),
    erlang:put({This, initScaleY}, 1.0),
    erlang:put({This, customScale}, 1.0),
    allbinary_java:init_field(This, animation, 0),
    erlang:put({This, timeScale}, 1.0),
    erlang:put({This, opacity}, 255.0),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    allbinary_java:init_field(This, widthAtInitialScale, 0),
    allbinary_java:init_field(This, heightAtInitialScale, 0),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, 'halfWidth_pGDObject', 0),
    allbinary_java:init_field(This, 'halfHeight_pGDObject', 0),
    allbinary_java:init_field(This, updateSinceSetAngle, false),
    erlang:put({This, forceAngle}, 0),
    erlang:put({This, 'offsetX_pGDObject'}, (fun(Target_N69259) -> (erlang:get({Target_N69259, '$class'})):getInverseScale(Target_N69259) end)('GDConfig':getInstance())),
    erlang:put({This, 'offsetY_pGDObject'}, 1.00),
    ok.


new(Width, Height, Name, Type) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, Name, Type),
    This.

'$init'(This, Width, Height, Name, Type) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, type}, Type),
        (erlang:get({This, '$class'})):updateSize(This, Width, Height),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true ->
            erlang:put({This, 'offsetBehavior_pGDObject'}, 'BaseOffsetBehavior':getInstance());
            false ->
            erlang:put({This, 'offsetBehavior_pGDObject'}, 'OffsetBehavior':getInstance())
        end.

set(This, Unknown, X, Y, ZOrder) when (is_list(Unknown) orelse Unknown =:= undefined), is_integer(X), is_integer(Y), is_integer(ZOrder) ->
        erlang:put({This, xP}, X),
        erlang:put({This, yP}, Y),
        erlang:put({This, zOrder}, ZOrder).

updateScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        erlang:put({This, initScaleX}, ScaleX),
        erlang:put({This, initScaleY}, ScaleY),
        (erlang:get({This, '$class'})):updateSize(This, trunc(((float(erlang:get({This, width})) * ScaleX))), trunc(((float(erlang:get({This, height})) * ScaleY)))).

updateSize(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        erlang:put({This, 'halfWidth_pGDObject'}, (Width div 2)),
        erlang:put({This, 'halfHeight_pGDObject'}, (Height div 2)).

'ForceAngle'(This) ->
        erlang:get({This, forceAngle}).

getAnimationFromIndex(This, Index) when is_integer(Index) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) ->
        erlang:error({'RuntimeException'}).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) ->
        false.

'Width'(This, GraphicsCanBeNull) ->
        erlang:get({This, width}).

'Height'(This, GraphicsCanBeNull) ->
        erlang:get({This, height}).

setX(This, X) when is_number(X) ->
        (erlang:get({This, '$class'})):setX(This, trunc(X));
setX(This, X) when is_integer(X) ->
        erlang:put({This, xP}, X).


setY(This, Y) when is_number(Y) ->
        (erlang:get({This, '$class'})):setY(This, trunc(Y));
setY(This, Y) when is_integer(Y) ->
        erlang:put({This, yP}, Y).


'X'(This) ->
        erlang:get({This, xP}).

'Y'(This) ->
        erlang:get({This, yP}).

'X2'(This) ->
        (erlang:get({This, xP}) + erlang:get({This, width})).

'Y2'(This) ->
        (erlang:get({This, yP}) + erlang:get({This, height})).

'PointX'(This, Point) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69328'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69328'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69328', adjustedAngle}]] end,
        try
        erlang:put({local, ?MODULE, 'N69328', adjustedAngle}, erlang:get({This, angleP})),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69328', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N69328', adjustedAngle}, (erlang:get({local, ?MODULE, 'N69328', adjustedAngle}) - 360)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69328', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N69328', adjustedAngle}, (erlang:get({local, ?MODULE, 'N69328', adjustedAngle}) + 360)),
            Loop();
        false -> ok end end)(),
        X = allbinary_java:divide(trunc((((fun(Target_N69500) -> (erlang:get({Target_N69500, '$class'})):cos(Target_N69500, erlang:get({local, ?MODULE, 'N69328', adjustedAngle})) end)(erlang:get({This, 'noDecimalTrigTable_pGDObject'})) * ((((erlang:get({Point, '$class'})):getX(Point) - erlang:get({This, 'halfWidth_pGDObject'})) - ((erlang:get({This, 'halfWidth_pGDObject'}) div 2))))))), erlang:get({erlang:get({This, 'noDecimalTrigTable_pGDObject'}), 'SCALE'})),
        trunc((((float(erlang:get({This, xP})) + ((float(X) * erlang:get({This, 'offsetX_pGDObject'})))) + (fun(Target_N69691) -> (erlang:get({Target_N69691, '$class'})):'PointX'(Target_N69691, erlang:get({This, 'halfWidth_pGDObject'})) end)(erlang:get({This, 'offsetBehavior_pGDObject'})))))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69328'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

'PointY'(This, Point) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69785'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69785'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69785', adjustedAngle}, {local, ?MODULE, 'N69785', y}, {local, ?MODULE, 'N69785', y}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N69785', adjustedAngle}, erlang:get({This, angleP})),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69785', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N69785', adjustedAngle}, (erlang:get({local, ?MODULE, 'N69785', adjustedAngle}) - 360)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69785', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N69785', adjustedAngle}, (erlang:get({local, ?MODULE, 'N69785', adjustedAngle}) + 360)),
            Loop();
        false -> ok end end)(),
        case ((erlang:get({Point, '$class'})):getX(Point) > erlang:get({This, 'halfWidth_pGDObject'})) of
            true ->
            erlang:put({local, ?MODULE, 'N69785', y}, allbinary_java:divide(trunc((((fun(Target_N70257) -> (erlang:get({Target_N70257, '$class'})):sin(Target_N70257, erlang:get({local, ?MODULE, 'N69785', adjustedAngle})) end)(erlang:get({This, 'noDecimalTrigTable_pGDObject'})) * (((erlang:get({Point, '$class'})):getY(Point) - ((erlang:get({This, 'halfHeight_pGDObject'}) div 2))))))), erlang:get({erlang:get({This, 'noDecimalTrigTable_pGDObject'}), 'SCALE'}))),
            throw({'$return', trunc((((float(erlang:get({This, yP})) + ((float(erlang:get({local, ?MODULE, 'N69785', y})) * erlang:get({This, 'offsetY_pGDObject'})))) + (fun(Target_N70432) -> (erlang:get({Target_N70432, '$class'})):'PointY'(Target_N70432, erlang:get({This, 'halfHeight_pGDObject'})) end)(erlang:get({This, 'offsetBehavior_pGDObject'})))))});
            false ->
            erlang:put({local, ?MODULE, 'N69785', y}, allbinary_java:divide(trunc((((fun(Target_N69997) -> (erlang:get({Target_N69997, '$class'})):sin(Target_N69997, erlang:get({local, ?MODULE, 'N69785', adjustedAngle})) end)(erlang:get({This, 'noDecimalTrigTable_pGDObject'})) * (-((erlang:get({Point, '$class'})):getY(Point) - ((erlang:get({This, 'halfHeight_pGDObject'}) div 2))))))), erlang:get({erlang:get({This, 'noDecimalTrigTable_pGDObject'}), 'SCALE'}))),
            throw({'$return', trunc((((float(erlang:get({This, yP})) + ((float(erlang:get({local, ?MODULE, 'N69785', y})) * erlang:get({This, 'offsetY_pGDObject'})))) + (fun(Target_N70177) -> (erlang:get({Target_N70177, '$class'})):'PointY'(Target_N70177, erlang:get({This, 'halfHeight_pGDObject'})) end)(erlang:get({This, 'offsetBehavior_pGDObject'})))))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69785'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setAngle(This, Angle) when is_integer(Angle) ->
        erlang:put({This, angleP}, Angle).

setAngle(This, Angle, GameLayer) when is_integer(Angle) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70601'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70601'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70601', adjustedAngle}]] end,
        try
        erlang:put({This, updateSinceSetAngle}, false),
        erlang:put({local, ?MODULE, 'N70601', adjustedAngle}, Angle),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N70601', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N70601', adjustedAngle}, (erlang:get({local, ?MODULE, 'N70601', adjustedAngle}) - 360)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N70601', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N70601', adjustedAngle}, (erlang:get({local, ?MODULE, 'N70601', adjustedAngle}) + 360)),
            Loop();
        false -> ok end end)(),
        erlang:put({This, angleP}, erlang:get({local, ?MODULE, 'N70601', adjustedAngle})),
        (erlang:get({GameLayer, '$class'})):setRotation(GameLayer, erlang:get({local, ?MODULE, 'N70601', adjustedAngle}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70601'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

'Angle'(This, GameLayer) ->
        erlang:get({This, angleP}).

'Angle'(This) ->
        erlang:get({This, angleP}).

'Variable'(This, Value) when is_integer(Value) ->
        Value;
'Variable'(This, Value) when is_number(Value) ->
        Value.


'VariableChildCount'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array)
% unreachable Java overload VariableChildCount(ArrayType array) has the same guards as an earlier clause
.

'VariableChildCount___3I'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).

'VariableChildCount___3LString_2'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        array:size(Array).


'ObjectName'(This) ->
        erlang:get({This, name}).

reset(This) ->
        ok.

getBehavior(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({This, behaviorArray})).

toShortString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        GdObjectStrings = 'GDObjectStrings':getInstance(),
        PositionStrings = 'PositionStrings':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuilder = 'StringMaker':new(),
        (fun(Target_N71699) -> (erlang:get({Target_N71699, '$class'})):toString(Target_N71699) end)((fun(Target_N71706) -> (erlang:get({Target_N71706, '$class'})):appendint(Target_N71706, erlang:get({This, height})) end)((fun(Target_N71713) -> (erlang:get({Target_N71713, '$class'})):append(Target_N71713, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N71720) -> (erlang:get({Target_N71720, '$class'})):appendint(Target_N71720, erlang:get({This, width})) end)((fun(Target_N71727) -> (erlang:get({Target_N71727, '$class'})):append(Target_N71727, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N71734) -> (erlang:get({Target_N71734, '$class'})):appendint(Target_N71734, erlang:get({This, yP})) end)((fun(Target_N71741) -> (erlang:get({Target_N71741, '$class'})):append(Target_N71741, erlang:get({PositionStrings, 'Y_LABEL'})) end)((fun(Target_N71748) -> (erlang:get({Target_N71748, '$class'})):appendint(Target_N71748, erlang:get({This, xP})) end)((fun(Target_N71755) -> (erlang:get({Target_N71755, '$class'})):append(Target_N71755, erlang:get({PositionStrings, 'X_LABEL'})) end)((fun(Target_N71762) -> (erlang:get({Target_N71762, '$class'})):append(Target_N71762, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N71769) -> (erlang:get({Target_N71769, '$class'})):append(Target_N71769, erlang:get({This, name})) end)((fun(Target_N71776) -> (erlang:get({Target_N71776, '$class'})):append(Target_N71776, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({GdObjectStrings, 'GDOBJECT'})))))))))))))).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        GraphicsStrings = 'GraphicsStrings':getInstance(),
        PositionStrings = 'PositionStrings':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        GdObjectStrings = 'GDObjectStrings':getInstance(),
        StringBuilder = 'StringMaker':new(),
        (fun(Target_N72352) -> (erlang:get({Target_N72352, '$class'})):toString(Target_N72352) end)((fun(Target_N72359) -> (erlang:get({Target_N72359, '$class'})):appendfloat(Target_N72359, erlang:get({This, opacity})) end)((fun(Target_N72366) -> (erlang:get({Target_N72366, '$class'})):append(Target_N72366, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N72373) -> (erlang:get({Target_N72373, '$class'})):append(Target_N72373, erlang:get({GraphicsStrings, 'OPACITY'})) end)((fun(Target_N72380) -> (erlang:get({Target_N72380, '$class'})):append(Target_N72380, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72387) -> (erlang:get({Target_N72387, '$class'})):appendfloat(Target_N72387, erlang:get({This, rotationP})) end)((fun(Target_N72394) -> (erlang:get({Target_N72394, '$class'})):append(Target_N72394, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N72401) -> (erlang:get({Target_N72401, '$class'})):append(Target_N72401, erlang:get({GraphicsStrings, 'ROTATION'})) end)((fun(Target_N72408) -> (erlang:get({Target_N72408, '$class'})):append(Target_N72408, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72415) -> (erlang:get({Target_N72415, '$class'})):appendint(Target_N72415, erlang:get({This, movement_angle})) end)((fun(Target_N72422) -> (erlang:get({Target_N72422, '$class'})):append(Target_N72422, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N72429) -> (erlang:get({Target_N72429, '$class'})):append(Target_N72429, erlang:get({GraphicsStrings, 'MOVEMENT_ANGLE'})) end)((fun(Target_N72436) -> (erlang:get({Target_N72436, '$class'})):append(Target_N72436, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72443) -> (erlang:get({Target_N72443, '$class'})):appendint(Target_N72443, erlang:get({This, angleP})) end)((fun(Target_N72450) -> (erlang:get({Target_N72450, '$class'})):append(Target_N72450, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N72457) -> (erlang:get({Target_N72457, '$class'})):append(Target_N72457, erlang:get({GraphicsStrings, 'ANGLE'})) end)((fun(Target_N72464) -> (erlang:get({Target_N72464, '$class'})):append(Target_N72464, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72471) -> (erlang:get({Target_N72471, '$class'})):appendint(Target_N72471, erlang:get({This, animation})) end)((fun(Target_N72478) -> (erlang:get({Target_N72478, '$class'})):append(Target_N72478, erlang:get({GraphicsStrings, 'ANIMATION'})) end)((fun(Target_N72485) -> (erlang:get({Target_N72485, '$class'})):append(Target_N72485, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72492) -> (erlang:get({Target_N72492, '$class'})):appendint(Target_N72492, erlang:get({This, 'halfHeight_pGDObject'})) end)((fun(Target_N72499) -> (erlang:get({Target_N72499, '$class'})):append(Target_N72499, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N72506) -> (erlang:get({Target_N72506, '$class'})):append(Target_N72506, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72513) -> (erlang:get({Target_N72513, '$class'})):appendint(Target_N72513, erlang:get({This, 'halfWidth_pGDObject'})) end)((fun(Target_N72520) -> (erlang:get({Target_N72520, '$class'})):append(Target_N72520, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N72527) -> (erlang:get({Target_N72527, '$class'})):append(Target_N72527, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72534) -> (erlang:get({Target_N72534, '$class'})):appendint(Target_N72534, erlang:get({This, height})) end)((fun(Target_N72541) -> (erlang:get({Target_N72541, '$class'})):append(Target_N72541, erlang:get({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N72548) -> (erlang:get({Target_N72548, '$class'})):append(Target_N72548, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72555) -> (erlang:get({Target_N72555, '$class'})):appendint(Target_N72555, erlang:get({This, width})) end)((fun(Target_N72562) -> (erlang:get({Target_N72562, '$class'})):append(Target_N72562, erlang:get({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N72569) -> (erlang:get({Target_N72569, '$class'})):append(Target_N72569, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72581) -> (erlang:get({Target_N72581, '$class'})):appendint(Target_N72581, erlang:get({This, zOrder})) end)((fun(Target_N72588) -> (erlang:get({Target_N72588, '$class'})):append(Target_N72588, erlang:get({PositionStrings, 'Z_LABEL'})) end)((fun(Target_N72595) -> (erlang:get({Target_N72595, '$class'})):append(Target_N72595, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72602) -> (erlang:get({Target_N72602, '$class'})):appendint(Target_N72602, erlang:get({This, yP})) end)((fun(Target_N72609) -> (erlang:get({Target_N72609, '$class'})):append(Target_N72609, erlang:get({PositionStrings, 'Y_LABEL'})) end)((fun(Target_N72616) -> (erlang:get({Target_N72616, '$class'})):appendint(Target_N72616, erlang:get({This, xP})) end)((fun(Target_N72623) -> (erlang:get({Target_N72623, '$class'})):append(Target_N72623, erlang:get({PositionStrings, 'X_LABEL'})) end)((fun(Target_N72630) -> (erlang:get({Target_N72630, '$class'})):append(Target_N72630, erlang:get({CommonSeps, 'SPACE'})) end)((fun(Target_N72637) -> (erlang:get({Target_N72637, '$class'})):appendint(Target_N72637, (erlang:get({This, '$class'})):hashCode(This)) end)((fun(Target_N72644) -> (erlang:get({Target_N72644, '$class'})):append(Target_N72644, erlang:get({This, name})) end)((fun(Target_N72651) -> (erlang:get({Target_N72651, '$class'})):append(Target_N72651, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({GdObjectStrings, 'GDOBJECT'}))))))))))))))))))))))))))))))))))))))))))))).

