% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.gdevelop.json.event.GDEvent
% import org.json.JSONObject

-module('GDEventFactory').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDEventFactory':new()),
    ok.

init_fields(This) ->
    ok.

'$fields'() -> [].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDEventFactory', instance)).

create(This, JsonObject) ->
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        EventTypeFactory = 'GDEventTypeFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N65790', type}, (erlang:get({JsonObject, '$class'})):getString(JsonObject, allbinary_java:handout({GdProjectStrings, 'TYPE'}))),
        case ("BuiltinCommonInstructions::JsCode" =:= erlang:get({local, ?MODULE, 'N65790', type})) of
            true ->
            throw({'$return', 'GDEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65790', type}, (erlang:get({EventTypeFactory, '$class'})):get(EventTypeFactory, erlang:get({local, ?MODULE, 'N65790', type}))),
        case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'COMMENT'})) of
            true ->
            throw({'$return', 'GDCommentEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'FOR_EACH'})) of
            true ->
            throw({'$return', 'GDForEachEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'FOR_EACH_CHILD'})) of
            true ->
            throw({'$return', 'GDForEachChildVariableEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'GROUP'})) of
            true ->
            throw({'$return', 'GDGroupEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'LINK'})) of
            true ->
            throw({'$return', 'GDLinkEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'REPEAT'})) of
            true ->
            throw({'$return', 'GDRepeatEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'STANDARD'})) of
            true ->
            throw({'$return', 'GDStandardEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false ->
            case (erlang:get({local, ?MODULE, 'N65790', type}) =:= erlang:get({EventTypeFactory, 'WHILE'})) of
            true ->
            throw({'$return', 'GDWhileEvent':new(erlang:get({local, ?MODULE, 'N65790', type}), JsonObject)});
            false -> ok
        end
        end
        end
        end
        end
        end
        end
        end,
        allbinary_java:handout(allbinary_java:static_key('GDEvent', 'NULL_GDEVENT'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

