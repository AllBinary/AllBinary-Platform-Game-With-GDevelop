% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.sprite
% import org.allbinary.gdevelop.json.GDObject
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDSpriteObject').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'animationList_pGDSpriteObject'}, 'BasicArrayListD':new()),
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
        JsonArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({ProjectStrings, 'ANIMATIONS'})),
        Size = (erlang:get({JsonArray, '$class'})):length(JsonArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66012) -> (erlang:get({Target_N66012, '$class'})):add(Target_N66012, 'GDAnimation':new((erlang:get({JsonArray, '$class'})):getJSONObject(JsonArray, Index))) end)(erlang:get({This, 'animationList_pGDSpriteObject'}))
        end, allbinary_java:seq(0, Size - 1)).

