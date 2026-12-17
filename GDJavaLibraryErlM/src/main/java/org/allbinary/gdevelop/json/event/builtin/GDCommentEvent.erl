% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.allbinary.logic.string.StringUtil
% import org.json.JSONObject

-module('GDCommentEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDEvent', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, r, 0),
    allbinary_java:init_field(This, g, 0),
    allbinary_java:init_field(This, b, 0),
    allbinary_java:init_field(This, textR, 0),
    allbinary_java:init_field(This, textG, 0),
    allbinary_java:init_field(This, textB, 0),
    allbinary_java:init_field(This, comment1, undefined),
    allbinary_java:init_field(This, comment2, undefined),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        'GDEvent':'$init'(This, Type, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        ColorJSONObject = (erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({GdProjectStrings, 'COLOR'})),
        erlang:put({This, r}, (erlang:get({ColorJSONObject, '$class'})):getInt(ColorJSONObject, erlang:get({GdProjectStrings, 'R'}))),
        erlang:put({This, g}, (erlang:get({ColorJSONObject, '$class'})):getInt(ColorJSONObject, erlang:get({GdProjectStrings, 'G'}))),
        erlang:put({This, b}, (erlang:get({ColorJSONObject, '$class'})):getInt(ColorJSONObject, erlang:get({GdProjectStrings, 'B'}))),
        erlang:put({This, textR}, (erlang:get({ColorJSONObject, '$class'})):getInt(ColorJSONObject, erlang:get({GdProjectStrings, 'TEXT_R'}))),
        erlang:put({This, textG}, (erlang:get({ColorJSONObject, '$class'})):getInt(ColorJSONObject, erlang:get({GdProjectStrings, 'TEXT_G'}))),
        erlang:put({This, textB}, (erlang:get({ColorJSONObject, '$class'})):getInt(ColorJSONObject, erlang:get({GdProjectStrings, 'TEXT_B'}))),
        erlang:put({This, comment1}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'COMMENT'}))),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'COMMENT2'})) of
            true ->
            erlang:put({This, comment2}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'COMMENT2'})));
            false ->
            erlang:put({This, comment2}, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))
        end.

