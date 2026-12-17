% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.json.JSONObject

-module('GDCamera').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, defaultSize, false),
    allbinary_java:init_field(This, defaultViewport, false),
    allbinary_java:init_field(This, x1, 0.0),
    allbinary_java:init_field(This, y1, 0.0),
    allbinary_java:init_field(This, x2, 0.0),
    allbinary_java:init_field(This, y2, 0.0),
    allbinary_java:init_field(This, width, 0.0),
    allbinary_java:init_field(This, height, 0.0),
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
        erlang:put({This, defaultSize}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'DEFAULT_SIZE'}))),
        erlang:put({This, defaultViewport}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'DEFAULT_VIEWPORT'}))),
        erlang:put({This, width}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'WIDTH'}))),
        erlang:put({This, height}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'HEIGHT'}))),
        erlang:put({This, x1}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'VIEWPORT_LEFT'}))),
        erlang:put({This, y1}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'VIEWPORT_TOP'}))),
        erlang:put({This, x2}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'VIEWPORT_RIGHT'}))),
        erlang:put({This, y2}, (erlang:get({JsonObject, '$class'})):getDouble(JsonObject, erlang:get({GdProjectStrings, 'VIEWPORT_BOTTOM'}))).

