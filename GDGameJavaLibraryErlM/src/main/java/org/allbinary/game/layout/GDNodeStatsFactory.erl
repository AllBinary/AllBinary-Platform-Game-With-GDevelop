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
% import org.allbinary.logic.string.StringMaker

-module('GDNodeStatsFactory').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseGDNodeStats']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseGDNodeStats', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'BaseGDNodeStats':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'callCountGDNodeStats_pGDNodeStatsFactory'}, 'CallCountGDNodeStats':new()),
    erlang:put({This, 'callStackGDNodeStats_pGDNodeStatsFactory'}, 'CallStackGDNodeStats':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseGDNodeStats':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDNodeStatsFactory', instance)).

reset(This) ->
        (fun(Target_N65839) -> (erlang:get({Target_N65839, '$class'})):reset(Target_N65839) end)(erlang:get({This, 'callCountGDNodeStats_pGDNodeStatsFactory'})),
        (fun(Target_N65862) -> (erlang:get({Target_N65862, '$class'})):reset(Target_N65862) end)(erlang:get({This, 'callStackGDNodeStats_pGDNodeStatsFactory'})).

push(This, Index, Name) when is_integer(Index), is_integer(Name) ->
        (fun(Target_N65921) -> (erlang:get({Target_N65921, '$class'})):push(Target_N65921, Index, Name) end)(erlang:get({This, 'callCountGDNodeStats_pGDNodeStatsFactory'})),
        (fun(Target_N65963) -> (erlang:get({Target_N65963, '$class'})):push(Target_N65963, Index, Name) end)(erlang:get({This, 'callStackGDNodeStats_pGDNodeStatsFactory'}));
push(This, Argument1, Argument2) ->
    'BaseGDNodeStats':push(This, Argument1, Argument2).

log(This, StringBuilder, AnyType) ->
        (fun(Target_N66070) -> (erlang:get({Target_N66070, '$class'})):log(Target_N66070, StringBuilder) end)(erlang:get({This, 'callCountGDNodeStats_pGDNodeStatsFactory'})),
        (fun(Target_N66104) -> (erlang:get({Target_N66104, '$class'})):log(Target_N66104, StringBuilder, AnyType) end)(erlang:get({This, 'callStackGDNodeStats_pGDNodeStatsFactory'})).

