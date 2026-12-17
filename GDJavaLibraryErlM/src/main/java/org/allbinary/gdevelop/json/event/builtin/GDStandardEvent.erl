% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.allbinary.gdevelop.json.event.GDInstruction
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDStandardEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDEvent', Function, Arguments).

init_fields(This) ->
    erlang:put({This, conditionList}, 'BasicArrayListD':new()),
    erlang:put({This, actionList}, 'BasicArrayListD':new()),
    erlang:put({This, eventList}, 'BasicArrayListD':new()),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65996'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65996'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65996', size}, {local, ?MODULE, 'N65996', nextJSONObject}]] end,
        try
        'GDEvent':'$init'(This, Type, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        EventFactory = 'GDEventFactory':getInstance(),
        ConditionJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'CONDITIIONS'})),
        erlang:put({local, ?MODULE, 'N65996', size}, (erlang:get({ConditionJSONArray, '$class'})):length(ConditionJSONArray)),
        erlang:put({local, ?MODULE, 'N65996', nextJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65996', nextJSONObject}, (erlang:get({ConditionJSONArray, '$class'})):getJSONObject(ConditionJSONArray, Index)),
            (fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):add(Target_N66318, 'GDInstruction':new(erlang:get({local, ?MODULE, 'N65996', nextJSONObject}))) end)(erlang:get({This, conditionList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65996', size}) - 1)),
        ActionJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'ACTIONS'})),
        erlang:put({local, ?MODULE, 'N65996', size}, (erlang:get({ActionJSONArray, '$class'})):length(ActionJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65996', nextJSONObject}, (erlang:get({ActionJSONArray, '$class'})):getJSONObject(ActionJSONArray, Index)),
            (fun(Target_N66587) -> (erlang:get({Target_N66587, '$class'})):add(Target_N66587, 'GDInstruction':new(erlang:get({local, ?MODULE, 'N65996', nextJSONObject}))) end)(erlang:get({This, actionList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65996', size}) - 1)),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'EVENTS'})) of
            true ->
            EventJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'EVENTS'})),
            erlang:put({local, ?MODULE, 'N65996', size}, (erlang:get({EventJSONArray, '$class'})):length(EventJSONArray)),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65996', nextJSONObject}, (erlang:get({EventJSONArray, '$class'})):getJSONObject(EventJSONArray, Index)),
                (fun(Target_N66899) -> (erlang:get({Target_N66899, '$class'})):add(Target_N66899, (erlang:get({EventFactory, '$class'})):create(EventFactory, erlang:get({local, ?MODULE, 'N65996', nextJSONObject}))) end)(erlang:get({This, eventList}))
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N65996', size}) - 1));
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65996'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

