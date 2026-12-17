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
% package org.allbinary.game.layout
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('CallStackGDNodeStats').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'SIZE_pCallStackGDNodeStats'}, 16),
    erlang:put({This, 'callStack_pCallStackGDNodeStats'}, array:new(erlang:get({This, 'SIZE_pCallStackGDNodeStats'}), {default, array:new(6000, {default, 0})})),
    erlang:put({This, 'total_pCallStackGDNodeStats'}, 0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        lists:foreach(fun(Index2) ->
            lists:foreach(fun(Index) ->
                erlang:put({This, 'callStack_pCallStackGDNodeStats'}, array:set(Index2, array:set(Index, 0, array:get(Index2, erlang:get({This, 'callStack_pCallStackGDNodeStats'}))), erlang:get({This, 'callStack_pCallStackGDNodeStats'})))
            end, allbinary_java:seq(0, erlang:get({This, 'total_pCallStackGDNodeStats'}) - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'SIZE_pCallStackGDNodeStats'}) - 1)),
        erlang:put({This, 'total_pCallStackGDNodeStats'}, 0).

push(This, Index, Name) when is_integer(Index), is_integer(Name) ->
        erlang:put({This, 'callStack_pCallStackGDNodeStats'}, array:set(Index, array:set(allbinary_java:first(erlang:get({This, 'total_pCallStackGDNodeStats'}), erlang:put({This, 'total_pCallStackGDNodeStats'}, erlang:get({This, 'total_pCallStackGDNodeStats'}) + 1)), Name, array:get(Index, erlang:get({This, 'callStack_pCallStackGDNodeStats'}))), erlang:get({This, 'callStack_pCallStackGDNodeStats'}))).

log(This, StringBuilder, AnyType) ->
        CommonStrings = 'CommonStrings':getInstance(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
        lists:foreach(fun(Index2) ->
            lists:foreach(fun(Index) ->
                case (array:get(Index2, array:get(Index, erlang:get({This, 'callStack_pCallStackGDNodeStats'}))) =/= 0) of
                    true ->
                    (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, Index2),
                    (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({CommonSeps, 'COLON'})),
                    (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, Index),
                    (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({CommonSeps, 'COLON'})),
                    (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, trunc(array:get(Index2, array:get(Index, erlang:get({This, 'callStack_pCallStackGDNodeStats'}))))),
                    (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({CommonSeps, 'SEMICOLON'})),
                    case ((erlang:get({StringBuilder, '$class'})):length(StringBuilder) > 256) of
                        true ->
                        (fun(Target_N66747) -> (erlang:get({Target_N66747, '$class'})):putF(Target_N66747, (erlang:get({StringBuilder, '$class'})):toString(StringBuilder), AnyType, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil})),
                        (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder));
                        false -> ok
                    end;
                    false -> ok
                end
            end, allbinary_java:seq(0, erlang:get({This, 'SIZE_pCallStackGDNodeStats'}) - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'total_pCallStackGDNodeStats'}) - 1)),
        case ((erlang:get({StringBuilder, '$class'})):length(StringBuilder) > 0) of
            true ->
            (fun(Target_N67037) -> (erlang:get({Target_N67037, '$class'})):putF(Target_N67037, (erlang:get({StringBuilder, '$class'})):toString(StringBuilder), AnyType, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

