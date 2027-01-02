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
% import org.allbinary.game.layer.GDWorldImage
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
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'NO_SHARED_FRAME'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'NO_TURRETS'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'NO_PARTS'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'NO_ANIMATION_PARTS'}, array:new(0, {default, undefined})),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    allbinary_java:rput({This,'noDecimalTrigTable_pGDObject'}, 'NoDecimalTrigTable':getInstance()),
    allbinary_java:rput({This,initialVariables}, 'GDInitialVariables':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, type, undefined),
    erlang:put({This,behaviorArray}, array:new(erlang:get({'GDBehaviorUtil':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This,isBehaviorEnabledArray}, array:new(10, {default, false})),
    erlang:put({This,hasBehaviorArray}, array:new(10, {default, false})),
    allbinary_java:init_field(This, 'offsetBehavior_pGDObject', undefined),
    allbinary_java:init_field(This, xP, 0),
    allbinary_java:init_field(This, yP, 0),
    allbinary_java:init_field(This, zOrder, 0),
    allbinary_java:init_field(This, placementDepthBase, 0),
    erlang:put({This,gdLayerName}, ""),
    allbinary_java:took({This,sharedFrame}, allbinary_java:handout(allbinary_java:static_key('GDObject', 'NO_SHARED_FRAME'))),
    allbinary_java:init_field(This, rotationP, 0.0),
    allbinary_java:init_field(This, rotationZP, 0.0),
    allbinary_java:init_field(This, angleP, 0),
    allbinary_java:init_field(This, movement_angle, 0),
    erlang:put({This,scaleX}, 1.0),
    erlang:put({This,scaleY}, 1.0),
    erlang:put({This,initScaleX}, 1.0),
    erlang:put({This,initScaleY}, 1.0),
    erlang:put({This,customScale}, 1.0),
    allbinary_java:init_field(This, maskAnchorX, 0.0),
    allbinary_java:init_field(This, maskAnchorY, 0.0),
    allbinary_java:init_field(This, animation, 0),
    allbinary_java:rput({This,video}, allbinary_java:handout(allbinary_java:static_key('GDVideoTimeline', 'EMPTY'))),
    allbinary_java:took({This,'turrets_pGDObject'}, allbinary_java:handout(allbinary_java:static_key('GDObject', 'NO_TURRETS'))),
    erlang:put({This,timeScale}, 1.0),
    allbinary_java:init_field(This, animationMixingDuration, 0.0),
    erlang:put({This,opacity}, 255.0),
    allbinary_java:rput({This,basicColor}, allbinary_java:handout({'BasicColorFactory':getInstance(), 'NULL_COLOR'})),
    allbinary_java:init_field(This, widthAtInitialScale, 0),
    allbinary_java:init_field(This, heightAtInitialScale, 0),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, 'halfWidth_pGDObject', 0),
    allbinary_java:init_field(This, 'halfHeight_pGDObject', 0),
    allbinary_java:init_field(This, updateSinceSetAngle, false),
    erlang:put({This,forceAngle}, 0),
    allbinary_java:init_field(This, 'remainderX_pGDObject', 0.0),
    allbinary_java:init_field(This, 'remainderY_pGDObject', 0.0),
    allbinary_java:took({This,centeredParts}, allbinary_java:handout(allbinary_java:static_key('GDObject', 'NO_PARTS'))),
    allbinary_java:took({This,animationParts}, allbinary_java:handout(allbinary_java:static_key('GDObject', 'NO_ANIMATION_PARTS'))),
    allbinary_java:init_field(This, orbitSurface, false),
    allbinary_java:init_field(This, boxOriginX, 0.0),
    allbinary_java:init_field(This, boxOriginY, 0.0),
    allbinary_java:init_field(This, 'centerAtOrigin_pGDObject', false),
    allbinary_java:rput({This,'offsetX_pGDObject'}, (fun(Target_N75973) -> (erlang:get({Target_N75973, '$class'})):getInverseScale(Target_N75973) end)('GDConfig':getInstance())),
    erlang:put({This,'offsetY_pGDObject'}, 1.00),
    ok.

'$fields'() -> [logUtil, 'noDecimalTrigTable_pGDObject', initialVariables, name, type, behaviorArray, isBehaviorEnabledArray, hasBehaviorArray, 'offsetBehavior_pGDObject', xP, yP, zOrder, placementDepthBase, gdLayerName, sharedFrame, rotationP, rotationZP, angleP, movement_angle, scaleX, scaleY, initScaleX, initScaleY, customScale, maskAnchorX, maskAnchorY, animation, video, 'turrets_pGDObject', timeScale, animationMixingDuration, opacity, basicColor, widthAtInitialScale, heightAtInitialScale, width, height, 'halfWidth_pGDObject', 'halfHeight_pGDObject', updateSinceSetAngle, forceAngle, 'remainderX_pGDObject', 'remainderY_pGDObject', centeredParts, animationParts, orbitSurface, boxOriginX, boxOriginY, 'centerAtOrigin_pGDObject', 'offsetX_pGDObject', 'offsetY_pGDObject'].


configureTurret(This, Name, Minimum, Maximum, SpeedMax, Acceleration, Deceleration, Rotate) when (is_list(Name) orelse Name =:= undefined), is_number(Minimum), is_number(Maximum), is_number(SpeedMax), is_number(Acceleration), is_number(Deceleration), is_boolean(Rotate) ->
        erlang:put({local, ?MODULE, 'N67332', configured}, array:new((((array:size(erlang:get({This, 'turrets_pGDObject'})) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        allbinary_java:array_copy_into({local, ?MODULE, 'N67332', configured}, erlang:get({This, 'turrets_pGDObject'}), 0, erlang:get({local, ?MODULE, 'N67332', configured}), 0, array:size(erlang:get({This, 'turrets_pGDObject'}))),
        OutWriterOld_N67498 = erlang:get({local, ?MODULE, 'N67332', configured}),
            erlang:put({local, ?MODULE, 'N67332', configured}, allbinary_java:rc_set(array:size(erlang:get({This, 'turrets_pGDObject'})), 'GDTurret':new(Name, Minimum, Maximum, SpeedMax, Acceleration, Deceleration, Rotate), erlang:get({local, ?MODULE, 'N67332', configured}))), allbinary_java:publish_array_update(OutWriterOld_N67498, erlang:get({local, ?MODULE, 'N67332', configured}), {local, ?MODULE, 'N67332', configured}),
        allbinary_java:took({This, 'turrets_pGDObject'}, allbinary_java:handout({local, ?MODULE, 'N67332', configured})).

turret(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        lists:foreach(fun(Turret) ->
            case (fun(Target_N67817) -> (erlang:get({Target_N67817, '$class'})):equals(Target_N67817, Name) end)(erlang:get({Turret, name})) of
                true ->
                throw({'$return', Turret});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'turrets_pGDObject'}))),
        erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unknown turret ", Name])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

configureClip(This, Frames, Strip, Rate, Loop, Volume) when is_integer(Frames), is_integer(Strip), is_number(Rate), is_boolean(Loop), is_number(Volume) ->
        allbinary_java:rput({This, video}, 'GDVideoTimeline':new(Frames, Strip, Rate, Loop, Volume)).

new(Width, Height, Name, Type) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, Name, Type),
    This.

'$init'(This, Width, Height, Name, Type) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, name}, Name),
        allbinary_java:rput({This, type}, Type),
        (erlang:get({This, '$class'})):updateSize(This, Width, Height),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((erlang:get({Features, '$class'})):isFeature(Features, allbinary_java:handout({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, allbinary_java:handout({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true ->
            allbinary_java:rput({This, 'offsetBehavior_pGDObject'}, 'BaseOffsetBehavior':getInstance());
            false ->
            allbinary_java:rput({This, 'offsetBehavior_pGDObject'}, 'OffsetBehavior':getInstance())
        end.

set(This, Unknown, X, Y, ZOrder) when (is_list(Unknown) orelse Unknown =:= undefined), is_integer(X), is_integer(Y), is_integer(ZOrder) ->
        erlang:put({This, xP}, X),
        erlang:put({This, yP}, Y),
        erlang:put({This, 'remainderX_pGDObject'}, 0.0),
        erlang:put({This, 'remainderY_pGDObject'}, 0.0),
        erlang:put({This, zOrder}, ZOrder),
        erlang:put({This, placementDepthBase}, 0);
set(This, Unknown, X, Y, ZOrder) when (is_list(Unknown) orelse Unknown =:= undefined), is_number(X), is_number(Y), is_integer(ZOrder) ->
        (erlang:get({This, '$class'})):set(This, Unknown, allbinary_java:d2i(X), allbinary_java:d2i(Y), ZOrder).


updateScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        erlang:put({This, initScaleX}, ScaleX),
        erlang:put({This, initScaleY}, ScaleY),
        (erlang:get({This, '$class'})):updateSize(This, allbinary_java:d2i(((float(erlang:get({This, width})) * ScaleX))), allbinary_java:d2i(((float(erlang:get({This, height})) * ScaleY)))).

updateSize(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        erlang:put({This, 'halfWidth_pGDObject'}, (Width div 2)),
        erlang:put({This, 'halfHeight_pGDObject'}, (Height div 2)).

hasEffect(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        false.

usesMultipleDirections(This) ->
        false.

'Direction'(This) ->
        (erlang:get({This, '$class'})):directionOrAngle(This).

'Animation'(This) ->
        erlang:get({This, animation}).

directionOrAngle(This) ->
        try
        Angle = (erlang:get({This, '$class'})):'Angle'(This),
        case (erlang:get({This, '$class'})):usesMultipleDirections(This) of
            true ->
            Normalized = (((((((Angle rem 360)) + 360) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem 360),
            throw({'$return', (((((((Normalized + 22) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 45)) rem 8)});
            false -> ok
        end,
        Angle
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'ForceAngle'(This) ->
        erlang:get({This, forceAngle}).

animationFrameCount(This) ->
        0.

setAnimationByIndex(This, Index) when is_integer(Index) ->
        (erlang:get({This, '$class'})):setAnimation(This, (erlang:get({This, '$class'})):getAnimationFromIndex(This, Index)).

getAnimationFromIndex(This, Index) when is_integer(Index) ->
        allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) ->
        erlang:error({'RuntimeException'}).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) ->
        false.

'Width'(This, GraphicsCanBeNull) ->
        erlang:get({This, width}).

'Height'(This, GraphicsCanBeNull) ->
        erlang:get({This, height}).

addX(This, Change) when is_number(Change) ->
        erlang:put({This, 'remainderX_pGDObject'}, (erlang:get({This, 'remainderX_pGDObject'}) + Change)),
        Delta = trunc(erlang:round(erlang:get({This, 'remainderX_pGDObject'}))),
        erlang:put({This, 'remainderX_pGDObject'}, (erlang:get({This, 'remainderX_pGDObject'}) - float(Delta))),
        erlang:put({This, xP}, (((erlang:get({This, xP}) + Delta) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

setX(This, X) when is_integer(X) ->
        erlang:put({This, xP}, X);
setX(This, X) when is_number(X) ->
        (erlang:get({This, '$class'})):setX(This, allbinary_java:d2i(X)).


addY(This, Change) when is_number(Change) ->
        erlang:put({This, 'remainderY_pGDObject'}, (erlang:get({This, 'remainderY_pGDObject'}) + Change)),
        Delta = trunc(erlang:round(erlang:get({This, 'remainderY_pGDObject'}))),
        erlang:put({This, 'remainderY_pGDObject'}, (erlang:get({This, 'remainderY_pGDObject'}) - float(Delta))),
        erlang:put({This, yP}, (((erlang:get({This, yP}) + Delta) + 16#80000000) band 16#FFFFFFFF - 16#80000000)).

setY(This, Y) when is_integer(Y) ->
        erlang:put({This, yP}, Y);
setY(This, Y) when is_number(Y) ->
        (erlang:get({This, '$class'})):setY(This, allbinary_java:d2i(Y)).


'X'(This) ->
        erlang:get({This, xP}).

'Y'(This) ->
        erlang:get({This, yP}).

'AngleToObject'(This, Other) ->
        (erlang:get({This, '$class'})):'AngleToPosition'(This, (erlang:get({Other, '$class'})):'CenterX'(Other), (erlang:get({Other, '$class'})):'CenterY'(Other)).

'AngleToPosition'(This, X, Y) when is_integer(X), is_integer(Y) ->
        trunc(erlang:round(((math:atan2((((Y - (erlang:get({This, '$class'})):'CenterY'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((X - (erlang:get({This, '$class'})):'CenterX'(This)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * 180 / math:pi()))).

'BoundingBoxLeft'(This) ->
        (erlang:get({This, '$class'})):'X'(This).

'BoundingBoxBottom'(This) ->
        (erlang:get({This, '$class'})):'Y2'(This).

'BoundingBoxTop'(This) ->
        (erlang:get({This, '$class'})):'Y'(This).

'XFromAngleAndDistance'(This, Degrees, Distance) when is_number(Degrees), is_number(Distance) ->
        ((erlang:get({This, '$class'})):'CenterX'(This) + (Distance * math:cos(((Degrees) * math:pi() / 180)))).

'YFromAngleAndDistance'(This, Degrees, Distance) when is_number(Degrees), is_number(Distance) ->
        ((erlang:get({This, '$class'})):'CenterY'(This) + (Distance * math:sin(((Degrees) * math:pi() / 180)))).

'BoundingBoxCenterX'(This) ->
        (erlang:get({This, '$class'})):'CenterX'(This).

'BoundingBoxCenterY'(This) ->
        (erlang:get({This, '$class'})):'CenterY'(This).

'BoundingBoxRight'(This) ->
        (erlang:get({This, '$class'})):'X2'(This).

'ScaleX'(This) ->
        erlang:get({This, scaleX}).

'ScaleY'(This) ->
        erlang:get({This, scaleY}).

collisionParts(This) ->
        case ((erlang:get({This, animation}) >= 0) andalso (erlang:get({This, animation}) < array:size(erlang:get({This, animationParts})))) of true -> allbinary_java:handout_element({This, animationParts}, erlang:get({This, animation})); false -> allbinary_java:handout({This, centeredParts}) end.

intersectsCenteredParts(This, Box) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73050'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73050'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73050', separated}, {local, ?MODULE, 'N73050', min}, {local, ?MODULE, 'N73050', max}]] end,
        try
        try
        case ((erlang:get({This, scaleX}) == 0.0) orelse (erlang:get({This, scaleY}) == 0.0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Cx = ((((((erlang:get({Box, '$class'})):'X'(Box) + (erlang:get({Box, width}) * 0.5)) - (erlang:get({Box, boxOriginX}) * erlang:abs(erlang:get({Box, scaleX})))) - (erlang:get({This, '$class'})):'X'(This))) / erlang:get({This, scaleX})),
        Cy = ((((((erlang:get({Box, '$class'})):'Y'(Box) + (erlang:get({Box, height}) * 0.5)) - (erlang:get({Box, boxOriginY}) * erlang:abs(erlang:get({Box, scaleY})))) - (erlang:get({This, '$class'})):'Y'(This))) / erlang:get({This, scaleY})),
        HalfWidth = erlang:abs(((erlang:get({Box, width}) * 0.5) / erlang:get({This, scaleX}))),
        HalfHeight = erlang:abs(((erlang:get({Box, height}) * 0.5) / erlang:get({This, scaleY}))),
        lists:foreach(fun(Vertices) ->
            erlang:put({local, ?MODULE, 'N73050', separated}, false),
            try lists:foreach(fun(Edge) ->
                try
                Next = case ((((Edge + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =:= array:size(Vertices)) of true -> 0; false -> (((Edge + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                Nx = case (Edge < 0) of true -> (case (Edge =:= (-4)) of true -> 1; false -> 0 end); false -> (array:get((((Next + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Vertices) - array:get((((Edge + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Vertices)) end,
                Ny = case (Edge < 0) of true -> (case (Edge =:= (-2)) of true -> 1; false -> 0 end); false -> (array:get(Edge, Vertices) - array:get(Next, Vertices)) end,
                case ((Nx == 0.0) andalso (Ny == 0.0)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Radius = ((HalfWidth * erlang:abs(Nx)) + (HalfHeight * erlang:abs(Ny))),
                erlang:put({local, ?MODULE, 'N73050', min}, 'Double':'POSITIVE_INFINITY'()),
                erlang:put({local, ?MODULE, 'N73050', max}, 'Double':'NEGATIVE_INFINITY'()),
                lists:foreach(fun(Point) ->
                    Distance = ((((array:get(Point, Vertices) - Cx)) * Nx) + (((array:get((((Point + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Vertices) - Cy)) * Ny)),
                    erlang:put({local, ?MODULE, 'N73050', min}, erlang:min(erlang:get({local, ?MODULE, 'N73050', min}), Distance)),
                    erlang:put({local, ?MODULE, 'N73050', max}, erlang:max(erlang:get({local, ?MODULE, 'N73050', max}), Distance))
                end, allbinary_java:seq(0, array:size(Vertices) - 1, 2)),
                case ((erlang:get({local, ?MODULE, 'N73050', min}) > Radius) orelse (erlang:get({local, ?MODULE, 'N73050', max}) < (-Radius))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73050', separated}, true),
                    throw('$break');
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq((-4), array:size(Vertices) - 1, 2)) catch throw:'$break' -> ok end,
            case (not erlang:get({local, ?MODULE, 'N73050', separated})) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:for_each_list((erlang:get({This, '$class'})):collisionParts(This))),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73050'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

rotateAboutOrigin(This, OriginX, OriginY) when is_number(OriginX), is_number(OriginY) ->
        erlang:put({This, 'centerAtOrigin_pGDObject'}, true),
        Radians = (((erlang:get({This, '$class'})):'Angle'(This)) * math:pi() / 180),
        Cosine = math:cos(Radians),
        Sine = math:sin(Radians),
        X = ((float(erlang:get({This, width})) * 0.5) - OriginX),
        Y = ((float(erlang:get({This, height})) * 0.5) - OriginY),
        erlang:put({This, boxOriginX}, ((float(erlang:get({This, width})) * 0.5) - (((X * Cosine) - (Y * Sine))))),
        erlang:put({This, boxOriginY}, ((float(erlang:get({This, height})) * 0.5) - (((X * Sine) + (Y * Cosine))))).

'CenterX'(This) ->
        case erlang:get({This, 'centerAtOrigin_pGDObject'}) of true -> (erlang:get({This, '$class'})):'X'(This); false -> (((((erlang:get({This, '$class'})):'X'(This) + (erlang:get({This, width}) div 2)) - allbinary_java:d2i(((float(erlang:get({This, width})) * erlang:get({This, maskAnchorX}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end.

'CenterY'(This) ->
        case erlang:get({This, 'centerAtOrigin_pGDObject'}) of true -> (erlang:get({This, '$class'})):'Y'(This); false -> (((((erlang:get({This, '$class'})):'Y'(This) + (erlang:get({This, height}) div 2)) - allbinary_java:d2i(((float(erlang:get({This, height})) * erlang:get({This, maskAnchorY}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end.

'X2'(This) ->
        (((erlang:get({This, xP}) + erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'Y2'(This) ->
        (((erlang:get({This, yP}) + erlang:get({This, height})) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

'PointX'(This, Point) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76042'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76042'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76042', adjustedAngle}]] end,
        try
        erlang:put({local, ?MODULE, 'N76042', adjustedAngle}, erlang:get({This, angleP})),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N76042', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N76042', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N76042', adjustedAngle}) - 360) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N76042', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N76042', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N76042', adjustedAngle}) + 360) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        X = allbinary_java:divide(trunc((((fun(Target_N76214) -> (erlang:get({Target_N76214, '$class'})):cos(Target_N76214, erlang:get({local, ?MODULE, 'N76042', adjustedAngle})) end)(erlang:get({This, 'noDecimalTrigTable_pGDObject'})) * ((((erlang:get({Point, '$class'})):getX(Point) - erlang:get({This, 'halfWidth_pGDObject'})) - ((erlang:get({This, 'halfWidth_pGDObject'}) div 2))))))), erlang:get({erlang:get({This, 'noDecimalTrigTable_pGDObject'}), 'SCALE'})),
        trunc((((float(erlang:get({This, xP})) + ((float(X) * erlang:get({This, 'offsetX_pGDObject'})))) + (fun(Target_N76405) -> (erlang:get({Target_N76405, '$class'})):'PointX'(Target_N76405, erlang:get({This, 'halfWidth_pGDObject'})) end)(erlang:get({This, 'offsetBehavior_pGDObject'})))))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76042'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

'PointY'(This, Point) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76499'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76499'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76499', adjustedAngle}, {local, ?MODULE, 'N76499', y}, {local, ?MODULE, 'N76499', y}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N76499', adjustedAngle}, erlang:get({This, angleP})),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N76499', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N76499', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N76499', adjustedAngle}) - 360) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N76499', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N76499', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N76499', adjustedAngle}) + 360) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        case ((erlang:get({Point, '$class'})):getX(Point) > erlang:get({This, 'halfWidth_pGDObject'})) of
            true ->
            erlang:put({local, ?MODULE, 'N76499', y}, allbinary_java:divide(trunc((((fun(Target_N76971) -> (erlang:get({Target_N76971, '$class'})):sin(Target_N76971, erlang:get({local, ?MODULE, 'N76499', adjustedAngle})) end)(erlang:get({This, 'noDecimalTrigTable_pGDObject'})) * (((erlang:get({Point, '$class'})):getY(Point) - ((erlang:get({This, 'halfHeight_pGDObject'}) div 2))))))), erlang:get({erlang:get({This, 'noDecimalTrigTable_pGDObject'}), 'SCALE'}))),
            throw({'$return', trunc((((float(erlang:get({This, yP})) + ((float(erlang:get({local, ?MODULE, 'N76499', y})) * erlang:get({This, 'offsetY_pGDObject'})))) + (fun(Target_N77146) -> (erlang:get({Target_N77146, '$class'})):'PointY'(Target_N77146, erlang:get({This, 'halfHeight_pGDObject'})) end)(erlang:get({This, 'offsetBehavior_pGDObject'})))))});
            false ->
            erlang:put({local, ?MODULE, 'N76499', y}, allbinary_java:divide(trunc((((fun(Target_N76711) -> (erlang:get({Target_N76711, '$class'})):sin(Target_N76711, erlang:get({local, ?MODULE, 'N76499', adjustedAngle})) end)(erlang:get({This, 'noDecimalTrigTable_pGDObject'})) * (-((erlang:get({Point, '$class'})):getY(Point) - ((erlang:get({This, 'halfHeight_pGDObject'}) div 2))))))), erlang:get({erlang:get({This, 'noDecimalTrigTable_pGDObject'}), 'SCALE'}))),
            throw({'$return', trunc((((float(erlang:get({This, yP})) + ((float(erlang:get({local, ?MODULE, 'N76499', y})) * erlang:get({This, 'offsetY_pGDObject'})))) + (fun(Target_N76891) -> (erlang:get({Target_N76891, '$class'})):'PointY'(Target_N76891, erlang:get({This, 'halfHeight_pGDObject'})) end)(erlang:get({This, 'offsetBehavior_pGDObject'})))))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76499'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setAngle(This, Angle) when is_integer(Angle) ->
        erlang:put({This, angleP}, Angle).

setAngle(This, Angle, GameLayer) when is_integer(Angle) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N77315'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N77315'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N77315', adjustedAngle}]] end,
        try
        erlang:put({This, updateSinceSetAngle}, false),
        erlang:put({local, ?MODULE, 'N77315', adjustedAngle}, Angle),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N77315', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N77315', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N77315', adjustedAngle}) - 360) + 16#8000) band 16#FFFF - 16#8000)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N77315', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N77315', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N77315', adjustedAngle}) + 360) + 16#8000) band 16#FFFF - 16#8000)),
            Loop();
        false -> ok end end)(),
        Change = ((((((erlang:get({local, ?MODULE, 'N77315', adjustedAngle}) - erlang:get({This, angleP})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 16#8000) band 16#FFFF - 16#8000),
        erlang:put({This, angleP}, erlang:get({local, ?MODULE, 'N77315', adjustedAngle})),
        (erlang:get({GameLayer, '$class'})):setRotation(GameLayer, Change)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N77315'}, LocalsDepth),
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
        (fun(Target_N78479) -> (erlang:get({Target_N78479, '$class'})):toString(Target_N78479) end)((fun(Target_N78486) -> (erlang:get({Target_N78486, '$class'})):appendint(Target_N78486, erlang:get({This, height})) end)((fun(Target_N78493) -> (erlang:get({Target_N78493, '$class'})):append(Target_N78493, allbinary_java:handout({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N78500) -> (erlang:get({Target_N78500, '$class'})):appendint(Target_N78500, erlang:get({This, width})) end)((fun(Target_N78507) -> (erlang:get({Target_N78507, '$class'})):append(Target_N78507, allbinary_java:handout({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N78514) -> (erlang:get({Target_N78514, '$class'})):appendint(Target_N78514, erlang:get({This, yP})) end)((fun(Target_N78521) -> (erlang:get({Target_N78521, '$class'})):append(Target_N78521, allbinary_java:handout({PositionStrings, 'Y_LABEL'})) end)((fun(Target_N78528) -> (erlang:get({Target_N78528, '$class'})):appendint(Target_N78528, erlang:get({This, xP})) end)((fun(Target_N78535) -> (erlang:get({Target_N78535, '$class'})):append(Target_N78535, allbinary_java:handout({PositionStrings, 'X_LABEL'})) end)((fun(Target_N78542) -> (erlang:get({Target_N78542, '$class'})):append(Target_N78542, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N78549) -> (erlang:get({Target_N78549, '$class'})):append(Target_N78549, erlang:get({This, name})) end)((fun(Target_N78556) -> (erlang:get({Target_N78556, '$class'})):append(Target_N78556, allbinary_java:handout({'CommonSeps':getInstance(), 'COLON'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, allbinary_java:handout({GdObjectStrings, 'GDOBJECT'})))))))))))))).

toString(This) ->
        CommonSeps = 'CommonSeps':getInstance(),
        GraphicsStrings = 'GraphicsStrings':getInstance(),
        PositionStrings = 'PositionStrings':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        GdObjectStrings = 'GDObjectStrings':getInstance(),
        StringBuilder = 'StringMaker':new(),
        (fun(Target_N79132) -> (erlang:get({Target_N79132, '$class'})):toString(Target_N79132) end)((fun(Target_N79139) -> (erlang:get({Target_N79139, '$class'})):appendfloat(Target_N79139, erlang:get({This, opacity})) end)((fun(Target_N79146) -> (erlang:get({Target_N79146, '$class'})):append(Target_N79146, allbinary_java:handout({CommonSeps, 'COLON'})) end)((fun(Target_N79153) -> (erlang:get({Target_N79153, '$class'})):append(Target_N79153, allbinary_java:handout({GraphicsStrings, 'OPACITY'})) end)((fun(Target_N79160) -> (erlang:get({Target_N79160, '$class'})):append(Target_N79160, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79167) -> (erlang:get({Target_N79167, '$class'})):appendfloat(Target_N79167, erlang:get({This, rotationP})) end)((fun(Target_N79174) -> (erlang:get({Target_N79174, '$class'})):append(Target_N79174, allbinary_java:handout({CommonSeps, 'COLON'})) end)((fun(Target_N79181) -> (erlang:get({Target_N79181, '$class'})):append(Target_N79181, allbinary_java:handout({GraphicsStrings, 'ROTATION'})) end)((fun(Target_N79188) -> (erlang:get({Target_N79188, '$class'})):append(Target_N79188, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79195) -> (erlang:get({Target_N79195, '$class'})):appendint(Target_N79195, erlang:get({This, movement_angle})) end)((fun(Target_N79202) -> (erlang:get({Target_N79202, '$class'})):append(Target_N79202, allbinary_java:handout({CommonSeps, 'COLON'})) end)((fun(Target_N79209) -> (erlang:get({Target_N79209, '$class'})):append(Target_N79209, allbinary_java:handout({GraphicsStrings, 'MOVEMENT_ANGLE'})) end)((fun(Target_N79216) -> (erlang:get({Target_N79216, '$class'})):append(Target_N79216, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79223) -> (erlang:get({Target_N79223, '$class'})):appendint(Target_N79223, erlang:get({This, angleP})) end)((fun(Target_N79230) -> (erlang:get({Target_N79230, '$class'})):append(Target_N79230, allbinary_java:handout({CommonSeps, 'COLON'})) end)((fun(Target_N79237) -> (erlang:get({Target_N79237, '$class'})):append(Target_N79237, allbinary_java:handout({GraphicsStrings, 'ANGLE'})) end)((fun(Target_N79244) -> (erlang:get({Target_N79244, '$class'})):append(Target_N79244, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79251) -> (erlang:get({Target_N79251, '$class'})):appendint(Target_N79251, erlang:get({This, animation})) end)((fun(Target_N79258) -> (erlang:get({Target_N79258, '$class'})):append(Target_N79258, allbinary_java:handout({GraphicsStrings, 'ANIMATION'})) end)((fun(Target_N79265) -> (erlang:get({Target_N79265, '$class'})):append(Target_N79265, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79272) -> (erlang:get({Target_N79272, '$class'})):appendint(Target_N79272, erlang:get({This, 'halfHeight_pGDObject'})) end)((fun(Target_N79279) -> (erlang:get({Target_N79279, '$class'})):append(Target_N79279, allbinary_java:handout({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N79286) -> (erlang:get({Target_N79286, '$class'})):append(Target_N79286, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79293) -> (erlang:get({Target_N79293, '$class'})):appendint(Target_N79293, erlang:get({This, 'halfWidth_pGDObject'})) end)((fun(Target_N79300) -> (erlang:get({Target_N79300, '$class'})):append(Target_N79300, allbinary_java:handout({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N79307) -> (erlang:get({Target_N79307, '$class'})):append(Target_N79307, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79314) -> (erlang:get({Target_N79314, '$class'})):appendint(Target_N79314, erlang:get({This, height})) end)((fun(Target_N79321) -> (erlang:get({Target_N79321, '$class'})):append(Target_N79321, allbinary_java:handout({CommonLabels, 'HEIGHT_LABEL'})) end)((fun(Target_N79328) -> (erlang:get({Target_N79328, '$class'})):append(Target_N79328, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79335) -> (erlang:get({Target_N79335, '$class'})):appendint(Target_N79335, erlang:get({This, width})) end)((fun(Target_N79342) -> (erlang:get({Target_N79342, '$class'})):append(Target_N79342, allbinary_java:handout({CommonLabels, 'WIDTH_LABEL'})) end)((fun(Target_N79349) -> (erlang:get({Target_N79349, '$class'})):append(Target_N79349, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79361) -> (erlang:get({Target_N79361, '$class'})):appendint(Target_N79361, erlang:get({This, zOrder})) end)((fun(Target_N79368) -> (erlang:get({Target_N79368, '$class'})):append(Target_N79368, allbinary_java:handout({PositionStrings, 'Z_LABEL'})) end)((fun(Target_N79375) -> (erlang:get({Target_N79375, '$class'})):append(Target_N79375, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79382) -> (erlang:get({Target_N79382, '$class'})):appendint(Target_N79382, erlang:get({This, yP})) end)((fun(Target_N79389) -> (erlang:get({Target_N79389, '$class'})):append(Target_N79389, allbinary_java:handout({PositionStrings, 'Y_LABEL'})) end)((fun(Target_N79396) -> (erlang:get({Target_N79396, '$class'})):appendint(Target_N79396, erlang:get({This, xP})) end)((fun(Target_N79403) -> (erlang:get({Target_N79403, '$class'})):append(Target_N79403, allbinary_java:handout({PositionStrings, 'X_LABEL'})) end)((fun(Target_N79410) -> (erlang:get({Target_N79410, '$class'})):append(Target_N79410, allbinary_java:handout({CommonSeps, 'SPACE'})) end)((fun(Target_N79417) -> (erlang:get({Target_N79417, '$class'})):appendint(Target_N79417, (erlang:get({This, '$class'})):hashCode(This)) end)((fun(Target_N79424) -> (erlang:get({Target_N79424, '$class'})):append(Target_N79424, erlang:get({This, name})) end)((fun(Target_N79431) -> (erlang:get({Target_N79431, '$class'})):append(Target_N79431, allbinary_java:handout({'CommonSeps':getInstance(), 'COLON'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, allbinary_java:handout({GdObjectStrings, 'GDOBJECT'}))))))))))))))))))))))))))))))))))))))))))))).

