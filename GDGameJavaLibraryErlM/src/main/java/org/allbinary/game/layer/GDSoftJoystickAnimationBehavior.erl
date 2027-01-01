% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.layer
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory

-module('GDSoftJoystickAnimationBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDAnimationBehaviorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDAnimationBehaviorBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:rput({This,'touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior'}, 'TouchMotionGestureFactory':getInstance()),
    allbinary_java:init_field(This, 'initialX_pGDSoftJoystickAnimationBehavior', 0),
    allbinary_java:init_field(This, 'initialY_pGDSoftJoystickAnimationBehavior', 0),
    ok.

'$fields'() -> ['touchMotionGestureFactory_pGDSoftJoystickAnimationBehavior', 'initialX_pGDSoftJoystickAnimationBehavior', 'initialY_pGDSoftJoystickAnimationBehavior'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDAnimationBehaviorBase':'$init'(This),
    init_fields(This).


init(This, GdObject, AnimationInterfaceFactoryInterfaceArray) when (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N65950', animationInterfaceFactoryInterfaceArray}, AnimationInterfaceFactoryInterfaceArray),
        allbinary_java:took({local, ?MODULE, 'N65950', indexedAnimationArray}, begin erlang:erase({'$out_array', 'init', 2, 2}), erlang:put({'$out_array_taking', 'init', 2, 2}, true), OutArrayCall_N65976 = 'GDAnimationBehaviorBase':init(This, GdObject, allbinary_java:handout({local, ?MODULE, 'N65950', animationInterfaceFactoryInterfaceArray})), erlang:erase({'$out_array_taking', 'init', 2, 2}), case erlang:erase({'$out_array', 'init', 2, 2}) of undefined -> ok; OutArray_N65996 -> allbinary_java:out_array_back({local, ?MODULE, 'N65950', animationInterfaceFactoryInterfaceArray}, OutArray_N65996), erlang:put({'$out_array', 'init', 2, 2}, OutArray_N65996) end, OutArrayCall_N65976 end),
        SimultaneousCompoundIndexedAnimation = array:get(0, erlang:get({local, ?MODULE, 'N65950', indexedAnimationArray})),
        Animation = array:get(1, (erlang:get({SimultaneousCompoundIndexedAnimation, '$class'})):getAnimationInterfaceArray(SimultaneousCompoundIndexedAnimation)),
        case (fun(Target_N66150) -> (erlang:get({Target_N66150, '$class'})):isFingerControls(Target_N66150) end)('GDConfig':getInstance()) of
            true ->
            (erlang:get({Animation, '$class'})):setDx(Animation, (erlang:get({GdObject, width}) bsr 2)),
            (erlang:get({Animation, '$class'})):setDy(Animation, (erlang:get({GdObject, height}) bsr 2));
            false -> ok
        end,
        erlang:put({This, 'initialX_pGDSoftJoystickAnimationBehavior'}, (erlang:get({Animation, '$class'})):getDx(Animation)),
        erlang:put({This, 'initialY_pGDSoftJoystickAnimationBehavior'}, (erlang:get({Animation, '$class'})):getDy(Animation)),
        allbinary_java:handout({local, ?MODULE, 'N65950', indexedAnimationArray});
init(This, Argument1, Argument2) ->
    'GDAnimationBehaviorBase':init(This, Argument1, Argument2).

% throws Exception
set(This, GameLayer, GdObject) ->
        SimultaneousCompoundIndexedAnimation = array:get(0, (erlang:get({GameLayer, '$class'})):getIndexedAnimationInterfaceArray(GameLayer)),
        Animation = array:get(1, (erlang:get({SimultaneousCompoundIndexedAnimation, '$class'})):getAnimationInterfaceArray(SimultaneousCompoundIndexedAnimation)),
        SoftJoystickInterface = GdObject,
        Point = (erlang:get({SoftJoystickInterface, '$class'})):getPoint(SoftJoystickInterface),
        case (Point =:= erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})) of
            true ->
            (erlang:get({Animation, '$class'})):setDx(Animation, erlang:get({This, 'initialX_pGDSoftJoystickAnimationBehavior'})),
            (erlang:get({Animation, '$class'})):setDy(Animation, erlang:get({This, 'initialY_pGDSoftJoystickAnimationBehavior'}));
            false ->
            (erlang:get({Animation, '$class'})):setDx(Animation, (((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({GameLayer, '$class'})):getXP(GameLayer)) - (((erlang:get({GameLayer, '$class'})):getWidth(GameLayer) bsr 2)))),
            (erlang:get({Animation, '$class'})):setDy(Animation, (((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({GameLayer, '$class'})):getYP(GameLayer)) - (((erlang:get({GameLayer, '$class'})):getHeight(GameLayer) bsr 2))))
        end.

