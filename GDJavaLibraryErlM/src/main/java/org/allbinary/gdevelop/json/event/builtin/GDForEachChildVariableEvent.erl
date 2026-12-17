% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.allbinary.util.BasicArrayList
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDForEachChildVariableEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDStandardEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDStandardEvent', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, valueIteratorVariableName, undefined),
    allbinary_java:init_field(This, keyIteratorVariableName, undefined),
    allbinary_java:init_field(This, iterableVariableName, undefined),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        'GDStandardEvent':'$init'(This, Type, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, valueIteratorVariableName}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'VALUE_ITERATOR_VARIABLE_NAME'}))),
        erlang:put({This, keyIteratorVariableName}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'KEY_ITERATOR_VARIABLE_NAME'}))),
        erlang:put({This, iterableVariableName}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'ITERABLE_VARIABLE_NAME'}))).

