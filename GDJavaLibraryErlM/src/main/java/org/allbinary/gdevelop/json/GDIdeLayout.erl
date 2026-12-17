% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDIdeLayout').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, editorSettings, undefined),
    allbinary_java:init_field(This, objectsGroups, undefined),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, editorSettings}, 'GDEditorSettings':new((erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({GdProjectStrings, 'EDITOR_SETTINGS'})))),
        erlang:put({This, objectsGroups}, (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'OBJECT_GROUPS'}))).

