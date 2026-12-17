% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.event.GDExpression
% import org.allbinary.logic.string.StringUtil
% import org.json.JSONObject

-module('GDForEachEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDStandardEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDStandardEvent', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, objectsToPickExpression, undefined),
    allbinary_java:init_field(This, objectsToPickSelected, false),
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
        erlang:put({This, objectsToPickExpression}, 'GDExpression':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
        erlang:put({This, objectsToPickSelected}, false).

