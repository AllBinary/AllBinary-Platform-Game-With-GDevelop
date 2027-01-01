% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.game.layer.GDGameLayer

-module('GDTextInputFocus').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'KEY_NONE'}, 0),
    erlang:put({?MODULE, 'KEY_BACKSPACE'}, 1),
    erlang:put({?MODULE, 'KEY_DELETE'}, 2),
    erlang:put({?MODULE, 'KEY_LEFT'}, 3),
    erlang:put({?MODULE, 'KEY_RIGHT'}, 4),
    erlang:put({?MODULE, 'KEY_HOME'}, 5),
    erlang:put({?MODULE, 'KEY_END'}, 6),
    erlang:put({?MODULE, 'KEY_ENTER'}, 7),
    erlang:put({?MODULE, 'KEY_ESCAPE'}, 8),
    allbinary_java:rput({?MODULE, service}, 'GDTextInputFocus':new()),
    ok.

init_fields(This) ->
    ok.

'$fields'() -> [].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


install(Service) ->
        allbinary_java:rput(allbinary_java:static_key('GDTextInputFocus', service), Service).

getInstance() ->
        erlang:get(allbinary_java:static_key('GDTextInputFocus', service)).

focus(This, Layer) ->
        (fun(Target_N66155) -> (erlang:get({Target_N66155, '$class'})):setFocus(Target_N66155, true) end)((fun(Target_N66162) -> (erlang:get({Target_N66162, '$class'})):getAnimationBehavior(Target_N66162) end)((erlang:get({Layer, '$class'})):getDimensionalBehavior(Layer))).

click(This, Layer, Inside) when is_boolean(Inside) ->
        (fun(Target_N66250) -> (erlang:get({Target_N66250, '$class'})):setFocus(Target_N66250, Inside) end)((fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):getAnimationBehavior(Target_N66257) end)((erlang:get({Layer, '$class'})):getDimensionalBehavior(Layer))).

submissions(This, Layer) ->
        0.

press(This, Layer, X) when is_integer(X) ->
        ok.

key(This, Key, Character, IsShift, IsControl) when is_integer(Key), is_integer(Character), is_boolean(IsShift), is_boolean(IsControl) ->
        false.

copy(This, IsCut) when is_boolean(IsCut) ->
        "".

paste(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        false.

