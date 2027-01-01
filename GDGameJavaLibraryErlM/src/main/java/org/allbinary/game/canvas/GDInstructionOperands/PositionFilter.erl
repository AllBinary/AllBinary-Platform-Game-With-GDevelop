% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDInstructionOperands
% import org.allbinary.logic.io.file.FileSystem
% import java.lang.reflect.Array
% import java.text.NumberFormat
% import java.util.ArrayList
% import java.util.HashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.GDInstructionOperands

-module('PositionFilter').
-allbinary_package('org.allbinary.game.canvas.GDInstructionOperands').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, target, undefined),
    allbinary_java:init_field(This, horizontal, false),
    allbinary_java:init_field(This, op, undefined),
    allbinary_java:init_field(This, threshold, undefined),
    allbinary_java:init_field(This, inverted, false),
    ok.

'$fields'() -> [target, horizontal, op, threshold, inverted].


new(Target, Horizontal, Op, Threshold, Inverted) when (is_list(Target) orelse Target =:= undefined), is_boolean(Horizontal), (is_list(Op) orelse Op =:= undefined), (is_list(Threshold) orelse Threshold =:= undefined), is_boolean(Inverted) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Target, Horizontal, Op, Threshold, Inverted),
    This.

'$init'(This, Target, Horizontal, Op, Threshold, Inverted) when (is_list(Target) orelse Target =:= undefined), is_boolean(Horizontal), (is_list(Op) orelse Op =:= undefined), (is_list(Threshold) orelse Threshold =:= undefined), is_boolean(Inverted) ->
    init_fields(This),
        allbinary_java:rput({This, target}, Target),
        erlang:put({This, horizontal}, Horizontal),
        allbinary_java:rput({This, op}, Op),
        allbinary_java:rput({This, threshold}, Threshold),
        erlang:put({This, inverted}, Inverted).

