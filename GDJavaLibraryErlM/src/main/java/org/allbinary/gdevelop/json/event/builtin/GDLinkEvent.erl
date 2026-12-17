% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.json.JSONObject

-module('GDLinkEvent').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDEvent', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, target, undefined),
    allbinary_java:init_field(This, includeConfig, 0),
    allbinary_java:init_field(This, eventsGroupName, undefined),
    allbinary_java:init_field(This, includeStart, 0),
    allbinary_java:init_field(This, includeEnd, 0),
    allbinary_java:init_field(This, linkWasInvalid, false),
    ok.


new(Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, JsonObject),
    This.

'$init'(This, Type, JsonObject) when (is_list(Type) orelse Type =:= undefined) ->
        'GDEvent':'$init'(This, Type, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        IncludeConfigFactory = 'GDIncludeConfigFactory':getInstance(),
        IncludeJSONObject = (erlang:get({JsonObject, '$class'})):getJSONObject(JsonObject, erlang:get({GdProjectStrings, 'INCLUDE'})),
        erlang:put({This, includeConfig}, (erlang:get({IncludeJSONObject, '$class'})):getInt(IncludeJSONObject, erlang:get({GdProjectStrings, 'INCLUDE_CONFIG'}))),
        erlang:put({This, target}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'TARGET'}))),
        case (erlang:get({This, includeConfig}) =:= erlang:get({IncludeConfigFactory, 'INCLUDE_ALL'})) of
            true ->
            erlang:put({This, eventsGroupName}, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}));
            false ->
            case (erlang:get({This, includeConfig}) =:= erlang:get({IncludeConfigFactory, 'INCLUDE_EVENTS_GROUP'})) of
            true ->
            erlang:put({This, eventsGroupName}, (erlang:get({IncludeJSONObject, '$class'})):getString(IncludeJSONObject, erlang:get({GdProjectStrings, 'EVENTS_GROUP'})));
            false ->
            erlang:put({This, eventsGroupName}, erlang:get({'StringUtil':getInstance(), 'NULL_STRING'})),
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):put(Target_N66504, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), {'Exception'}) end)(erlang:get({This, logUtil}))
        end
        end,
        erlang:put({This, includeStart}, 0),
        erlang:put({This, includeEnd}, 0),
        erlang:put({This, linkWasInvalid}, false).

