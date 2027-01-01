% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.resource
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.json.JSONObject

-module('GDAudioResource').
-allbinary_package('org.allbinary.gdevelop.json.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDResource']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDResource', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, preloadAsSound, false),
    allbinary_java:init_field(This, preloadAsMusic, false),
    ok.

'$fields'() -> [preloadAsSound, preloadAsMusic].


new(Kind, JsonObject) when (is_list(Kind) orelse Kind =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Kind, JsonObject),
    This.

'$init'(This, Kind, JsonObject) when (is_list(Kind) orelse Kind =:= undefined) ->
        'GDResource':'$init'(This, Kind, JsonObject),
        init_fields(This),
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        erlang:put({This, preloadAsSound}, ((erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'PRELOAD_AS_SOUND'})) andalso (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, allbinary_java:handout({GdProjectStrings, 'PRELOAD_AS_SOUND'})))),
        erlang:put({This, preloadAsMusic}, ((erlang:get({JsonObject, '$class'})):has(JsonObject, allbinary_java:handout({GdProjectStrings, 'PRELOAD_AS_MUSIC'})) andalso (erlang:get({JsonObject, '$class'})):getBoolean(JsonObject, allbinary_java:handout({GdProjectStrings, 'PRELOAD_AS_MUSIC'})))).

