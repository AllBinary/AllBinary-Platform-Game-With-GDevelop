% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDPositionTweens
% import java.util.ArrayList
% import java.util.HashSet
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDPositionTweens
% import org.allbinary.game.canvas.GDPositionTweens.Transition
% import org.allbinary.game.canvas.GDInstructionVariables

-module('VariableTransition').
-allbinary_package('org.allbinary.game.canvas.GDPositionTweens').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Transition']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Transition', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'variables_pVariableTransition', undefined),
    allbinary_java:init_field(This, 'path_pVariableTransition', undefined),
    allbinary_java:init_field(This, 'initial_pVariableTransition', 0.0),
    allbinary_java:init_field(This, 'target_pVariableTransition', 0.0),
    ok.

'$fields'() -> ['variables_pVariableTransition', 'path_pVariableTransition', 'initial_pVariableTransition', 'target_pVariableTransition'].


new(Layer, Name, Path, Variables, Target, Easing, Start, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration), is_boolean(Destroy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Name, Path, Variables, Target, Easing, Start, Duration, Destroy),
    This.

'$init'(This, Layer, Name, Path, Variables, Target, Easing, Start, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration), is_boolean(Destroy) ->
        'Transition':'$init'(This, Layer, Name, true, (erlang:get({Layer, '$class'})):getXP(Layer), Easing, Start, Duration, Destroy),
        init_fields(This),
        allbinary_java:rput({This, 'variables_pVariableTransition'}, Variables),
        allbinary_java:rput({This, 'path_pVariableTransition'}, Path),
        erlang:put({This, 'target_pVariableTransition'}, Target),
        Value = (erlang:get({Variables, '$class'})):get(Variables, allbinary_java:handout({This, owner}), Path),
        erlang:put({This, 'initial_pVariableTransition'}, case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):doubleValue((Value)); false -> 0.0 end).

% throws Exception
apply(This, Progress) when is_number(Progress) ->
        (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):set(Target_N66446, allbinary_java:handout({This, owner}), erlang:get({This, 'path_pVariableTransition'}), case (Progress == 1.0) of true -> erlang:get({This, 'target_pVariableTransition'}); false -> (erlang:get({This, 'initial_pVariableTransition'}) + (((erlang:get({This, 'target_pVariableTransition'}) - erlang:get({This, 'initial_pVariableTransition'}))) * Progress)) end) end)(erlang:get({This, 'variables_pVariableTransition'}));
apply(This, Argument1) ->
    'Transition':apply(This, Argument1).

