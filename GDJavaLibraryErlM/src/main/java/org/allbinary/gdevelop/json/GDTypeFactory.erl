% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.logic.string.StringUtil

-module('GDTypeFactory').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'STRING'}, "String"),
    erlang:put({This, 'NUMBER'}, "Number"),
    erlang:put({This, 'BOOLEAN'}, "Boolean"),
    erlang:put({This, 'STRUCTURE'}, "Structure"),
    erlang:put({This, 'ARRAY'}, "Array"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDTypeFactory', instance)).

get(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        try
        case ((fun(Target_N65930) -> (erlang:get({Target_N65930, '$class'})):compareTo(Target_N65930, Type) end)(erlang:get({This, 'STRING'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'STRING'})});
            false ->
            case ((fun(Target_N65972) -> (erlang:get({Target_N65972, '$class'})):compareTo(Target_N65972, Type) end)(erlang:get({This, 'NUMBER'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'NUMBER'})});
            false ->
            case ((fun(Target_N66014) -> (erlang:get({Target_N66014, '$class'})):compareTo(Target_N66014, Type) end)(erlang:get({This, 'BOOLEAN'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'BOOLEAN'})});
            false ->
            case ((fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):compareTo(Target_N66056, Type) end)(erlang:get({This, 'STRUCTURE'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'STRUCTURE'})});
            false ->
            case ((fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):compareTo(Target_N66098, Type) end)(erlang:get({This, 'ARRAY'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'ARRAY'})});
            false -> ok
        end
        end
        end
        end
        end,
        erlang:get({'StringUtil':getInstance(), 'NULL_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isPrimitive(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        try
        case (erlang:get({This, 'STRING'}) =:= Type) of
            true ->
            throw({'$return', true});
            false ->
            case (erlang:get({This, 'NUMBER'}) =:= Type) of
            true ->
            throw({'$return', true});
            false ->
            case (erlang:get({This, 'BOOLEAN'}) =:= Type) of
            true ->
            throw({'$return', true});
            false -> ok
        end
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

