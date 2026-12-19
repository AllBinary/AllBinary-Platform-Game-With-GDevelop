%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0GDObjectsFactory
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD0GDObjectsFactory
% import org.allbinary.game.canvas.GD0SpecialAnimationGlobals

-module('Ship').
-allbinary_package('org.allbinary.game.canvas.GD0GDObjectsFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    erlang:put({This, 'globals_pShip'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'stringUtil_pShip'}, 'StringUtil':getInstance()),
    erlang:put({This, 'tsUtil_pShip'}, 'TsUtil':getInstance()),
    erlang:put({This, 'ANIMATION_NAMES'}, array:from_list([erlang:get({erlang:get({This, 'globals_pShip'}), 'SHIP'})])),
    ok.


reset(This) ->
        (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):reset(Target_N66421) end)(erlang:get({This, initialVariables})).

new(Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Width, Height, Name),
    This.

'$init'(This, Jouter, Width, Height, Name) when is_integer(Width), is_integer(Height), (is_list(Name) orelse Name =:= undefined) ->
        'GDObject':'$init'(This, Width, Height, Name, erlang:get({'GD0SpecialAnimationGlobals':getInstance(), 'SPRITE'})),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

getAnimationFromIndex(This, Index) when is_integer(Index) ->
        array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}));
getAnimationFromIndex(This, Argument1) ->
    'GDObject':getAnimationFromIndex(This, Argument1).

getAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) ->
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true ->
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(Index) ->
            case ((fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):compareTo(Target_N67034, array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})), AnimationName) end)(erlang:get({This, 'tsUtil_pShip'})) =:= 0) of
                true ->
                throw({'$return', array:get(Index, erlang:get({This, 'ANIMATION_NAMES'}))});
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        erlang:error({'RuntimeException', AnimationName})
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getAnimation(This, Argument1) ->
    'GDObject':getAnimation(This, Argument1).

setAnimation(This, AnimationName) when (is_list(AnimationName) orelse AnimationName =:= undefined) ->
        try
        Size = array:size(erlang:get({This, 'ANIMATION_NAMES'})),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, 'ANIMATION_NAMES'})) =:= AnimationName) of
                true ->
                case (erlang:get({This, animation}) =/= Index) of
                    true ->
                    erlang:put({This, animation}, Index),
                    throw({'$return', true});
                    false ->
                    case (array:size(erlang:get({This, 'ANIMATION_NAMES'})) =:= 1) of
                    true ->
                    throw({'$return', true});
                    false ->
                    throw({'$return', false})
                end
                end;
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
setAnimation(This, Argument1) ->
    'GDObject':setAnimation(This, Argument1).


