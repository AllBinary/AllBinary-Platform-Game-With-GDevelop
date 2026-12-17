% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.gdevelop.json.resource.GDResourceFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDResourcesManager').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_GDRESOURCEMANAGER'}, 'GDResourcesManager':new(erlang:get(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT')))),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'RESOURCES_pGDResourcesManager'}, "GDResources: "),
    erlang:put({This, resourceList}, 'BasicArrayListD':new()),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65979'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65979'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65979', nextJSONObject}]] end,
        try
        case (JsonObject =:= erlang:get(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT'))) of
            true ->
            ok;
            false ->
            CommonStrings = 'CommonStrings':getInstance(),
            GdProjectStrings = 'GDProjectStrings':getInstance(),
            ResourceFactory = 'GDResourceFactory':getInstance(),
            ConditionJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'RESOURCES'})),
            Size = (erlang:get({ConditionJSONArray, '$class'})):length(ConditionJSONArray),
            erlang:put({local, ?MODULE, 'N65979', nextJSONObject}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65979', nextJSONObject}, (erlang:get({ConditionJSONArray, '$class'})):getJSONObject(ConditionJSONArray, Index)),
                (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):add(Target_N66364, (erlang:get({ResourceFactory, '$class'})):create(ResourceFactory, erlang:get({local, ?MODULE, 'N65979', nextJSONObject}))) end)(erlang:get({This, resourceList}))
            end, allbinary_java:seq(0, Size - 1)),
            (fun(Target_N66483) -> (erlang:get({Target_N66483, '$class'})):putF(Target_N66483, allbinary_java:string_concat([erlang:get({This, 'RESOURCES_pGDResourcesManager'}), (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):size(Target_N66518) end)(erlang:get({This, resourceList}))]), This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65979'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

