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

-module('CallCountGDNodeStats').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'TOTAL_CALLS_pCallCountGDNodeStats'}, "total calls: "),
    erlang:put({This, 'SIZE_pCallCountGDNodeStats'}, 16),
    erlang:put({This, 'totalCalls_pCallCountGDNodeStats'}, array:new(erlang:get({This, 'SIZE_pCallCountGDNodeStats'}), {default, array:new(15000, {default, 0})})),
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
                erlang:put({This, 'totalCalls_pCallCountGDNodeStats'}, array:set(Index2, array:set(Index, 0, array:get(Index2, erlang:get({This, 'totalCalls_pCallCountGDNodeStats'}))), erlang:get({This, 'totalCalls_pCallCountGDNodeStats'})))
            end, allbinary_java:seq(0, 15000 - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'SIZE_pCallCountGDNodeStats'}) - 1)).

push(This, Index, Name) when is_integer(Index), is_integer(Name) ->
        erlang:put({This, 'totalCalls_pCallCountGDNodeStats'}, array:set(Index, array:set(Name, array:get(Name, array:get(Index, erlang:get({This, 'totalCalls_pCallCountGDNodeStats'}))) + 1, array:get(Index, erlang:get({This, 'totalCalls_pCallCountGDNodeStats'}))), erlang:get({This, 'totalCalls_pCallCountGDNodeStats'}))).

log(This, StringBuilder) ->
        CommonStrings = 'CommonStrings':getInstance(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({This, 'TOTAL_CALLS_pCallCountGDNodeStats'})),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                case (array:get(Index2, array:get(Index, erlang:get({This, 'totalCalls_pCallCountGDNodeStats'}))) > 20) of
                    true ->
                    (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, Index),
                    (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({CommonSeps, 'COLON'})),
                    (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, Index2),
                    (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({CommonSeps, 'COLON'})),
                    (erlang:get({StringBuilder, '$class'})):appendlong(StringBuilder, trunc(array:get(Index2, array:get(Index, erlang:get({This, 'totalCalls_pCallCountGDNodeStats'})))));
                    false -> ok
                end
            end, allbinary_java:seq(0, 15000 - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'SIZE_pCallCountGDNodeStats'}) - 1)),
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({CommonSeps, 'NEW_LINE'})),
        case ((erlang:get({StringBuilder, '$class'})):length(StringBuilder) > (string:length(erlang:get({This, 'TOTAL_CALLS_pCallCountGDNodeStats'})) + 1)) of
            true ->
            (fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):putF(Target_N66900, (erlang:get({StringBuilder, '$class'})):toString(StringBuilder), This, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

