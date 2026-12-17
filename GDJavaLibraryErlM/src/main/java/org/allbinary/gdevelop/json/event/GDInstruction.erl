% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONArray
% import org.json.JSONObject

-module('GDInstruction').
-allbinary_package('org.allbinary.gdevelop.json.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, typeValue, undefined),
    erlang:put({This, parametersExpressionList}, 'BasicArrayListD':new()),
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
        TypeJSONObject = (erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({GdProjectStrings, 'TYPE'})),
        erlang:put({This, typeValue}, (erlang:get({TypeJSONObject, '$class'})):getString(TypeJSONObject, erlang:get({GdProjectStrings, 'VALUE'}))),
        ExpressionJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'PARAMETERS'})),
        Size = (erlang:get({ExpressionJSONArray, '$class'})):length(ExpressionJSONArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66101) -> (erlang:get({Target_N66101, '$class'})):add(Target_N66101, 'GDExpression':new((erlang:get({ExpressionJSONArray, '$class'})):getString(ExpressionJSONArray, Index))) end)(erlang:get({This, parametersExpressionList}))
        end, allbinary_java:seq(0, Size - 1)).

