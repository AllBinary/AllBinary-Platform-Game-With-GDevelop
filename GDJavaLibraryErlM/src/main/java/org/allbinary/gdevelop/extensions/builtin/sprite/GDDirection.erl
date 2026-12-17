% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDDirection').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, looping, false),
    allbinary_java:init_field(This, timeBetweenFrames, 0),
    erlang:put({This, spriteList}, 'BasicArrayListD':new()),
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
        erlang:put({This, looping}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({ProjectStrings, 'LOOPING'}))),
        erlang:put({This, timeBetweenFrames}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({ProjectStrings, 'TIME_BETWEEN_FRAMES'}))),
        JsonArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({ProjectStrings, 'SPRITES'})),
        Size = (erlang:get({JsonArray, '$class'})):length(JsonArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):add(Target_N66206, 'GDSprite':new((erlang:get({JsonArray, '$class'})):getJSONObject(JsonArray, Index))) end)(erlang:get({This, spriteList}))
        end, allbinary_java:seq(0, Size - 1)).

