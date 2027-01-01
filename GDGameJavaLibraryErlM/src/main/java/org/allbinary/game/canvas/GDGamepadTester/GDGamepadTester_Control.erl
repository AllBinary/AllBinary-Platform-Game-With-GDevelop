% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDGamepadTester
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDGamepadTester
% import org.allbinary.game.canvas.GDInstructionState

-module('GDGamepadTester_Control').
-allbinary_package('org.allbinary.game.canvas.GDGamepadTester').
-allbinary_java_name('Control').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, frame, undefined),
    allbinary_java:init_field(This, button, undefined),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    allbinary_java:init_field(This, image, undefined),
    ok.

'$fields'() -> [name, frame, button, x, y, image].


new(State, Spec) when (is_tuple(Spec) orelse Spec =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, State, Spec),
    This.

'$init'(This, State, Spec) when (is_tuple(Spec) orelse Spec =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, name}, array:get(0, Spec)),
        allbinary_java:rput({This, frame}, array:get(1, Spec)),
        allbinary_java:rput({This, image}, array:get(0, (erlang:get({State, '$class'})):worldImage(State, array:get(2, Spec)))),
        erlang:put({This, x}, trunc('Double':parseDouble(array:get(3, Spec)))),
        erlang:put({This, y}, trunc('Double':parseDouble(array:get(4, Spec)))),
        case lists:suffix("_Button", erlang:get({This, name})) of
            true ->
            allbinary_java:rput({This, button}, string:slice(erlang:get({This, name}), 0, ((((string:length(erlang:get({This, name})) - 7) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)));
            false ->
            case ("LeftTrigger" =:= erlang:get({This, name})) of
            true ->
            erlang:put({This, button}, "LT");
            false ->
            case ("RightTrigger" =:= erlang:get({This, name})) of
            true ->
            erlang:put({This, button}, "RT");
            false ->
            allbinary_java:rput({This, button}, erlang:get({This, name}))
        end
        end
        end.

