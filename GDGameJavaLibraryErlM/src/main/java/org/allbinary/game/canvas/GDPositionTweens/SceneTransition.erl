% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPositionTweens
% import java.util.ArrayList
% import java.util.HashSet
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDPositionTweens
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDInstructionVariables

-module('SceneTransition').
-allbinary_package('org.allbinary.game.canvas.GDPositionTweens').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'scene_pSceneTransition', undefined),
    allbinary_java:init_field(This, 'variables_pSceneTransition', undefined),
    allbinary_java:init_field(This, 'name_pSceneTransition', undefined),
    allbinary_java:init_field(This, 'path_pSceneTransition', undefined),
    allbinary_java:init_field(This, 'easing_pSceneTransition', undefined),
    allbinary_java:init_field(This, 'initial_pSceneTransition', 0.0),
    allbinary_java:init_field(This, 'target_pSceneTransition', 0.0),
    allbinary_java:init_field(This, 'start_pSceneTransition', 0),
    allbinary_java:init_field(This, 'duration_pSceneTransition', 0),
    ok.

'$fields'() -> ['scene_pSceneTransition', 'variables_pSceneTransition', 'name_pSceneTransition', 'path_pSceneTransition', 'easing_pSceneTransition', 'initial_pSceneTransition', 'target_pSceneTransition', 'start_pSceneTransition', 'duration_pSceneTransition'].


new(Scene, Variables, Name, Path, Target, Easing, Start, Duration) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Scene, Variables, Name, Path, Target, Easing, Start, Duration),
    This.

'$init'(This, Scene, Variables, Name, Path, Target, Easing, Start, Duration) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration) ->
    init_fields(This),
        allbinary_java:rput({This, 'scene_pSceneTransition'}, Scene),
        allbinary_java:rput({This, 'variables_pSceneTransition'}, Variables),
        allbinary_java:rput({This, 'name_pSceneTransition'}, Name),
        allbinary_java:rput({This, 'path_pSceneTransition'}, Path),
        erlang:put({This, 'target_pSceneTransition'}, Target),
        allbinary_java:rput({This, 'easing_pSceneTransition'}, Easing),
        erlang:put({This, 'start_pSceneTransition'}, Start),
        erlang:put({This, 'duration_pSceneTransition'}, Duration),
        Value = (erlang:get({Variables, '$class'})):get(Variables, Scene, Path),
        erlang:put({This, 'initial_pSceneTransition'}, case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):doubleValue((Value)); false -> 0 end).

% throws Exception
update(This, Now) when is_integer(Now) ->
        T = case (erlang:get({This, 'duration_pSceneTransition'}) =< 0) of true -> 1; false -> erlang:min(1, erlang:max(0, (float(((((Now - erlang:get({This, 'start_pSceneTransition'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))) / float(erlang:get({This, 'duration_pSceneTransition'}))))) end,
        Value = case (T >= 1.0) of true -> erlang:get({This, 'target_pSceneTransition'}); false -> (erlang:get({This, 'initial_pSceneTransition'}) + (((erlang:get({This, 'target_pSceneTransition'}) - erlang:get({This, 'initial_pSceneTransition'}))) * 'GDPositionTweens':eased(T, erlang:get({This, 'easing_pSceneTransition'})))) end,
        (fun(Target_N66943) -> (erlang:get({Target_N66943, '$class'})):set(Target_N66943, erlang:get({This, 'scene_pSceneTransition'}), erlang:get({This, 'path_pSceneTransition'}), Value) end)(erlang:get({This, 'variables_pSceneTransition'})),
        (T >= 1.0).

