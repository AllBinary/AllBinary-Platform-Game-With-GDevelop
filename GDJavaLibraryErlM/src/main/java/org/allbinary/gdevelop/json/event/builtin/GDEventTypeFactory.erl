% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event.builtin
% import org.allbinary.logic.string.StringUtil

-module('GDEventTypeFactory').
-allbinary_package('org.allbinary.gdevelop.json.event.builtin').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDEventTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This,'COMMENT'}, "BuiltinCommonInstructions::Comment"),
    erlang:put({This,'FOR_EACH'}, "BuiltinCommonInstructions::ForEach"),
    erlang:put({This,'FOR_EACH_CHILD'}, "BuiltinCommonInstructions::ForEachChild"),
    erlang:put({This,'GROUP'}, "BuiltinCommonInstructions::Group"),
    erlang:put({This,'LINK'}, "BuiltinCommonInstructions::Link"),
    erlang:put({This,'REPEAT'}, "BuiltinCommonInstructions::Repeat"),
    erlang:put({This,'STANDARD'}, "BuiltinCommonInstructions::Standard"),
    erlang:put({This,'WHILE'}, "BuiltinCommonInstructions::While"),
    ok.

'$fields'() -> ['COMMENT', 'FOR_EACH', 'FOR_EACH_CHILD', 'GROUP', 'LINK', 'REPEAT', 'STANDARD', 'WHILE'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDEventTypeFactory', instance)).

get(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        try
        case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'COMMENT'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'COMMENT'})});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'FOR_EACH'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'FOR_EACH'})});
            false ->
            case ((erlang:get({This, 'FOR_EACH_CHILD'}) =:= Type) orelse ("BuiltinCommonInstructions::ForEachChildVariable" =:= Type)) of
            true ->
            throw({'$return', erlang:get({This, 'FOR_EACH_CHILD'})});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'GROUP'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'GROUP'})});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'LINK'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'LINK'})});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'REPEAT'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'REPEAT'})});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'STANDARD'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'STANDARD'})});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'WHILE'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'WHILE'})});
            false -> ok
        end
        end
        end
        end
        end
        end
        end
        end,
        allbinary_java:handout({'StringUtil':getInstance(), 'NULL_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

