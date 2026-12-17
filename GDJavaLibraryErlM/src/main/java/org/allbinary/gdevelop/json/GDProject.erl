% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONException
% import org.json.JSONObject

-module('GDProject').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'LOAD_pGDProject'}, "load"),
    erlang:put({This, 'OBJECTS_pGDProject'}, "GDObjects: "),
    erlang:put({This, 'VARIABLES_pGDProject'}, "GDVariables: "),
    erlang:put({This, 'LAYOUTS_pGDProject'}, "GDLayouts: "),
    erlang:put({This, 'EXTERNAL_LAYOUT_pGDProject'}, "GDExternalLayouts: "),
    erlang:put({This, gdIde}, 'GDIde':new()),
    erlang:put({This, packageName}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, version}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, gameResolutionSize}, erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))),
    allbinary_java:init_field(This, maxFPS, 0),
    allbinary_java:init_field(This, minFPS, 0),
    allbinary_java:init_field(This, verticalSyncActivatedByDefault, false),
    erlang:put({This, scaleMode}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, adaptGameResolutionAtRuntime, false),
    erlang:put({This, sizeOnStartupMode}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, projectUuid}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, resourcesManager}, erlang:get(allbinary_java:static_key('GDResourcesManager', 'NULL_GDRESOURCEMANAGER'))),
    erlang:put({This, objectList}, 'BasicArrayListD':new()),
    erlang:put({This, variableList}, 'BasicArrayListD':new()),
    erlang:put({This, layoutList}, 'BasicArrayListD':new()),
    erlang:put({This, externalLayoutList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws JSONException
load(This, GameAsConfiguration) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66829'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66829'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66829', size}, {local, ?MODULE, 'N66829', objectJSONObject}]] end,
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        (fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):load(Target_N66890, GameAsConfiguration) end)(erlang:get({This, gdIde})),
        Properties = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, erlang:get({GdProjectStrings, 'PROPERTIES'})),
        erlang:put({This, packageName}, (erlang:get({Properties, '$class'})):getString(Properties, erlang:get({GdProjectStrings, 'PACKAGE_NAME'}))),
        erlang:put({This, name}, (erlang:get({Properties, '$class'})):getString(Properties, erlang:get({GdProjectStrings, 'NAME'}))),
        erlang:put({This, version}, (erlang:get({Properties, '$class'})):getString(Properties, erlang:get({GdProjectStrings, 'VERSION'}))),
        Width = (erlang:get({Properties, '$class'})):getInt(Properties, erlang:get({GdProjectStrings, 'WINDOW_WIDTH'})),
        Height = (erlang:get({Properties, '$class'})):getInt(Properties, erlang:get({GdProjectStrings, 'WINDOW_HEIGHT'})),
        erlang:put({This, gameResolutionSize}, 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), Width, Height)),
        erlang:put({This, maxFPS}, (erlang:get({Properties, '$class'})):getInt(Properties, erlang:get({GdProjectStrings, 'MAX_FPS'}))),
        erlang:put({This, minFPS}, (erlang:get({Properties, '$class'})):getInt(Properties, erlang:get({GdProjectStrings, 'MIN_FPS'}))),
        erlang:put({This, verticalSyncActivatedByDefault}, (erlang:get({Properties, '$class'})):getBoolean(Properties, erlang:get({GdProjectStrings, 'VERTICAL_SYNC'}))),
        erlang:put({This, scaleMode}, (erlang:get({Properties, '$class'})):getString(Properties, erlang:get({GdProjectStrings, 'SCALE_MODE'}))),
        erlang:put({This, adaptGameResolutionAtRuntime}, (erlang:get({Properties, '$class'})):getBoolean(Properties, erlang:get({GdProjectStrings, 'ADAPT_GAME_RESOLUTION_AT_RUNTIME'}))),
        erlang:put({This, sizeOnStartupMode}, (erlang:get({Properties, '$class'})):getString(Properties, erlang:get({GdProjectStrings, 'SIZE_ON_STARTUP_MODE'}))),
        erlang:put({This, projectUuid}, (erlang:get({Properties, '$class'})):getString(Properties, erlang:get({GdProjectStrings, 'PROJECT_UUID'}))),
        ResourceJSONObject = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, erlang:get({GdProjectStrings, 'RESOURCES'})),
        erlang:put({This, resourcesManager}, 'GDResourcesManager':new(ResourceJSONObject)),
        ObjectFactory = 'GDObjectFactory':getInstance(),
        ObjectJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'OBJECTS'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({ObjectJSONArray, '$class'})):length(ObjectJSONArray)),
        erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, (erlang:get({ObjectJSONArray, '$class'})):getJSONObject(ObjectJSONArray, Index)),
            (fun(Target_N68098) -> (erlang:get({Target_N68098, '$class'})):add(Target_N68098, (erlang:get({ObjectFactory, '$class'})):create(ObjectFactory, erlang:get({local, ?MODULE, 'N66829', objectJSONObject}))) end)(erlang:get({This, objectList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N68217) -> (erlang:get({Target_N68217, '$class'})):putF(Target_N68217, allbinary_java:string_concat([erlang:get({This, 'OBJECTS_pGDProject'}), (fun(Target_N68252) -> (erlang:get({Target_N68252, '$class'})):size(Target_N68252) end)(erlang:get({This, objectList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil})),
        VariableJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'VARIABLES'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N68402) -> (erlang:get({Target_N68402, '$class'})):add(Target_N68402, 'GDVariable':new((erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index))) end)(erlang:get({This, variableList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N68536) -> (erlang:get({Target_N68536, '$class'})):putF(Target_N68536, allbinary_java:string_concat([erlang:get({This, 'VARIABLES_pGDProject'}), (fun(Target_N68571) -> (erlang:get({Target_N68571, '$class'})):size(Target_N68571) end)(erlang:get({This, variableList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil})),
        LayoutsJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'LAYOUTS'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({LayoutsJSONArray, '$class'})):length(LayoutsJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, (erlang:get({LayoutsJSONArray, '$class'})):getJSONObject(LayoutsJSONArray, Index)),
            (fun(Target_N68765) -> (erlang:get({Target_N68765, '$class'})):add(Target_N68765, 'GDLayout':new(erlang:get({local, ?MODULE, 'N66829', objectJSONObject}))) end)(erlang:get({This, layoutList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N68880) -> (erlang:get({Target_N68880, '$class'})):putF(Target_N68880, allbinary_java:string_concat([erlang:get({This, 'LAYOUTS_pGDProject'}), (fun(Target_N68915) -> (erlang:get({Target_N68915, '$class'})):size(Target_N68915) end)(erlang:get({This, layoutList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil})),
        ExternalLayoutsJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'EXTERNAL_LAYOUTS'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({ExternalLayoutsJSONArray, '$class'})):length(ExternalLayoutsJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, (erlang:get({ExternalLayoutsJSONArray, '$class'})):getJSONObject(ExternalLayoutsJSONArray, Index)),
            (fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):add(Target_N69109, 'GDExternalLayout':new(erlang:get({local, ?MODULE, 'N66829', objectJSONObject}))) end)(erlang:get({This, externalLayoutList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N69224) -> (erlang:get({Target_N69224, '$class'})):putF(Target_N69224, allbinary_java:string_concat([erlang:get({This, 'EXTERNAL_LAYOUT_pGDProject'}), (fun(Target_N69259) -> (erlang:get({Target_N69259, '$class'})):size(Target_N69259) end)(erlang:get({This, externalLayoutList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66829'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

