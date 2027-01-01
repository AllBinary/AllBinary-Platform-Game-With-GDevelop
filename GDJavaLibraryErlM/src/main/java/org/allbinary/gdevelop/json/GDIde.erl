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
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, major, 0),
    allbinary_java:init_field(This, minor, 0),
    allbinary_java:init_field(This, build, 0),
    allbinary_java:init_field(This, revision, 0),
    allbinary_java:rput({This,author}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,packageName}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,orientation}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:init_field(This, folderProject, false),
    allbinary_java:rput({This,latestCompilationDirectory}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,platformSpecificAssets}, allbinary_java:handout(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT'))),
    allbinary_java:rput({This,loadingScreen}, allbinary_java:handout(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT'))),
    allbinary_java:rput({This,extensionProperties}, allbinary_java:handout(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    allbinary_java:rput({This,currentPlatformName}, allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    allbinary_java:rput({This,platforms}, allbinary_java:handout(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    allbinary_java:rput({This,objectsGroups}, allbinary_java:handout(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    allbinary_java:rput({This,externalEvents}, allbinary_java:handout(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    allbinary_java:rput({This,eventsFunctionsExtensions}, allbinary_java:handout(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY'))),
    ok.

'$fields'() -> [major, minor, build, revision, author, packageName, orientation, folderProject, latestCompilationDirectory, platformSpecificAssets, loadingScreen, extensionProperties, currentPlatformName, platforms, objectsGroups, externalEvents, eventsFunctionsExtensions].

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
        VersionJSONObject = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'GD_VERSION'})),
        erlang:put({This, major}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, allbinary_java:handout({GdProjectStrings, 'MAJOR'}))),
        erlang:put({This, minor}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, allbinary_java:handout({GdProjectStrings, 'MINOR'}))),
        erlang:put({This, build}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, allbinary_java:handout({GdProjectStrings, 'BUILD'}))),
        erlang:put({This, revision}, (erlang:get({VersionJSONObject, '$class'})):getInt(VersionJSONObject, allbinary_java:handout({GdProjectStrings, 'REVISION'}))),
        PropertiesJSONObject = (erlang:get({GameAsConfiguration, '$class'})):getJSONObject(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'PROPERTIES'})),
        allbinary_java:rput({This, author}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'AUTHOR'}))),
        allbinary_java:rput({This, packageName}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'PACKAGE_NAME'}))),
        allbinary_java:rput({This, orientation}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'ORIENTATION'}))),
        erlang:put({This, folderProject}, (erlang:get({PropertiesJSONObject, '$class'})):getBoolean(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'FOLDER_PROJECT'}))),
        allbinary_java:rput({This, latestCompilationDirectory}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'LATEST_COMPILATION_DIRECTORY'}))),
        allbinary_java:rput({This, platformSpecificAssets}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONObject(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'PLATFORM_SPECIFIC_ASSETS'}))),
        allbinary_java:rput({This, loadingScreen}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONObject(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'LOADING_SCREEN'}))),
        allbinary_java:rput({This, extensionProperties}, case (erlang:get({PropertiesJSONObject, '$class'})):has(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'EXTENSION_PROPERTIES'})) of true -> (erlang:get({PropertiesJSONObject, '$class'})):getJSONArray(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'EXTENSION_PROPERTIES'})); false -> allbinary_java:handout(allbinary_java:static_key('JSONArray', 'NULL_JSONARRAY')) end),
        allbinary_java:rput({This, currentPlatformName}, (erlang:get({PropertiesJSONObject, '$class'})):getString(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'CURRENT_PLATFORM'}))),
        allbinary_java:rput({This, platforms}, (erlang:get({PropertiesJSONObject, '$class'})):getJSONArray(PropertiesJSONObject, allbinary_java:handout({GdProjectStrings, 'PLATFORMS'}))),
        allbinary_java:rput({This, objectsGroups}, (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'OBJECT_GROUPS'}))),
        allbinary_java:rput({This, externalEvents}, (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'EXTERNAL_EVENTS'}))),
        allbinary_java:rput({This, eventsFunctionsExtensions}, (erlang:get({GameAsConfiguration, '$class'})):getJSONArray(GameAsConfiguration, allbinary_java:handout({GdProjectStrings, 'EVENTS_FUNCTIONS_EXTENSIONS'}))).

