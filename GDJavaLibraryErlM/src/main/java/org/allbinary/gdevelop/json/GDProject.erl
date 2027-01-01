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
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    erlang:put({This,'LOAD_pGDProject'}, "load"),
    erlang:put({This,'OBJECTS_pGDProject'}, "GDObjects: "),
    erlang:put({This,'VARIABLES_pGDProject'}, "GDVariables: "),
    erlang:put({This,'LAYOUTS_pGDProject'}, "GDLayouts: "),
    erlang:put({This,'EXTERNAL_LAYOUT_pGDProject'}, "GDExternalLayouts: "),
    allbinary_java:rput({This,gdIde}, 'GDIde':new()),
    allbinary_java:rput({This,packageName}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,name}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,version}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,gameResolutionSize}, allbinary_java:handout(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))),
    allbinary_java:init_field(This, maxFPS, 0),
    allbinary_java:init_field(This, minFPS, 0),
    allbinary_java:init_field(This, verticalSyncActivatedByDefault, false),
    allbinary_java:rput({This,scaleMode}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, adaptGameResolutionAtRuntime, false),
    allbinary_java:rput({This,sizeOnStartupMode}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,projectUuid}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,resourcesManager}, allbinary_java:handout(allbinary_java:static_key('GDResourcesManager', 'NULL_GDRESOURCEMANAGER'))),
    allbinary_java:rput({This,objectList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,variableList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,layoutList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,externalLayoutList}, 'BasicArrayListD':new()),
    ok.

