-module('GD0MouseBaseMotionGestureEventListener').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDMotionGestureEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDMotionGestureEventListener', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'gameGlobalsFactory_pMouseBaseMotionGestureEventListener'}, 'GameGlobalsFactory':getInstance()),
    erlang:put({This, 'globals_pMouseBaseMotionGestureEventListener'}, 'GD0SpecialAnimationGlobals':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDMotionGestureEventListener':'$init'(This),
    init_fields(This).

        
onMotionGestureEvent(This, MotionGestureEvent) ->
                try
                try
                    case (not erlang:get({This, initialized})) of
                        true ->
                        throw({'$return', ok});
                        false -> ok
                    end,
                    erlang:put({erlang:get({This, 'gameGlobalsFactory_pMouseBaseMotionGestureEventListener'}), point}, (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent)),
                    (fun(Target_N69828) -> (erlang:get({Target_N69828, '$class'})):add(Target_N69828, MotionGestureEvent) end)(array:get(erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), inUseMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), motionEventListOfList})))
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    LogUtil = 'LogUtil':getInstance(),
                    CommonStrings = 'CommonStrings':getInstance(),
                    (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'PROCESS'}), E)
                end
                catch throw:{'$return', ReturnValue} -> ReturnValue end.
        
onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
                (fun(Target_N70156) -> (erlang:get({Target_N70156, '$class'})):add(Target_N70156, MotionGestureEvent) end)(array:get(erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), inUseScrollingMotionEventListIndex}), erlang:get({erlang:get({This, 'globals_pMouseBaseMotionGestureEventListener'}), scrollingMotionEventListOfList}))).

