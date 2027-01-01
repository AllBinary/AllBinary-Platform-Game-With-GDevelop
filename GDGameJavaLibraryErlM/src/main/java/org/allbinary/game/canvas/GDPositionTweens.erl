% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashSet
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDPositionTweens.Transition
% import org.allbinary.game.canvas.GDPositionTweens.SceneTransition
% import org.allbinary.game.canvas.GDPositionTweens.CameraTransition
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDInstructionVariables
% import org.allbinary.game.canvas.GDPositionTweens.VariableTransition

-module('GDPositionTweens').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'lockObject_pGDPositionTweens'}, 'Any':new()),
    allbinary_java:rput({This,'active_pGDPositionTweens'}, 'ArrayList':new()),
    allbinary_java:rput({This,'sceneTransitions_pGDPositionTweens'}, 'ArrayList':new()),
    allbinary_java:rput({This,'cameraTransitions_pGDPositionTweens'}, 'ArrayList':new()),
    allbinary_java:rput({This,'completed_pGDPositionTweens'}, 'WeakHashMap':new()),
    ok.

'$fields'() -> ['lockObject_pGDPositionTweens', 'active_pGDPositionTweens', 'sceneTransitions_pGDPositionTweens', 'cameraTransitions_pGDPositionTweens', 'completed_pGDPositionTweens'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


eased(T, Easing) when is_number(T), (is_list(Easing) orelse Easing =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66071', progress}, 0.0),
        case (("swingFrom" =:= Easing) orelse ("easeInBack" =:= Easing)) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, ((T * T) * (((2.70158 * T) - 1.70158))));
            false ->
            case (("swingTo" =:= Easing) orelse ("easeOutBack" =:= Easing)) of
            true ->
            U = (T - 1.0),
            erlang:put({local, ?MODULE, 'N66071', progress}, (((U * U) * (((2.70158 * U) + 1.70158))) + 1.0));
            false ->
            case ("bouncePast" =:= Easing) of
            true ->
            Center = case (T < (1.0 / 2.75)) of true -> 0; false -> case (T < (2.0 / 2.75)) of true -> 1.5; false -> case (T < (2.5 / 2.75)) of true -> 2.25; false -> 2.625 end end end,
            Distance = ((2.75 * T) - Center),
            erlang:put({local, ?MODULE, 'N66071', progress}, case (Center == 0.0) of true -> (Distance * Distance); false -> ((case (Center == 1.5) of true -> 1.25; false -> case (Center == 2.25) of true -> 1.0625; false -> 1.015625 end end) - (Distance * Distance)) end);
            false ->
            case ("easeOutQuad" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, (T * ((2.0 - T))));
            false ->
            case ("easeInOutQuad" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, case (T < 0.5) of true -> ((2.0 * T) * T); false -> (1.0 - ((2.0 * ((1.0 - T))) * ((1.0 - T)))) end);
            false ->
            case ("easeInOutCubic" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, case (T < 0.5) of true -> (((4.0 * T) * T) * T); false -> (1.0 - (((4.0 * ((1.0 - T))) * ((1.0 - T))) * ((1.0 - T)))) end);
            false ->
            case ("easeInOutSine" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, allbinary_java:divide(((1 - math:cos((T * erlang:get(allbinary_java:static_key('Math', 'PI')))))), 2));
            false ->
            case ("easeOutSine" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, math:sin(allbinary_java:divide((T * erlang:get(allbinary_java:static_key('Math', 'PI'))), 2)));
            false ->
            case ("easeOutExpo" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, case (T >= 1.0) of true -> 1; false -> (1 - math:pow(2, (float((-10)) * T))) end);
            false ->
            case ("easeOutCubic" =:= Easing) of
            true ->
            Inverse = (1.0 - T),
            erlang:put({local, ?MODULE, 'N66071', progress}, (1.0 - ((Inverse * Inverse) * Inverse)));
            false ->
            case ("easeInCirc" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, (1 - math:sqrt(erlang:max(0, (1.0 - (T * T))))));
            false ->
            case ("easeInCubic" =:= Easing) of
            true ->
            erlang:put({local, ?MODULE, 'N66071', progress}, ((T * T) * T));
            false ->
            erlang:put({local, ?MODULE, 'N66071', progress}, T)
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end
        end,
        erlang:get({local, ?MODULE, 'N66071', progress}).

startCamera(This, State, Name, Layer, X, Y, Easing, Duration) when (is_list(Name) orelse Name =:= undefined), (is_list(Layer) orelse Layer =:= undefined), is_number(X), is_number(Y), (is_list(Easing) orelse Easing =:= undefined), is_integer(Duration) ->
        begin % synchronized
            lists:foreach(fun(I) ->
                Prior = (fun(Target_N68138) -> (erlang:get({Target_N68138, '$class'})):get(Target_N68138, I) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'})),
                case ((fun(Target_N68191) -> (erlang:get({Target_N68191, '$class'})):equals(Target_N68191, Name) end)(erlang:get({Prior, name})) orelse (fun(Target_N68226) -> (erlang:get({Target_N68226, '$class'})):equals(Target_N68226, Layer) end)(erlang:get({Prior, layer}))) of
                    true ->
                    (fun(Target_N68270) -> (erlang:get({Target_N68270, '$class'})):remove(Target_N68270, I) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'}));
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N68337) -> (erlang:get({Target_N68337, '$class'})):size(Target_N68337) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
            Camera = 'CameraTransition':new(State, Name, Layer, X, Y, Easing, Duration),
            case (not (erlang:get({Camera, '$class'})):update(Camera, erlang:get({Camera, start}))) of
                true ->
                (fun(Target_N68546) -> (erlang:get({Target_N68546, '$class'})):add(Target_N68546, Camera) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'}));
                false -> ok
            end
        end.

% throws Exception
startSceneVariable(This, Scene, Variables, Name, Path, Target, Easing, Start, Duration) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration) ->
        begin % synchronized
            lists:foreach(fun(Index) ->
                case (fun(Target_N68790) -> (erlang:get({Target_N68790, '$class'})):equals(Target_N68790, Name) end)(erlang:get({(fun(Target_N68804) -> (erlang:get({Target_N68804, '$class'})):get(Target_N68804, Index) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'})), name})) of
                    true ->
                    (fun(Target_N68855) -> (erlang:get({Target_N68855, '$class'})):remove(Target_N68855, Index) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'}));
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N68922) -> (erlang:get({Target_N68922, '$class'})):size(Target_N68922) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
            Transition = 'SceneTransition':new(Scene, Variables, Name, Path, Target, Easing, Start, Duration),
            case (not (erlang:get({Transition, '$class'})):update(Transition, Start)) of
                true ->
                (fun(Target_N69131) -> (erlang:get({Target_N69131, '$class'})):add(Target_N69131, Transition) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'}));
                false -> ok
            end
        end.

% throws Exception
startVariable(This, Layer, Name, Path, Variables, Target, Easing, Start, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), (is_list(Path) orelse Path =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Start), is_integer(Duration), is_boolean(Destroy) ->
        (erlang:get({This, '$class'})):schedule(This, 'VariableTransition':new(Layer, Name, Path, Variables, Target, Easing, Start, Duration, Destroy)).

% throws Exception
stop(This, Layer, Name, Finish) when (is_list(Name) orelse Name =:= undefined), is_boolean(Finish) ->
        begin % synchronized
            lists:foreach(fun(Index) ->
                Item = (fun(Target_N69762) -> (erlang:get({Target_N69762, '$class'})):get(Target_N69762, Index) end)(erlang:get({This, 'active_pGDPositionTweens'})),
                case ((erlang:get({Item, layer}) =:= Layer) andalso (fun(Target_N69844) -> (erlang:get({Target_N69844, '$class'})):equals(Target_N69844, Name) end)(erlang:get({Item, name}))) of
                    true ->
                    (fun(Target_N69888) -> (erlang:get({Target_N69888, '$class'})):remove(Target_N69888, Index) end)(erlang:get({This, 'active_pGDPositionTweens'})),
                    case (Finish andalso (erlang:get({Item, '$class'})):update(Item, (erlang:get({Item, start}) + erlang:get({Item, duration})))) of
                        true ->
                        (erlang:get({This, '$class'})):complete(This, Item);
                        false -> ok
                    end;
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N70061) -> (erlang:get({Target_N70061, '$class'})):size(Target_N70061) end)(erlang:get({This, 'active_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1))
        end.

clear(This) ->
        begin % synchronized
            (fun(Target_N70317) -> (erlang:get({Target_N70317, '$class'})):clear(Target_N70317) end)(erlang:get({This, 'active_pGDPositionTweens'})),
            (fun(Target_N70340) -> (erlang:get({Target_N70340, '$class'})):clear(Target_N70340) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'})),
            (fun(Target_N70363) -> (erlang:get({Target_N70363, '$class'})):clear(Target_N70363) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'})),
            (fun(Target_N70386) -> (erlang:get({Target_N70386, '$class'})):clear(Target_N70386) end)(erlang:get({This, 'completed_pGDPositionTweens'}))
        end.

finished(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        begin % synchronized
            throw({'$return', ((fun(Target_N70453) -> (erlang:get({Target_N70453, '$class'})):containsKey(Target_N70453, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'completed_pGDPositionTweens'})) andalso (fun(Target_N70491) -> (erlang:get({Target_N70491, '$class'})):contains(Target_N70491, Name) end)((fun(Target_N70498) -> (erlang:get({Target_N70498, '$class'})):get(Target_N70498, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'completed_pGDPositionTweens'}))))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
complete(This, Transition) ->
        try
        case ((erlang:get({erlang:get({Transition, layer}), gdObject}) =/= erlang:get({Transition, owner})) orelse (fun(Target_N70686) -> (erlang:get({Target_N70686, '$class'})):isDestroyed(Target_N70686) end)(erlang:get({Transition, layer}))) of
            true ->
            (fun(Target_N70719) -> (erlang:get({Target_N70719, '$class'})):remove(Target_N70719, allbinary_java:handout({Transition, owner})) end)(erlang:get({This, 'completed_pGDPositionTweens'})),
            throw({'$return', ok});
            false -> ok
        end,
        case (not (fun(Target_N70771) -> (erlang:get({Target_N70771, '$class'})):containsKey(Target_N70771, allbinary_java:handout({erlang:get({Transition, layer}), gdObject})) end)(erlang:get({This, 'completed_pGDPositionTweens'}))) of
            true ->
            (fun(Target_N70826) -> (erlang:get({Target_N70826, '$class'})):put(Target_N70826, allbinary_java:handout({erlang:get({Transition, layer}), gdObject}), 'HashSet':new()) end)(erlang:get({This, 'completed_pGDPositionTweens'}));
            false -> ok
        end,
        (fun(Target_N70893) -> (erlang:get({Target_N70893, '$class'})):add(Target_N70893, erlang:get({Transition, 'name_pSceneTransition'})) end)((fun(Target_N70900) -> (erlang:get({Target_N70900, '$class'})):get(Target_N70900, allbinary_java:handout({erlang:get({Transition, layer}), gdObject})) end)(erlang:get({This, 'completed_pGDPositionTweens'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

progress(This, Layer, Name, Now) when (is_list(Name) orelse Name =:= undefined), is_integer(Now) ->
        try
        begin % synchronized
            lists:foreach(fun(Item) ->
                case (((erlang:get({Item, layer}) =:= Layer) andalso (erlang:get({Item, owner}) =:= erlang:get({Layer, gdObject}))) andalso (fun(Target_N71124) -> (erlang:get({Target_N71124, '$class'})):equals(Target_N71124, Name) end)(erlang:get({Item, name}))) of
                    true ->
                    throw({'$return', (erlang:get({Item, '$class'})):progress(Item, Now)});
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'active_pGDPositionTweens'}))),
            throw({'$return', case (erlang:get({This, '$class'})):finished(This, Layer, Name) of true -> 1.0; false -> 0.0 end})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

playing(This, Layer, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        begin % synchronized
            lists:foreach(fun(Item) ->
                case (((erlang:get({Item, layer}) =:= Layer) andalso (erlang:get({Item, owner}) =:= erlang:get({Layer, gdObject}))) andalso (fun(Target_N71487) -> (erlang:get({Target_N71487, '$class'})):equals(Target_N71487, Name) end)(erlang:get({Item, name}))) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'active_pGDPositionTweens'}))),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
start(This, Layer, Name, Horizontal, Target, Easing, Now, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_boolean(Horizontal), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Now), is_integer(Duration), is_boolean(Destroy) ->
        (erlang:get({This, '$class'})):schedule(This, 'Transition':new(Layer, Name, Horizontal, Target, Easing, Now, Duration, Destroy)).

% throws Exception
startSize(This, Layer, Name, Width, Target, Easing, Now, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_boolean(Width), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Now), is_integer(Duration), is_boolean(Destroy) ->
        Item = 'Transition':new(Layer, Name, Width, Target, Easing, Now, Duration, Destroy),
        erlang:put({Item, resizing}, true),
        allbinary_java:took({Item, initialSize}, case Width of true -> erlang:get({erlang:get({Layer, gdObject}), width}); false -> allbinary_java:handout({erlang:get({Layer, gdObject}), height}) end),
        allbinary_java:rput({Item, distance}, (Target - erlang:get({Item, initialSize}))),
        (erlang:get({This, '$class'})):schedule(This, Item).

% throws Exception
startOpacity(This, Layer, Name, Target, Easing, Now, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Now), is_integer(Duration), is_boolean(Destroy) ->
        Transition = 'Transition':new(Layer, Name, true, (erlang:get({Layer, '$class'})):getXP(Layer), Easing, Now, Duration, Destroy),
        erlang:put({Transition, alpha}, true),
        allbinary_java:took({Transition, initialOpacity}, allbinary_java:handout({erlang:get({Layer, gdObject}), opacity})),
        allbinary_java:rput({Transition, distance}, (erlang:max(0, erlang:min(255, Target)) - erlang:get({Transition, initialOpacity}))),
        (erlang:get({This, '$class'})):schedule(This, Transition).

% throws Exception
startScale(This, Layer, Name, X, Y, Easing, Now, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_number(X), is_number(Y), (is_list(Easing) orelse Easing =:= undefined), is_integer(Now), is_integer(Duration), is_boolean(Destroy) ->
        Transition = 'Transition':new(Layer, Name, true, (erlang:get({Layer, '$class'})):getXP(Layer), Easing, Now, Duration, Destroy),
        erlang:put({Transition, scaling}, true),
        allbinary_java:took({Transition, initialScaleX}, allbinary_java:handout({erlang:get({Layer, gdObject}), scaleX})),
        allbinary_java:took({Transition, initialScaleY}, allbinary_java:handout({erlang:get({Layer, gdObject}), scaleY})),
        allbinary_java:rput({Transition, distance}, (X - erlang:get({Transition, initialScaleX}))),
        allbinary_java:rput({Transition, otherDistance}, (Y - erlang:get({Transition, initialScaleY}))),
        (erlang:get({Layer, '$class'})):setScalable(Layer),
        (erlang:get({This, '$class'})):schedule(This, Transition).

% throws Exception
startAngle(This, Layer, Name, Target, Easing, Now, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_number(Target), (is_list(Easing) orelse Easing =:= undefined), is_integer(Now), is_integer(Duration), is_boolean(Destroy) ->
        Transition = 'Transition':new(Layer, Name, true, (erlang:get({Layer, '$class'})):getXP(Layer), Easing, Now, Duration, Destroy),
        erlang:put({Transition, angular}, true),
        allbinary_java:took({Transition, initialAngle}, (fun(Target_N73763) -> (erlang:get({Target_N73763, '$class'})):'Angle'(Target_N73763) end)(erlang:get({Layer, gdObject}))),
        allbinary_java:rput({Transition, distance}, (Target - erlang:get({Transition, initialAngle}))),
        (erlang:get({This, '$class'})):schedule(This, Transition).

% throws Exception
startPosition(This, Layer, Name, X, Y, Easing, Now, Duration, Destroy) when (is_list(Name) orelse Name =:= undefined), is_number(X), is_number(Y), (is_list(Easing) orelse Easing =:= undefined), is_integer(Now), is_integer(Duration), is_boolean(Destroy) ->
        Transition = 'Transition':new(Layer, Name, true, X, Easing, Now, Duration, Destroy),
        allbinary_java:rput({Transition, otherDistance}, (Y - (erlang:get({Layer, '$class'})):getYP(Layer))),
        (erlang:get({This, '$class'})):schedule(This, Transition).

% throws Exception
schedule(This, Next) ->
        begin % synchronized
            lists:foreach(fun(Index) ->
                Item = (fun(Target_N74480) -> (erlang:get({Target_N74480, '$class'})):get(Target_N74480, Index) end)(erlang:get({This, 'active_pGDPositionTweens'})),
                case ((erlang:get({Item, layer}) =:= erlang:get({Next, layer})) andalso (fun(Target_N74570) -> (erlang:get({Target_N74570, '$class'})):equals(Target_N74570, erlang:get({Next, name})) end)(erlang:get({Item, name}))) of
                    true ->
                    (fun(Target_N74622) -> (erlang:get({Target_N74622, '$class'})):remove(Target_N74622, Index) end)(erlang:get({This, 'active_pGDPositionTweens'}));
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N74689) -> (erlang:get({Target_N74689, '$class'})):size(Target_N74689) end)(erlang:get({This, 'active_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
            case (fun(Target_N74745) -> (erlang:get({Target_N74745, '$class'})):containsKey(Target_N74745, allbinary_java:handout({erlang:get({Next, layer}), gdObject})) end)(erlang:get({This, 'completed_pGDPositionTweens'})) of
                true ->
                (fun(Target_N74799) -> (erlang:get({Target_N74799, '$class'})):remove(Target_N74799, erlang:get({Next, name})) end)((fun(Target_N74806) -> (erlang:get({Target_N74806, '$class'})):get(Target_N74806, allbinary_java:handout({erlang:get({Next, layer}), gdObject})) end)(erlang:get({This, 'completed_pGDPositionTweens'})));
                false -> ok
            end,
            case (erlang:get({Next, '$class'})):update(Next, erlang:get({Next, start})) of
                true ->
                (erlang:get({This, '$class'})):complete(This, Next);
                false ->
                (fun(Target_N74922) -> (erlang:get({Target_N74922, '$class'})):add(Target_N74922, Next) end)(erlang:get({This, 'active_pGDPositionTweens'}))
            end
        end.

% throws Exception
update(This, Now) when is_integer(Now) ->
        begin % synchronized
            lists:foreach(fun(Index) ->
                case (fun(Target_N75085) -> (erlang:get({Target_N75085, '$class'})):update(Target_N75085, Now) end)((fun(Target_N75092) -> (erlang:get({Target_N75092, '$class'})):get(Target_N75092, Index) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'}))) of
                    true ->
                    (fun(Target_N75142) -> (erlang:get({Target_N75142, '$class'})):remove(Target_N75142, Index) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'}));
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N75209) -> (erlang:get({Target_N75209, '$class'})):size(Target_N75209) end)(erlang:get({This, 'cameraTransitions_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
            lists:foreach(fun(Index) ->
                case (fun(Target_N75273) -> (erlang:get({Target_N75273, '$class'})):update(Target_N75273, Now) end)((fun(Target_N75280) -> (erlang:get({Target_N75280, '$class'})):get(Target_N75280, Index) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'}))) of
                    true ->
                    (fun(Target_N75330) -> (erlang:get({Target_N75330, '$class'})):remove(Target_N75330, Index) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'}));
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N75397) -> (erlang:get({Target_N75397, '$class'})):size(Target_N75397) end)(erlang:get({This, 'sceneTransitions_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
            lists:foreach(fun(Index) ->
                Transition = (fun(Target_N75476) -> (erlang:get({Target_N75476, '$class'})):get(Target_N75476, Index) end)(erlang:get({This, 'active_pGDPositionTweens'})),
                case (erlang:get({Transition, '$class'})):update(Transition, Now) of
                    true ->
                    (fun(Target_N75560) -> (erlang:get({Target_N75560, '$class'})):remove(Target_N75560, Index) end)(erlang:get({This, 'active_pGDPositionTweens'})),
                    (erlang:get({This, '$class'})):complete(This, Transition);
                    false -> ok
                end
            end, allbinary_java:seq(((((fun(Target_N75653) -> (erlang:get({Target_N75653, '$class'})):size(Target_N75653) end)(erlang:get({This, 'active_pGDPositionTweens'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1))
        end.

