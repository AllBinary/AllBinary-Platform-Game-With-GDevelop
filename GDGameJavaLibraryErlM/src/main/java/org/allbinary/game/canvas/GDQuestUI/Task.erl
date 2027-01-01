% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDQuestUI
% import java.util.ArrayList
% import java.util.LinkedHashMap
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDQuestUI

-module('Task').
-allbinary_package('org.allbinary.game.canvas.GDQuestUI').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, target, 0),
    allbinary_java:init_field(This, reward, 0),
    allbinary_java:init_field(This, progress, 0),
    allbinary_java:init_field(This, claimed, false),
    ok.

'$fields'() -> [title, target, reward, progress, claimed].


new(Title, Target, Reward) when (is_list(Title) orelse Title =:= undefined), is_integer(Target), is_integer(Reward) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Target, Reward),
    This.

'$init'(This, Title, Target, Reward) when (is_list(Title) orelse Title =:= undefined), is_integer(Target), is_integer(Reward) ->
    init_fields(This),
        allbinary_java:rput({This, title}, Title),
        erlang:put({This, target}, erlang:max(1, Target)),
        erlang:put({This, reward}, Reward).

