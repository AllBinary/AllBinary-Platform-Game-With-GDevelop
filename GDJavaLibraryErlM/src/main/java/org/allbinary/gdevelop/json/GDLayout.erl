% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.allbinary.gdevelop.json.event.builtin.GDEventFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDLayout').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, basicColor, undefined),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, standardSortMethod, false),
    allbinary_java:init_field(This, stopSoundsOnStartup, false),
    allbinary_java:init_field(This, disableInputWhenNotFocused, false),
    erlang:put({This, objectList}, 'BasicArrayListD':new()),
    erlang:put({This, initialInstanceList}, 'BasicArrayListD':new()),
    erlang:put({This, layerList}, 'BasicArrayListD':new()),
    erlang:put({This, 'variableList_pGDLayout'}, 'BasicArrayListD':new()),
    erlang:put({This, behaviorContentList}, 'BasicArrayListD':new()),
    erlang:put({This, eventList}, 'BasicArrayListD':new()),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66454'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66454'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66454', size}, {local, ?MODULE, 'N66454', nextJSONObject}, {local, ?MODULE, 'N66454', event}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        erlang:put({This, basicColor}, (fun(Target_N66585) -> (erlang:get({Target_N66585, '$class'})):createInstanceARGB(Target_N66585, erlang:get({'BasicColorUtil':getInstance(), 'ALPHA'}), (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'R'})), (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'G_V'})), (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({GdProjectStrings, 'B'})), erlang:get({This, name})) end)('BasicColorFactory':getInstance())),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'TITLE'})) of
            true ->
            erlang:put({This, title}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'TITLE'})));
            false ->
            erlang:put({This, title}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        erlang:put({This, standardSortMethod}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'STANDARD_SORT_METHOD'}))),
        erlang:put({This, stopSoundsOnStartup}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'STOP_SOUNDS_ON_STARTUP'}))),
        erlang:put({This, disableInputWhenNotFocused}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'DISABLE_INPUT_WHEN_NOT_FOCUSED'}))),
        ObjectFactory = 'GDObjectFactory':getInstance(),
        ObjectJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'OBJECTS'})),
        erlang:put({local, ?MODULE, 'N66454', size}, (erlang:get({ObjectJSONArray, '$class'})):length(ObjectJSONArray)),
        erlang:put({local, ?MODULE, 'N66454', nextJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66454', nextJSONObject}, (erlang:get({ObjectJSONArray, '$class'})):getJSONObject(ObjectJSONArray, Index)),
            (fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):add(Target_N67315, (erlang:get({ObjectFactory, '$class'})):create(ObjectFactory, erlang:get({local, ?MODULE, 'N66454', nextJSONObject}))) end)(erlang:get({This, objectList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66454', size}) - 1)),
        InitialInstancesJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'INSTANCES'})),
        erlang:put({local, ?MODULE, 'N66454', size}, (erlang:get({InitialInstancesJSONArray, '$class'})):length(InitialInstancesJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66454', nextJSONObject}, (erlang:get({InitialInstancesJSONArray, '$class'})):getJSONObject(InitialInstancesJSONArray, Index)),
            (fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):add(Target_N67588, 'GDInitialInstance':new(erlang:get({local, ?MODULE, 'N66454', nextJSONObject}))) end)(erlang:get({This, initialInstanceList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66454', size}) - 1)),
        VariableJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'VARIABLES'})),
        erlang:put({local, ?MODULE, 'N66454', size}, (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N67813) -> (erlang:get({Target_N67813, '$class'})):add(Target_N67813, 'GDVariable':new((erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index))) end)(erlang:get({This, 'variableList_pGDLayout'}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66454', size}) - 1)),
        LayersJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'LAYERS'})),
        erlang:put({local, ?MODULE, 'N66454', size}, (erlang:get({LayersJSONArray, '$class'})):length(LayersJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66454', nextJSONObject}, (erlang:get({LayersJSONArray, '$class'})):getJSONObject(LayersJSONArray, Index)),
            (fun(Target_N68101) -> (erlang:get({Target_N68101, '$class'})):add(Target_N68101, 'GDLayer':new(erlang:get({local, ?MODULE, 'N66454', nextJSONObject}))) end)(erlang:get({This, layerList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66454', size}) - 1)),
        BehaviorsJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'BEHAVIORS_SHARED_DATA'})),
        erlang:put({local, ?MODULE, 'N66454', size}, (erlang:get({BehaviorsJSONArray, '$class'})):length(BehaviorsJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66454', nextJSONObject}, (erlang:get({BehaviorsJSONArray, '$class'})):getJSONObject(BehaviorsJSONArray, Index)),
            (fun(Target_N68370) -> (erlang:get({Target_N68370, '$class'})):add(Target_N68370, 'GDBehavior':new(erlang:get({local, ?MODULE, 'N66454', nextJSONObject}))) end)(erlang:get({This, behaviorContentList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66454', size}) - 1)),
        EventFactory = 'GDEventFactory':getInstance(),
        EventJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'EVENTS'})),
        erlang:put({local, ?MODULE, 'N66454', size}, (erlang:get({EventJSONArray, '$class'})):length(EventJSONArray)),
        erlang:put({local, ?MODULE, 'N66454', event}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66454', event}, (erlang:get({EventFactory, '$class'})):create(EventFactory, (erlang:get({EventJSONArray, '$class'})):getJSONObject(EventJSONArray, Index))),
            case (erlang:get({local, ?MODULE, 'N66454', event}) =/= erlang:get(allbinary_java:static_key('GDEvent', 'NULL_GDEVENT'))) of
                true ->
                (fun(Target_N68902) -> (erlang:get({Target_N68902, '$class'})):add(Target_N68902, erlang:get({local, ?MODULE, 'N66454', event})) end)(erlang:get({This, eventList}));
                false ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N68822) -> (erlang:get({Target_N68822, '$class'})):put(Target_N68822, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), {'Exception'}) end)(erlang:get({This, logUtil}))
            end
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66454', size}) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66454'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

