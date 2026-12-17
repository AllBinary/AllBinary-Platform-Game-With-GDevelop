%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.game
% import org.allbinary.game.midlet.DemoGameMidlet
% import org.allbinary.game.midlet.DemoGameMidletEvent
% import org.allbinary.game.midlet.DemoGameMidletEventHandler
% import org.allbinary.game.midlet.DemoGameMidletStateFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.string.CommonLabels

-module('StartRunnable').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pStartRunnable'}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, 'demoGameMidlet_pStartRunnable', undefined),
    allbinary_java:init_field(This, 'startDemoGameMidletEvent_pStartRunnable', undefined),
    ok.


new(DemoGameMidlet) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DemoGameMidlet),
    This.

'$init'(This, DemoGameMidlet) ->
    init_fields(This),
        erlang:put({This, 'demoGameMidlet_pStartRunnable'}, DemoGameMidlet),
        erlang:put({This, 'startDemoGameMidletEvent_pStartRunnable'}, 'DemoGameMidletEvent':new(erlang:get({This, 'demoGameMidlet_pStartRunnable'}), erlang:get({'DemoGameMidletStateFactory':getInstance(), 'START_DEMO'}))).

run(This) ->
        try
            (fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):putF(Target_N66200, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START_LABEL'}), "GameCanvasRunnableInterface"]), This, erlang:get({erlang:get({This, 'commonStrings_pStartRunnable'}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66281) -> (erlang:get({Target_N66281, '$class'})):commandAction(Target_N66281, erlang:get({'MyCommandsFactory':getInstance(), 'SET_DISPLAYABLE'}), 'ProgressCanvasFactory':getInstance()) end)(erlang:get({This, 'demoGameMidlet_pStartRunnable'})),
            (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):setGameCanvasRunnableInterface(Target_N66347, (fun(Target_N66367) -> (erlang:get({Target_N66367, '$class'})):createDemoGameCanvasRunnableInterface(Target_N66367) end)(erlang:get({This, 'demoGameMidlet_pStartRunnable'}))) end)(erlang:get({This, 'demoGameMidlet_pStartRunnable'})),
            (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):demoSetup(Target_N66396) end)(erlang:get({This, 'demoGameMidlet_pStartRunnable'})),
            (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):fireEvent(Target_N66419, erlang:get({This, 'startDemoGameMidletEvent_pStartRunnable'})) end)('DemoGameMidletEventHandler':getInstance()),
            (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):startGameCanvasRunnableInterface(Target_N66465) end)(erlang:get({This, 'demoGameMidlet_pStartRunnable'})),
            (fun(Target_N66488) -> (erlang:get({Target_N66488, '$class'})):postDemoSetup(Target_N66488) end)(erlang:get({This, 'demoGameMidlet_pStartRunnable'})),
            (fun(Target_N66511) -> (erlang:get({Target_N66511, '$class'})):putF(Target_N66511, erlang:get({erlang:get({This, 'commonStrings_pStartRunnable'}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, 'commonStrings_pStartRunnable'}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):put(Target_N66590, erlang:get({erlang:get({This, 'commonStrings_pStartRunnable'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pStartRunnable'}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

