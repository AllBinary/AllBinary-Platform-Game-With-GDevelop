% Generated Code Do Not Modify
% package org.allbinary.game.layer.form
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent

-module('GDItemAnimationBehavior').
-allbinary_package('org.allbinary.game.layer.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDAnimationBehaviorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDAnimationBehaviorBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    allbinary_java:init_field(This, hasFocus, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDAnimationBehaviorBase':'$init'(This),
    init_fields(This).


select(This, GameKey, KeyCode) when is_integer(KeyCode) ->
        0;
select(This, Argument1, Argument2) ->
    'GDAnimationBehaviorBase':select(This, Argument1, Argument2).

onMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        ok;
keyPressed(This, Argument1) ->
    'GDAnimationBehaviorBase':keyPressed(This, Argument1).

isFocusable(This) ->
        true.

setFocus(This, HasFocus) when is_boolean(HasFocus) ->
        erlang:put({This, hasFocus}, HasFocus);
setFocus(This, Argument1) ->
    'GDAnimationBehaviorBase':setFocus(This, Argument1).

hasFocus(This) ->
        erlang:get({This, hasFocus}).

traverse(This, GameKeyCode, Top, Bottom, Action) when is_integer(GameKeyCode), is_integer(Top), is_integer(Bottom), is_boolean(Action) ->
        0;
traverse(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDAnimationBehaviorBase':traverse(This, Argument1, Argument2, Argument3, Argument4).

