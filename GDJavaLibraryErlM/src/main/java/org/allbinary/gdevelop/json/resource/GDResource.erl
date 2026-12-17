% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.resource
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.logic.string.StringUtil
% import org.json.JSONObject

-module('GDResource').
-allbinary_package('org.allbinary.gdevelop.json.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, kind, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, metadata, undefined),
    allbinary_java:init_field(This, originName, undefined),
    allbinary_java:init_field(This, originIdentifier, undefined),
    allbinary_java:init_field(This, userAdded, false),
    allbinary_java:init_field(This, fileAsString, undefined),
    ok.


new(Kind, JsonObject) when (is_list(Kind) orelse Kind =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Kind, JsonObject),
    This.

'$init'(This, Kind, JsonObject) when (is_list(Kind) orelse Kind =:= undefined) ->
    init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, kind}, Kind),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        erlang:put({This, metadata}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'METADATA'}))),
        erlang:put({This, userAdded}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'USER_ADDED'}))),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({GdProjectStrings, 'ORIGIN'})) of
            true ->
            OriginJSONObject = (erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({GdProjectStrings, 'ORIGIN'})),
            erlang:put({This, originName}, (erlang:get({OriginJSONObject, '$class'})):getString(OriginJSONObject, erlang:get({GdProjectStrings, 'NAME'}))),
            erlang:put({This, originIdentifier}, (erlang:get({OriginJSONObject, '$class'})):getString(OriginJSONObject, erlang:get({GdProjectStrings, 'IDENTIFIER'})));
            false ->
            erlang:put({This, originName}, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'})),
            erlang:put({This, originIdentifier}, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))
        end,
        erlang:put({This, fileAsString}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'FILE'}))).

