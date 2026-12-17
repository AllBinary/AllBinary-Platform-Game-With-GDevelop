% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.graphics.PointFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDPolygon2d').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, pointList}, 'BasicArrayListD':new()),
    ok.


new(JsonArray) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonArray),
    This.

'$init'(This, JsonArray) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65788'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65788'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65788', jsonObject}]] end,
        try
        PointFactory = 'PointFactory':getInstance(),
        ProjectStrings = 'GDProjectStrings':getInstance(),
        Size = (erlang:get({JsonArray, '$class'})):length(JsonArray),
        erlang:put({local, ?MODULE, 'N65788', jsonObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65788', jsonObject}, (erlang:get({JsonArray, '$class'})):getJSONObject(JsonArray, Index)),
            (fun(Target_N66024) -> (erlang:get({Target_N66024, '$class'})):add(Target_N66024, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, (fun(Target_N66061) -> (erlang:get({Target_N66061, '$class'})):getInt(Target_N66061, erlang:get({ProjectStrings, 'X'})) end)(erlang:get({local, ?MODULE, 'N65788', jsonObject})), (fun(Target_N66096) -> (erlang:get({Target_N66096, '$class'})):getInt(Target_N66096, erlang:get({ProjectStrings, 'Y'})) end)(erlang:get({local, ?MODULE, 'N65788', jsonObject})))) end)(erlang:get({This, pointList}))
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65788'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

