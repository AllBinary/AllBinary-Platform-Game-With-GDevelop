% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDObject
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.json.JSONObject

-module('GDTileMapObject').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'content_pGDTileMapObject', undefined),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        'GDObject':'$init'(This, Type, JsonObject),
        init_fields(This),
        ProjectStrings = 'GDProjectStrings':getInstance(),
        ContentJSONObject = (erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({ProjectStrings, 'CONTENT'})),
        erlang:put({This, 'content_pGDTileMapObject'}, 'GDContent':new(ContentJSONObject)).

