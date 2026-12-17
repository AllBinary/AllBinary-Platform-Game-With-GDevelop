% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.util.ABHashMap
% import org.json.JSONObject

-module('GDEffect').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, effectType, undefined),
    erlang:put({This, doubleParameterMap}, 'ABHashMap':new()),
    erlang:put({This, stringParameterMap}, 'ABHashMap':new()),
    erlang:put({This, booleanParameterMap}, 'ABHashMap':new()),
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
        erlang:put({This, name}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'NAME'}))),
        erlang:put({This, effectType}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'EFFECT_TYPE'}))).

