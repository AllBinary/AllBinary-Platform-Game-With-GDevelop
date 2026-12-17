% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDExpression
% import org.allbinary.gdevelop.json.event.GDInstruction
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.JSONObject
% import org.json.JSONArray

-module('GDWhileEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDStandardEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDStandardEvent', Function, Arguments).

init_fields(This) ->
    erlang:put({This, whileConditionInstructionList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, infiniteLoopWarning, false),
    allbinary_java:init_field(This, justCreatedByTheUser, false),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65904'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65904'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65904', nextJSONObject}]] end,
        try
        'GDStandardEvent':'$init'(This, Type, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, justCreatedByTheUser}, false),
        erlang:put({This, infiniteLoopWarning}, (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, erlang:get({GdProjectStrings, 'INFINITE_LOOP_WARNING'}))),
        WhileConditionJSONArray = (erlang:get({JsonObject, '$class'})):getJSONArray(JsonObject, erlang:get({GdProjectStrings, 'WHILE_CONDITIONS'})),
        Size = (erlang:get({WhileConditionJSONArray, '$class'})):length(WhileConditionJSONArray),
        erlang:put({local, ?MODULE, 'N65904', nextJSONObject}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65904', nextJSONObject}, (erlang:get({WhileConditionJSONArray, '$class'})):getJSONObject(WhileConditionJSONArray, Index)),
            (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):add(Target_N66255, 'GDInstruction':new(erlang:get({local, ?MODULE, 'N65904', nextJSONObject}))) end)(erlang:get({This, whileConditionInstructionList}))
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65904'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

