% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDAnimation').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, useMultipleDirections, false),
    erlang:put({This, directionList}, 'BasicArrayListD':new()),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        ProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'NAME'}))),
        erlang:put({This, useMultipleDirections}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({ProjectStrings, 'USE_MULTIPLE_DIRECTIONS'}))),
        JsonArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({ProjectStrings, 'DIRECTIONS'})),
        Size = (erlang:get({JsonArray, '$class'})):length(JsonArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):add(Target_N66121, 'GDDirection':new((erlang:get({JsonArray, '$class'})):getJSONObject(JsonArray, Index))) end)(erlang:get({This, directionList}))
        end, allbinary_java:seq(0, Size - 1)).

