% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDLayer').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, isVisible, false),
    allbinary_java:init_field(This, isLightingLayer, false),
    allbinary_java:init_field(This, followBaseLayerCamera, false),
    allbinary_java:init_field(This, ambientLightBasicColor, undefined),
    allbinary_java:rput({This,cameraList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,effectsList}, 'BasicArrayListD':new()),
    ok.

'$fields'() -> [name, isVisible, isLightingLayer, followBaseLayerCamera, ambientLightBasicColor, cameraList, effectsList].


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66017'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66017'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66017', name}, {local, ?MODULE, 'N66017', isVisible}, {local, ?MODULE, 'N66017', isLightingLayer}, {local, ?MODULE, 'N66017', followBaseLayerCamera}, {local, ?MODULE, 'N66017', ambientLightBasicColor}, {local, ?MODULE, 'N66017', nextJSONObject}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({local, ?MODULE, 'N66017', name}, undefined),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'NAME'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66017', name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({GdProjectStrings, 'NAME'})));
            false ->
            erlang:put({local, ?MODULE, 'N66017', name}, integer_to_list((erlang:get({This, '$class'})):hashCode(This), 16))
        end,
        allbinary_java:rput({This, name}, erlang:get({local, ?MODULE, 'N66017', name})),
        erlang:put({local, ?MODULE, 'N66017', isVisible}, false),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'VISIBILITY'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66017', isVisible}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, allbinary_java:handout({GdProjectStrings, 'VISIBILITY'})));
            false ->
            erlang:put({local, ?MODULE, 'N66017', isVisible}, false)
        end,
        erlang:put({This, isVisible}, erlang:get({local, ?MODULE, 'N66017', isVisible})),
        erlang:put({local, ?MODULE, 'N66017', isLightingLayer}, false),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'IS_LIGHTING_LAYER'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66017', isLightingLayer}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, allbinary_java:handout({GdProjectStrings, 'IS_LIGHTING_LAYER'})));
            false ->
            erlang:put({local, ?MODULE, 'N66017', isLightingLayer}, false)
        end,
        erlang:put({This, isLightingLayer}, erlang:get({local, ?MODULE, 'N66017', isLightingLayer})),
        erlang:put({local, ?MODULE, 'N66017', followBaseLayerCamera}, false),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'FOLLOW_BASE_LAYER_CAMERA'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66017', followBaseLayerCamera}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, allbinary_java:handout({GdProjectStrings, 'FOLLOW_BASE_LAYER_CAMERA'})));
            false ->
            erlang:put({local, ?MODULE, 'N66017', followBaseLayerCamera}, false)
        end,
        erlang:put({This, followBaseLayerCamera}, erlang:get({local, ?MODULE, 'N66017', followBaseLayerCamera})),
        erlang:put({local, ?MODULE, 'N66017', ambientLightBasicColor}, undefined),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'AMBIENT_LIGHT_COLOR_R'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66017', ambientLightBasicColor}, (fun(Target_N66953) -> (erlang:get({Target_N66953, '$class'})):createInstanceARGB(Target_N66953, allbinary_java:handout({'BasicColorUtil':getInstance(), 'ALPHA'}), (erlang:get({JsonObject, '$class'})):getInt(JsonObject, allbinary_java:handout({GdProjectStrings, 'AMBIENT_LIGHT_COLOR_R'})), (erlang:get({JsonObject, '$class'})):getInt(JsonObject, allbinary_java:handout({GdProjectStrings, 'AMBIENT_LIGHT_COLOR_G'})), (erlang:get({JsonObject, '$class'})):getInt(JsonObject, allbinary_java:handout({GdProjectStrings, 'AMBIENT_LIGHT_COLOR_B'})), erlang:get({This, name})) end)('BasicColorFactory':getInstance()));
            false ->
            erlang:put({local, ?MODULE, 'N66017', ambientLightBasicColor}, allbinary_java:handout({'BasicColorFactory':getInstance(), 'BLACK'}))
        end,
        allbinary_java:rput({This, ambientLightBasicColor}, erlang:get({local, ?MODULE, 'N66017', ambientLightBasicColor})),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'CAMERAS'})) of
            true ->
            CamerasJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, allbinary_java:handout({GdProjectStrings, 'CAMERAS'})),
            Size = (erlang:get({CamerasJSONArray, '$class'})):length(CamerasJSONArray),
            erlang:put({local, ?MODULE, 'N66017', nextJSONObject}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66017', nextJSONObject}, (erlang:get({CamerasJSONArray, '$class'})):getJSONObject(CamerasJSONArray, Index)),
                (fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):add(Target_N67386, 'GDLayer':new(erlang:get({local, ?MODULE, 'N66017', nextJSONObject}))) end)(erlang:get({This, cameraList}))
            end, allbinary_java:seq(0, Size - 1));
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66017'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

