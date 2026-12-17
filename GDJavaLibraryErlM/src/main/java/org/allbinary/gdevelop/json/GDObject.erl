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

init_fields(This) ->
    allbinary_java:init_field(This, jsonObject, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, tags, undefined),
    erlang:put({This, variableList}, 'BasicArrayListD':new()),
    erlang:put({This, effectsList}, 'BasicArrayListD':new()),
    erlang:put({This, behaviorContentList}, 'BasicArrayListD':new()),
    ok.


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
        erlang:put({This, jsonObject}, JsonObject),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, type}, Type),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'TAGS'})) of
            true ->
            erlang:put({This, tags}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'TAGS'})));
            false ->
            erlang:put({This, tags}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        VariableJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'VARIABLES'})),
        erlang:put({local, ?MODULE, 'N65981', size}, (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):add(Target_N66421, 'GDVariable':new((erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index))) end)(erlang:get({This, variableList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65981', size}) - 1)),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'EFFECTS'})) of
            true ->
            EffectsJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'EFFECTS'})),
            erlang:put({local, ?MODULE, 'N65981', size}, (erlang:get({EffectsJSONArray, '$class'})):length(EffectsJSONArray)),
            lists:foreach(fun(Index) ->
                (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):add(Target_N66708, 'GDEffect':new((erlang:get({EffectsJSONArray, '$class'})):getJSONObject(EffectsJSONArray, Index))) end)(erlang:get({This, effectsList}))
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65981', size}) - 1));
            false -> ok
        end,
        BehaviorsJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'BEHAVIORS'})),
        erlang:put({local, ?MODULE, 'N65981', size}, (erlang:get({BehaviorsJSONArray, '$class'})):length(BehaviorsJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N66955) -> (erlang:get({Target_N66955, '$class'})):add(Target_N66955, 'GDBehavior':new((erlang:get({BehaviorsJSONArray, '$class'})):getJSONObject(BehaviorsJSONArray, Index))) end)(erlang:get({This, behaviorContentList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65981', size}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65981'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