'$fields'() -> [logUtil, 'LOAD_pGDProject', 'OBJECTS_pGDProject', 'VARIABLES_pGDProject', 'LAYOUTS_pGDProject', 'EXTERNAL_LAYOUT_pGDProject', gdIde, packageName, name, version, gameResolutionSize, maxFPS, minFPS, verticalSyncActivatedByDefault, scaleMode, adaptGameResolutionAtRuntime, sizeOnStartupMode, projectUuid, resourcesManager, objectList, variableList, layoutList, externalLayoutList].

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
        Properties = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'PROPERTIES'})),
        allbinary_java:rput({This, packageName}, (erlang:get({Properties, '$class'})):getString(Properties, allbinary_java:handout({GdProjectStrings, 'PACKAGE_NAME'}))),
        allbinary_java:rput({This, name}, (erlang:get({Properties, '$class'})):getString(Properties, allbinary_java:handout({GdProjectStrings, 'NAME'}))),
        allbinary_java:rput({This, version}, (erlang:get({Properties, '$class'})):getString(Properties, allbinary_java:handout({GdProjectStrings, 'VERSION'}))),
        Width = (erlang:get({Properties, '$class'})):getInt(Properties, allbinary_java:handout({GdProjectStrings, 'WINDOW_WIDTH'})),
        Height = (erlang:get({Properties, '$class'})):getInt(Properties, allbinary_java:handout({GdProjectStrings, 'WINDOW_HEIGHT'})),
        allbinary_java:rput({This, gameResolutionSize}, 'GameRectangle':new(allbinary_java:handout({'PointFactory':getInstance(), 'ZERO_ZERO'}), Width, Height)),
        erlang:put({This, maxFPS}, (erlang:get({Properties, '$class'})):getInt(Properties, allbinary_java:handout({GdProjectStrings, 'MAX_FPS'}))),
        erlang:put({This, minFPS}, (erlang:get({Properties, '$class'})):getInt(Properties, allbinary_java:handout({GdProjectStrings, 'MIN_FPS'}))),
        erlang:put({This, verticalSyncActivatedByDefault}, (erlang:get({Properties, '$class'})):getBoolean(Properties, allbinary_java:handout({GdProjectStrings, 'VERTICAL_SYNC'}))),
        allbinary_java:rput({This, scaleMode}, (erlang:get({Properties, '$class'})):getString(Properties, allbinary_java:handout({GdProjectStrings, 'SCALE_MODE'}))),
        erlang:put({This, adaptGameResolutionAtRuntime}, ((erlang:get({Properties, '$class'})):has(Properties, allbinary_java:handout({GdProjectStrings, 'ADAPT_GAME_RESOLUTION_AT_RUNTIME'})) andalso (erlang:get({Properties, '$class'})):getBoolean(Properties, allbinary_java:handout({GdProjectStrings, 'ADAPT_GAME_RESOLUTION_AT_RUNTIME'})))),
        allbinary_java:rput({This, sizeOnStartupMode}, (erlang:get({Properties, '$class'})):getString(Properties, allbinary_java:handout({GdProjectStrings, 'SIZE_ON_STARTUP_MODE'}))),
        allbinary_java:rput({This, projectUuid}, case (erlang:get({Properties, '$class'})):has(Properties, allbinary_java:handout({GdProjectStrings, 'PROJECT_UUID'})) of true -> (erlang:get({Properties, '$class'})):getString(Properties, allbinary_java:handout({GdProjectStrings, 'PROJECT_UUID'})); false -> allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'}) end),
        ResourceJSONObject = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'RESOURCES'})),
        allbinary_java:rput({This, resourcesManager}, 'GDResourcesManager':new(ResourceJSONObject)),
        ObjectFactory = 'GDObjectFactory':getInstance(),
        ObjectJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'OBJECTS'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({ObjectJSONArray, '$class'})):length(ObjectJSONArray)),
        erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, (erlang:get({ObjectJSONArray, '$class'})):getJSONObject(ObjectJSONArray, Index)),
            (fun(Target_N68201) -> (erlang:get({Target_N68201, '$class'})):add(Target_N68201, (erlang:get({ObjectFactory, '$class'})):create(ObjectFactory, erlang:get({local, ?MODULE, 'N66829', objectJSONObject}))) end)(erlang:get({This, objectList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N68320) -> (erlang:get({Target_N68320, '$class'})):putF(Target_N68320, allbinary_java:string_concat([erlang:get({This, 'OBJECTS_pGDProject'}), (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):size(Target_N68355) end)(erlang:get({This, objectList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil})),
        VariableJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'VARIABLES'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({VariableJSONArray, '$class'})):length(VariableJSONArray)),
        lists:foreach(fun(Index) ->
            (fun(Target_N68505) -> (erlang:get({Target_N68505, '$class'})):add(Target_N68505, 'GDVariable':new((erlang:get({VariableJSONArray, '$class'})):getJSONObject(VariableJSONArray, Index))) end)(erlang:get({This, variableList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N68639) -> (erlang:get({Target_N68639, '$class'})):putF(Target_N68639, allbinary_java:string_concat([erlang:get({This, 'VARIABLES_pGDProject'}), (fun(Target_N68674) -> (erlang:get({Target_N68674, '$class'})):size(Target_N68674) end)(erlang:get({This, variableList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil})),
        LayoutsJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'LAYOUTS'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({LayoutsJSONArray, '$class'})):length(LayoutsJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, (erlang:get({LayoutsJSONArray, '$class'})):getJSONObject(LayoutsJSONArray, Index)),
            (fun(Target_N68868) -> (erlang:get({Target_N68868, '$class'})):add(Target_N68868, 'GDLayout':new(erlang:get({local, ?MODULE, 'N66829', objectJSONObject}))) end)(erlang:get({This, layoutList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N68983) -> (erlang:get({Target_N68983, '$class'})):putF(Target_N68983, allbinary_java:string_concat([erlang:get({This, 'LAYOUTS_pGDProject'}), (fun(Target_N69018) -> (erlang:get({Target_N69018, '$class'})):size(Target_N69018) end)(erlang:get({This, layoutList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil})),
        ExternalLayoutsJSONArray = (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'EXTERNAL_LAYOUTS'})),
        erlang:put({local, ?MODULE, 'N66829', size}, (erlang:get({ExternalLayoutsJSONArray, '$class'})):length(ExternalLayoutsJSONArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66829', objectJSONObject}, (erlang:get({ExternalLayoutsJSONArray, '$class'})):getJSONObject(ExternalLayoutsJSONArray, Index)),
            (fun(Target_N69212) -> (erlang:get({Target_N69212, '$class'})):add(Target_N69212, 'GDExternalLayout':new(erlang:get({local, ?MODULE, 'N66829', objectJSONObject}))) end)(erlang:get({This, externalLayoutList}))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N66829', size}) - 1)),
        (fun(Target_N69327) -> (erlang:get({Target_N69327, '$class'})):putF(Target_N69327, allbinary_java:string_concat([erlang:get({This, 'EXTERNAL_LAYOUT_pGDProject'}), (fun(Target_N69362) -> (erlang:get({Target_N69362, '$class'})):size(Target_N69362) end)(erlang:get({This, externalLayoutList}))]), This, erlang:get({This, 'LOAD_pGDProject'})) end)(erlang:get({This, logUtil}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66829'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

