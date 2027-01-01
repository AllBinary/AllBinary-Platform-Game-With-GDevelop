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
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, tilemapJsonFile, undefined),
    allbinary_java:init_field(This, tilesetJsonFile, undefined),
    allbinary_java:init_field(This, tilemapAtlasImage, undefined),
    allbinary_java:init_field(This, displayMode, undefined),
    allbinary_java:init_field(This, layerIndex, 0),
    allbinary_java:init_field(This, levelIndex, 0),
    allbinary_java:init_field(This, animationSpeedScale, undefined),
    allbinary_java:init_field(This, animationFps, undefined),
    allbinary_java:rput({This,directionList}, 'BasicArrayListD':new()),
    ok.

'$fields'() -> [tilemapJsonFile, tilesetJsonFile, tilemapAtlasImage, displayMode, layerIndex, levelIndex, animationSpeedScale, animationFps, directionList].


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        ProjectStrings = 'GDProjectStrings':getInstance(),
        allbinary_java:rput({This, tilemapJsonFile}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({ProjectStrings, 'TILEMAP_JSON_FILE'}))),
        allbinary_java:rput({This, tilesetJsonFile}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({ProjectStrings, 'TILESET_JSON_FILE'}))),
        allbinary_java:rput({This, tilemapAtlasImage}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({ProjectStrings, 'TILEMAP_ATLAS_IMAGE'}))),
        allbinary_java:rput({This, displayMode}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({ProjectStrings, 'DISPLAY_MODE'}))),
        erlang:put({This, layerIndex}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, allbinary_java:handout({ProjectStrings, 'LAYER_INDEX'}))),
        erlang:put({local, ?MODULE, 'N66007', levelIndex}, 0),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({ProjectStrings, 'LEVEL_INDEX'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66007', levelIndex}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, allbinary_java:handout({ProjectStrings, 'LEVEL_INDEX'})));
            false -> ok
        end,
        erlang:put({This, levelIndex}, erlang:get({local, ?MODULE, 'N66007', levelIndex})),
        allbinary_java:rput({This, animationSpeedScale}, 'Double':valueOf((erlang:get({JsonObject, '$class'})):getDouble(JsonObject, allbinary_java:handout({ProjectStrings, 'ANIMATION_SPEED_SCALE'})))),
        allbinary_java:rput({This, animationFps}, 'Double':valueOf((erlang:get({JsonObject, '$class'})):getDouble(JsonObject, allbinary_java:handout({ProjectStrings, 'ANIMATION_FPS'})))).

