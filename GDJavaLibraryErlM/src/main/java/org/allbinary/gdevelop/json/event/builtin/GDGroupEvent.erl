% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.allbinary.gdevelop.json.event.GDExpression
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDGroupEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDEvent', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, source, undefined),
    allbinary_java:init_field(This, creationTime, 0),
    allbinary_java:init_field(This, colorR, 0),
    allbinary_java:init_field(This, colorG, 0),
    allbinary_java:init_field(This, colorB, 0),
    erlang:put({This, parametersExpressionList}, 'BasicArrayListD':new()),
    erlang:put({This, eventList}, 'BasicArrayListD':new()),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66094'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66094'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66094', size}, {local, ?MODULE, 'N66094', nextJSONObject}]] end,
        try
        'GDEvent':'$init'(This, Type, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        EventFactory = 'GDEventFactory':getInstance(),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        erlang:put({This, source}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'SOURCE'}))),
        erlang:put({This, creationTime}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'CREATION_TIME'}))),
        erlang:put({This, colorR}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'COLOR_R'}))),
        erlang:put({This, colorG}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'COLOR_G'}))),
        erlang:put({This, colorB}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'COLOR_B'}))),
        ExpressionJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'PARAMETERS'})),
        erlang:put({local, ?MODULE, 'N66094', size}, (erlang:get({ExpressionJSONArray, '$class'})):length(ExpressionJSONArray)),
        erlang:put({local, ?MODULE, 'N66094', nextJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):add(Target_N66702, 'GDExpression':new((erlang:get({ExpressionJSONArray, '$class'})):getString(ExpressionJSONArray, Index))) end)(erlang:get({This, parametersExpressionList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66094', size}) - 1)),
        EventJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'EVENTS'})),
        erlang:put({local, ?MODULE, 'N66094', size}, (erlang:get({EventJSONArray, '$class'})):length(EventJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66094', nextJSONObject}, (erlang:get({EventJSONArray, '$class'})):getJSONObject(EventJSONArray, Index)),
            (fun(Target_N66990) -> (erlang:get({Target_N66990, '$class'})):add(Target_N66990, (erlang:get({EventFactory, '$class'})):create(EventFactory, erlang:get({local, ?MODULE, 'N66094', nextJSONObject}))) end)(erlang:get({This, eventList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66094', size}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66094'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

