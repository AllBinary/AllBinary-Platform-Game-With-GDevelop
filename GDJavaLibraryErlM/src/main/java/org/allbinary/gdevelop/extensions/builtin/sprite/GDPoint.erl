% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.json.JSONObject

-module('GDPoint').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, automatic, false),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    ok.


new(JsonObject) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JsonObject),
    This.

'$init'(This, JsonObject) ->
    init_fields(This),
        ProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({ProjectStrings, 'NAME'}))),
        erlang:put({local, ?MODULE, 'N65856', automatic}, false),
        case (erlang:get({JsonObject, '$class'})):has(JsonObject, erlang:get({ProjectStrings, 'AUTOMATIC'})) of
            true ->
            erlang:put({local, ?MODULE, 'N65856', automatic}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({ProjectStrings, 'AUTOMATIC'})));
            false -> ok
        end,
        erlang:put({This, automatic}, erlang:get({local, ?MODULE, 'N65856', automatic})),
        erlang:put({This, x}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({ProjectStrings, 'X'}))),
        erlang:put({This, y}, (erlang:get({JsonObject, '$class'})):getInt(JsonObject, erlang:get({ProjectStrings, 'Y'}))).

