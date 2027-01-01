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
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.canvas.GDInstructionState

-module('GDSceneGlobals').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'ACTIVE'}, 'ThreadLocal':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,instructions}, 'GDInstructionState':new()),
    erlang:put({This,anyKeyProcessorArray}, array:new(1, {default, undefined})),
    erlang:put({This,inputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This,unmappedInputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    ok.

'$fields'() -> [instructions, anyKeyProcessorArray, inputProcessorArray, unmappedInputProcessorArray].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


hasCurrent() ->
        ((fun(Target_N65744) -> (erlang:get({Target_N65744, '$class'})):get(Target_N65744) end)(erlang:get(allbinary_java:static_key('GDSceneGlobals', 'ACTIVE'))) =/= undefined).

deactivate(This) ->
        case ((fun(Target_N65810) -> (erlang:get({Target_N65810, '$class'})):get(Target_N65810) end)(erlang:get(allbinary_java:static_key('GDSceneGlobals', 'ACTIVE'))) =:= This) of
            true ->
            (fun(Target_N65846) -> (erlang:get({Target_N65846, '$class'})):remove(Target_N65846) end)(erlang:get(allbinary_java:static_key('GDSceneGlobals', 'ACTIVE')));
            false -> ok
        end.

current() ->
        Globals = (fun(Target_N65917) -> (erlang:get({Target_N65917, '$class'})):get(Target_N65917) end)(erlang:get(allbinary_java:static_key('GDSceneGlobals', 'ACTIVE'))),
        case (Globals =:= undefined) of
            true ->
            erlang:error({'IllegalStateException', "No active GDevelop scene"});
            false -> ok
        end,
        Globals.

activate(This) ->
        (fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):set(Target_N66056, This) end)(erlang:get(allbinary_java:static_key('GDSceneGlobals', 'ACTIVE'))).

