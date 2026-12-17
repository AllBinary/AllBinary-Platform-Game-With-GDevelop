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

-module('GDSprite').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, hasCustomCollisionMask, false),
    allbinary_java:init_field(This, imageAsString, undefined),
    erlang:put({This, pointList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, originPoint, undefined),
    allbinary_java:init_field(This, centerPoint, undefined),
    erlang:put({This, polygon2dList}, 'BasicArrayListD':new()),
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
        erlang:put({This, hasCustomCollisionMask}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({ProjectStrings, 'HAS_CUSTOM_COLLISION_MASK'}))),
        erlang:put({This, imageAsString}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'IMAGE'}))),
        JsonArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({ProjectStrings, 'POINTS'})),
        Size = (erlang:get({JsonArray, '$class'})):length(JsonArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):add(Target_N66235, 'GDPoint':new((erlang:get({JsonArray, '$class'})):getJSONObject(JsonArray, Index))) end)(erlang:get({This, pointList}))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:put({This, originPoint}, 'GDPoint':new((erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({ProjectStrings, 'ORIGIN_POINTS'})))),
        erlang:put({This, centerPoint}, 'GDPoint':new((erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({ProjectStrings, 'CENTER_POINTS'})))),
        Polygon2dJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({ProjectStrings, 'CUSTOM_COLLISION_MASK'})),
        Size2 = (erlang:get({Polygon2dJSONArray, '$class'})):length(Polygon2dJSONArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66632) -> (erlang:get({Target_N66632, '$class'})):add(Target_N66632, 'GDPolygon2d':new((erlang:get({Polygon2dJSONArray, '$class'})):getJSONArray(Polygon2dJSONArray, Index))) end)(erlang:get({This, polygon2dList}))
        end, allbinary_java:seq(0, Size2 - 1)).

