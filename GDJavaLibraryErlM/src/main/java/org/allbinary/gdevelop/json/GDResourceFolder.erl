% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDResourceFolder').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'RESOURCES'}, "Resources: "),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:rput({This,resourceList}, 'BasicArrayListD':new()),
    ok.

'$fields'() -> [logUtil, name, resourceList].


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65909'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65909'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65909', nextJSONObject}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        allbinary_java:rput({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({GdProjectStrings, 'NAME'}))),
        JsonArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'RESOURCES'})),
        Size = (erlang:get({JsonArray, '$class'})):length(JsonArray),
        erlang:put({local, ?MODULE, 'N65909', nextJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65909', nextJSONObject}, (erlang:get({JsonArray, '$class'})):getJSONObject(JsonArray, Index)),
            (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):add(Target_N66219, (fun(Target_N66239) -> (erlang:get({Target_N66239, '$class'})):getString(Target_N66239, allbinary_java:handout({GdProjectStrings, 'NAME'})) end)(erlang:get({local, ?MODULE, 'N65909', nextJSONObject}))) end)(erlang:get({This, resourceList}))
        end, allbinary_java:seq(0, Size - 1)),
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):putF(Target_N66396, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GDResourceFolder', 'RESOURCES')), (fun(Target_N66436) -> (erlang:get({Target_N66436, '$class'})):size(Target_N66436) end)(erlang:get({This, resourceList}))]), This, allbinary_java:handout({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65909'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

