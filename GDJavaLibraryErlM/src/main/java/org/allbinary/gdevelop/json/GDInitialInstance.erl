% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.util.ABHashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDInitialInstance').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, numberPropertiesMap}, 'ABHashMap':new()),
    erlang:put({This, stringPropertiesMap}, 'ABHashMap':new()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, angle, 0.0),
    allbinary_java:init_field(This, zOrder, 0),
    allbinary_java:init_field(This, layer, undefined),
    allbinary_java:init_field(This, personalizedSize, false),
    allbinary_java:init_field(This, width, 0.0),
    allbinary_java:init_field(This, height, 0.0),
    erlang:put({This, initialVariableList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, persistentUuid, undefined),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66232'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66232'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66232', size}, {local, ?MODULE, 'N66232', nextJSONObject}, {local, ?MODULE, 'N66232', name}, {local, ?MODULE, 'N66232', valueAsDouble}, {local, ?MODULE, 'N66232', value}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        erlang:put({This, x}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'X'}))),
        erlang:put({This, y}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'Y'}))),
        erlang:put({This, angle}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'ANGLE'}))),
        erlang:put({This, zOrder}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'Z_ORDER'}))),
        erlang:put({This, personalizedSize}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'CUSTOM_SIZE'}))),
        erlang:put({This, layer}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'LAYER'}))),
        erlang:put({This, width}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'WIDTH'}))),
        erlang:put({This, height}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'HEIGHT'}))),
        erlang:put({This, persistentUuid}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'PERSISTED_UUID'}))),
        NumberPropertiesJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'NUMBER_PROPERTIES'})),
        erlang:put({local, ?MODULE, 'N66232', size}, (erlang:get({NumberPropertiesJSONArray, '$class'})):length(NumberPropertiesJSONArray)),
        erlang:put({local, ?MODULE, 'N66232', nextJSONObject}, undefined),
        erlang:put({local, ?MODULE, 'N66232', name}, undefined),
        erlang:put({local, ?MODULE, 'N66232', valueAsDouble}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66232', nextJSONObject}, (erlang:get({NumberPropertiesJSONArray, '$class'})):getJSONObject(NumberPropertiesJSONArray, Index)),
            erlang:put({local, ?MODULE, 'N66232', name}, (fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):getString(Target_N67100, erlang:get({GdProjectStrings, 'NAME'})) end)(erlang:get({local, ?MODULE, 'N66232', nextJSONObject}))),
            erlang:put({local, ?MODULE, 'N66232', valueAsDouble}, (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):getDouble(Target_N67152, erlang:get({GdProjectStrings, 'VALUE'})) end)(erlang:get({local, ?MODULE, 'N66232', nextJSONObject}))),
            (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):put(Target_N67192, erlang:get({local, ?MODULE, 'N66232', name}), erlang:get({local, ?MODULE, 'N66232', valueAsDouble})) end)(erlang:get({This, numberPropertiesMap}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66232', size}) - 1)),
        StringPropertiesJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'STRING_PROPERTIES'})),
        erlang:put({local, ?MODULE, 'N66232', size}, (erlang:get({StringPropertiesJSONArray, '$class'})):length(StringPropertiesJSONArray)),
        erlang:put({local, ?MODULE, 'N66232', value}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66232', nextJSONObject}, (erlang:get({StringPropertiesJSONArray, '$class'})):getJSONObject(StringPropertiesJSONArray, Index)),
            erlang:put({local, ?MODULE, 'N66232', name}, (fun(Target_N67493) -> (erlang:get({Target_N67493, '$class'})):getString(Target_N67493, erlang:get({GdProjectStrings, 'NAME'})) end)(erlang:get({local, ?MODULE, 'N66232', nextJSONObject}))),
            erlang:put({local, ?MODULE, 'N66232', value}, (fun(Target_N67545) -> (erlang:get({Target_N67545, '$class'})):getString(Target_N67545, erlang:get({GdProjectStrings, 'VALUE'})) end)(erlang:get({local, ?MODULE, 'N66232', nextJSONObject}))),
            (fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):put(Target_N67585, erlang:get({local, ?MODULE, 'N66232', name}), erlang:get({local, ?MODULE, 'N66232', value})) end)(erlang:get({This, stringPropertiesMap}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66232', size}) - 1)),
        VariableJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'INITIAL_VARIABLE'})),
        erlang:put({local, ?MODULE, 'N66232', size}, (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):add(Target_N67803, 'GDVariable':new((erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index))) end)(erlang:get({This, initialVariableList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66232', size}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66232'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

