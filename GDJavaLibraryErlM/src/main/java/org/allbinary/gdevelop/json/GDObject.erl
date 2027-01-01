% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDObject').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, jsonObject, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, tags, undefined),
    allbinary_java:rput({This,variableList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,effectsList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,behaviorContentList}, 'BasicArrayListD':new()),
    ok.

'$fields'() -> [jsonObject, type, name, tags, variableList, effectsList, behaviorContentList].


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65981'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65981'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65981', size}]] end,
        try
        allbinary_java:rput({This, jsonObject}, JsonObject),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        allbinary_java:rput({This, type}, Type),
        allbinary_java:rput({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({GdProjectStrings, 'NAME'}))),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'TAGS'})) of
            true ->
            allbinary_java:rput({This, tags}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({GdProjectStrings, 'TAGS'})));
            false ->
            allbinary_java:rput({This, tags}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        VariableJSONArray = case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'VARIABLES'})) of true -> (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, allbinary_java:handout({GdProjectStrings, 'VARIABLES'})); false -> 'JSONArray':new() end,
        erlang:put({local, ?MODULE, 'N65981', size}, (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):add(Target_N66472, 'GDVariable':new((erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index))) end)(erlang:get({This, variableList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65981', size}) - 1)),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'EFFECTS'})) of
            true ->
            EffectsJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, allbinary_java:handout({GdProjectStrings, 'EFFECTS'})),
            erlang:put({local, ?MODULE, 'N65981', size}, (erlang:get({EffectsJSONArray, '$class'})):length(EffectsJSONArray)),
            lists:foreach(fun(Index) ->
                (fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):add(Target_N66759, 'GDEffect':new((erlang:get({EffectsJSONArray, '$class'})):getJSONObject(EffectsJSONArray, Index))) end)(erlang:get({This, effectsList}))
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65981', size}) - 1));
            false -> ok
        end,
        BehaviorsJSONArray = case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'BEHAVIORS'})) of true -> (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, allbinary_java:handout({GdProjectStrings, 'BEHAVIORS'})); false -> 'JSONArray':new() end,
        erlang:put({local, ?MODULE, 'N65981', size}, (erlang:get({BehaviorsJSONArray, '$class'})):length(BehaviorsJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N67057) -> (erlang:get({Target_N67057, '$class'})):add(Target_N67057, 'GDBehavior':new((erlang:get({BehaviorsJSONArray, '$class'})):getJSONObject(BehaviorsJSONArray, Index))) end)(erlang:get({This, behaviorContentList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65981', size}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65981'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

