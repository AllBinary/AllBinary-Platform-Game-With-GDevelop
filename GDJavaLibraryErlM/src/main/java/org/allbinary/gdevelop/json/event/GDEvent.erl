% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.logic.string.StringUtil
% import org.json.JSONObject

-module('GDEvent').
-allbinary_package('org.allbinary.gdevelop.json.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_GDEVENT'}, 'GDEvent':new(erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}), erlang:get(allbinary_java:static_key('JSONObject', 'NULL_JSONOBJECT')))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, type, undefined),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, type}, Type).

