% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDExternalLayout').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    erlang:put({This, initialInstanceList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, associatedLayout, undefined),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65795'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65795'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65795', nextJSONObject}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        InitialInstancesJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'INSTANCES'})),
        Size = (erlang:get({InitialInstancesJSONArray, '$class'})):length(InitialInstancesJSONArray),
        erlang:put({local, ?MODULE, 'N65795', nextJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65795', nextJSONObject}, (erlang:get({InitialInstancesJSONArray, '$class'})):getJSONObject(InitialInstancesJSONArray, Index)),
            (fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):add(Target_N66105, 'GDInitialInstance':new(erlang:get({local, ?MODULE, 'N65795', nextJSONObject}))) end)(erlang:get({This, initialInstanceList}))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({This, associatedLayout}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'ASSOCIATED_LAYOUT'})))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65795'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

