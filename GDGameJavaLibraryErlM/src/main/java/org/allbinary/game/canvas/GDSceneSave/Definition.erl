% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDSceneSave
% import java.util.ArrayList
% import java.util.HashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDSceneSave
% import org.allbinary.game.canvas.GDSceneSave.Profiles
% import org.allbinary.game.canvas.GDExtensionObjectList

-module('Definition').
-allbinary_package('org.allbinary.game.canvas.GDSceneSave').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'profiles_pDefinition'}, 'HashMap':new()),
    allbinary_java:rput({This,'types_pDefinition'}, 'HashMap':new()),
    allbinary_java:rput({This,'globals_pDefinition'}, 'ArrayList':new()),
    allbinary_java:rput({This,'locals_pDefinition'}, 'ArrayList':new()),
    ok.

'$fields'() -> ['profiles_pDefinition', 'types_pDefinition', 'globals_pDefinition', 'locals_pDefinition'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


variable(This, Name, Global) when (is_list(Name) orelse Name =:= undefined), is_boolean(Global) ->
        case Global of
            true ->
            (fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):add(Target_N66145, Name) end)(erlang:get({This, 'globals_pDefinition'}));
            false ->
            (fun(Target_N66104) -> (erlang:get({Target_N66104, '$class'})):add(Target_N66104, Name) end)(erlang:get({This, 'locals_pDefinition'}))
        end.

anyType(This, Name, Factory, Standard, Profiles) when (is_list(Name) orelse Name =:= undefined), is_boolean(Standard), (is_list(Profiles) orelse Profiles =:= undefined) ->
        (fun(Target_N66247) -> (erlang:get({Target_N66247, '$class'})):put(Target_N66247, Name, 'Profiles':new(Standard, Profiles)) end)(erlang:get({This, 'profiles_pDefinition'})),
        (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):put(Target_N66312, Name, Factory) end)(erlang:get({This, 'types_pDefinition'})).

