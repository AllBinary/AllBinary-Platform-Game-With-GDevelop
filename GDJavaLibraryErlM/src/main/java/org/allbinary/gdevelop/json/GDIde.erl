% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.logic.string.StringUtil
% import org.json.JSONArray
% import org.json.JSONException
% import org.json.JSONObject

-module('GDIde').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, major, 0),
    allbinary_java:init_field(This, minor, 0),
    allbinary_java:init_field(This, build, 0),
    allbinary_java:init_field(This, revision, 0),
    erlang:put({This, author}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, packageName}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, orientation}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, folderProject, false),
    erlang:put({This, latestCompilationDirectory}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, platformSpecificAssets}, erlang:get(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT'))),
    erlang:put({This, loadingScreen}, erlang:get(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT'))),
    erlang:put({This, extensionProperties}, erlang:get(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    erlang:put({This, currentPlatformName}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, platforms}, erlang:get(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    erlang:put({This, objectsGroups}, erlang:get(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    erlang:put({This, externalEvents}, erlang:get(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    erlang:put({This, eventsFunctionsExtensions}, erlang:get(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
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
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        VersionJSONObject = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, erlang:get({GdProjectStrings, 'GD_VERSION'})),
        erlang:put({This, major}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, erlang:get({GdProjectStrings, 'MAJOR'}))),
        erlang:put({This, minor}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, erlang:get({GdProjectStrings, 'MINOR'}))),
        erlang:put({This, build}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, erlang:get({GdProjectStrings, 'BUILD'}))),
        erlang:put({This, revision}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, erlang:get({GdProjectStrings, 'REVISION'}))),
        PropertiesJSONObject = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, erlang:get({GdProjectStrings, 'PROPERTIES'})),
        erlang:put({This, author}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, erlang:get({GdProjectStrings, 'AUTHOR'}))),
        erlang:put({This, packageName}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, erlang:get({GdProjectStrings, 'PACKAGE_NAME'}))),
        erlang:put({This, orientation}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, erlang:get({GdProjectStrings, 'ORIENTATION'}))),
        erlang:put({This, folderProject}, (erlang:get({PropertiesJSONObject, '$class'})):getBoolean(PropertiesJSONObject, erlang:get({GdProjectStrings, 'FOLDER_PROJECT'}))),
        erlang:put({This, latestCompilationDirectory}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, erlang:get({GdProjectStrings, 'LATEST_COMPILATION_DIRECTORY'}))),
        erlang:put({This, platformSpecificAssets}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONObject(PropertiesJSONObject, erlang:get({GdProjectStrings, 'PLATFORM_SPECIFIC_ASSETS'}))),
        erlang:put({This, loadingScreen}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONObject(PropertiesJSONObject, erlang:get({GdProjectStrings, 'LOADING_SCREEN'}))),
        erlang:put({This, extensionProperties}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONArray(PropertiesJSONObject, erlang:get({GdProjectStrings, 'EXTENSION_PROPERTIES'}))),
        erlang:put({This, currentPlatformName}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, erlang:get({GdProjectStrings, 'CURRENT_PLATFORM'}))),
        erlang:put({This, platforms}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONArray(PropertiesJSONObject, erlang:get({GdProjectStrings, 'PLATFORMS'}))),
        erlang:put({This, objectsGroups}, (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'OBJECT_GROUPS'}))),
        erlang:put({This, externalEvents}, (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'EXTERNAL_EVENTS'}))),
        erlang:put({This, eventsFunctionsExtensions}, (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, erlang:get({GdProjectStrings, 'EVENTS_FUNCTIONS_EXTENSIONS'}))).

