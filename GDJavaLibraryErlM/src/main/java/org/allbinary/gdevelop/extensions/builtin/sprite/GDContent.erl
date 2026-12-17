% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONObject

-module('GDContent').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, tilemapJsonFile, undefined),
    allbinary_java:init_field(This, tilesetJsonFile, undefined),
    allbinary_java:init_field(This, tilemapAtlasImage, undefined),
    allbinary_java:init_field(This, displayMode, undefined),
    allbinary_java:init_field(This, layerIndex, 0),
    allbinary_java:init_field(This, levelIndex, 0),
    allbinary_java:init_field(This, animationSpeedScale, undefined),
    allbinary_java:init_field(This, animationFps, undefined),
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
        erlang:put({This, tilemapJsonFile}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'TILEMAP_JSON_FILE'}))),
        erlang:put({This, tilesetJsonFile}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'TILESET_JSON_FILE'}))),
        erlang:put({This, tilemapAtlasImage}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'TILEMAP_ATLAS_IMAGE'}))),
        erlang:put({This, displayMode}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'DISPLAY_MODE'}))),
        erlang:put({This, layerIndex}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({ProjectStrings, 'LAYER_INDEX'}))),
        LevelIndex = 0,
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({ProjectStrings, 'LEVEL_INDEX'})) of
            true ->
            (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({ProjectStrings, 'LEVEL_INDEX'}));
            false -> ok
        end,
        erlang:put({This, levelIndex}, LevelIndex),
        erlang:put({This, animationSpeedScale}, (erlang:get({JsonObject, '$class'})):getNumber(JsonObject, erlang:get({ProjectStrings, 'ANIMATION_SPEED_SCALE'}))),
        erlang:put({This, animationFps}, (erlang:get({JsonObject, '$class'})):getNumber(JsonObject, erlang:get({ProjectStrings, 'ANIMATION_FPS'}))).

