% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.logic.NullUtil

-module('GDVariableNameUtil').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDVariableNameUtil':new()),
    ok.

init_fields(This) ->
    allbinary_java:took({This,'NOT_FOUND'}, allbinary_java:handout({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

'$fields'() -> ['NOT_FOUND'].


getInstance() ->
        erlang:get(allbinary_java:static_key('GDVariableNameUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

convert(This, Old, Value) when is_integer(Old) ->
        case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):intValue((Value)); false -> Old end
% unreachable Java overload convert(LONG old, Any value) has the same guards as an earlier clause
;
convert(This, Old, Value) when is_number(Old) ->
        case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):floatValue((Value)); false -> Old end
% unreachable Java overload convert(DOUBLE old, Any value) has the same guards as an earlier clause
;
convert(This, Old, Value) when is_boolean(Old) ->
        case allbinary_java:instance_of(Value, 'Boolean') of true -> (erlang:get({(Value), '$class'})):booleanValue((Value)); false -> Old end;
convert(This, Old, Value) when (is_list(Old) orelse Old =:= undefined) ->
        (erlang:get({Value, '$class'})):toString(Value).

convert__ILAny_2(This, Old, Value) when is_integer(Old) ->
        case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):intValue((Value)); false -> Old end.

convert__JLAny_2(This, Old, Value) when is_integer(Old) ->
        case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):longValue((Value)); false -> Old end.

convert__FLAny_2(This, Old, Value) when is_number(Old) ->
        case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):floatValue((Value)); false -> Old end.

convert__DLAny_2(This, Old, Value) when is_number(Old) ->
        case allbinary_java:instance_of(Value, 'Number') of true -> (erlang:get({(Value), '$class'})):doubleValue((Value)); false -> Old end.

convert__ZLAny_2(This, Old, Value) when is_boolean(Old) ->
        case allbinary_java:instance_of(Value, 'Boolean') of true -> (erlang:get({(Value), '$class'})):booleanValue((Value)); false -> Old end.

convert__LString_2LAny_2(This, Old, Value) when (is_list(Old) orelse Old =:= undefined) ->
        (erlang:get({Value, '$class'})):toString(Value).





arrayValue(This, Current, Value) ->
        try
        case ((Value =/= undefined) andalso (erlang:get({Current, '$class'}) =:= erlang:get({Value, '$class'}))) of
            true ->
            throw({'$return', Value});
            false -> ok
        end,
        Current
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


