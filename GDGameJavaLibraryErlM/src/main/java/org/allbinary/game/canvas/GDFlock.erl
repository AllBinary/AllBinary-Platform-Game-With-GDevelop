% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.IdentityHashMap
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDFlock.Bird

-module('GDFlock').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'flock_pGDFlock'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'stepped_pGDFlock'}, 'IdentityHashMap':new()),
    erlang:put({This,'birds_pGDFlock'}, array:new(0, {default, undefined})),
    ok.

'$fields'() -> ['flock_pGDFlock', 'stepped_pGDFlock', 'birds_pGDFlock'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


bird(This, Layer) ->
        case (not (fun(Target_N65937) -> (erlang:get({Target_N65937, '$class'})):containsKey(Target_N65937, Layer) end)(erlang:get({This, 'flock_pGDFlock'}))) of
            true ->
            Bird = 'Bird':new(),
            allbinary_java:rput({Bird, x}, (erlang:get({Layer, '$class'})):getXP(Layer)),
            allbinary_java:rput({Bird, y}, (erlang:get({Layer, '$class'})):getYP(Layer)),
            (fun(Target_N66104) -> (erlang:get({Target_N66104, '$class'})):put(Target_N66104, Layer, Bird) end)(erlang:get({This, 'flock_pGDFlock'}));
            false -> ok
        end,
        (fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):get(Target_N66149, Layer) end)(erlang:get({This, 'flock_pGDFlock'})).

set(This, Layer, Key, Value) when (is_list(Key) orelse Key =:= undefined), is_number(Value) ->
        Bird = (erlang:get({This, '$class'})):bird(This, Layer),
        allbinary_java:rput({Bird, changed}, (erlang:get({Bird, changed}) bor 'GDFlock':settingMask(Key))),
        'GDFlock':apply(Bird, Key, Value).

settingMask(Key) when (is_list(Key) orelse Key =:= undefined) ->
        try
        begin
            Switch_N66481 = Key,
            case lists:member(Switch_N66481, ["MaxSpeed"]) of true ->
                throw({'$return', 1}); false ->
            case lists:member(Switch_N66481, ["MaxAcceleration"]) of true ->
                throw({'$return', 2}); false ->
            case lists:member(Switch_N66481, ["AlignmentWeight"]) of true ->
                throw({'$return', 4}); false ->
            case lists:member(Switch_N66481, ["SeparationWeight"]) of true ->
                throw({'$return', 8}); false ->
            case lists:member(Switch_N66481, ["CohesionWeight"]) of true ->
                throw({'$return', 16}); false ->
            case lists:member(Switch_N66481, ["AlignmentRadius"]) of true ->
                throw({'$return', 32}); false ->
            case lists:member(Switch_N66481, ["SeparationRadius"]) of true ->
                throw({'$return', 64}); false ->
            case lists:member(Switch_N66481, ["CohesionRadius"]) of true ->
                throw({'$return', 128}); false ->
            begin
                throw({'$return', 0}) end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

needsConfiguration(This, Layer) ->
        (not erlang:get({(erlang:get({This, '$class'})):bird(This, Layer), configured})).

initial(This, Layer, Key, Value) when (is_list(Key) orelse Key =:= undefined), is_number(Value) ->
        Bird = (erlang:get({This, '$class'})):bird(This, Layer),
        case (((erlang:get({Bird, changed}) band 'GDFlock':settingMask(Key))) =:= 0) of
            true ->
            'GDFlock':apply(Bird, Key, Value);
            false -> ok
        end.

apply(Bird, Key, Value) when (is_list(Key) orelse Key =:= undefined), is_number(Value) ->
        begin
            Switch_N67125 = Key,
            case lists:member(Switch_N67125, ["MaxSpeed"]) of true ->
                allbinary_java:rput({Bird, speed}, erlang:max(0, Value)),
                ok; false ->
            case lists:member(Switch_N67125, ["MaxAcceleration"]) of true ->
                allbinary_java:took({Bird, acceleration}, erlang:max(0, Value)),
                ok; false ->
            case lists:member(Switch_N67125, ["AlignmentWeight"]) of true ->
                allbinary_java:rput({Bird, alignment}, Value),
                ok; false ->
            case lists:member(Switch_N67125, ["SeparationWeight"]) of true ->
                allbinary_java:rput({Bird, separation}, Value),
                ok; false ->
            case lists:member(Switch_N67125, ["CohesionWeight"]) of true ->
                allbinary_java:rput({Bird, cohesion}, Value),
                ok; false ->
            case lists:member(Switch_N67125, ["AlignmentRadius"]) of true ->
                allbinary_java:took({Bird, alignmentRadius}, erlang:max(0, Value)),
                ok; false ->
            case lists:member(Switch_N67125, ["SeparationRadius"]) of true ->
                allbinary_java:took({Bird, separationRadius}, erlang:max(0, Value)),
                ok; false ->
            case lists:member(Switch_N67125, ["CohesionRadius"]) of true ->
                allbinary_java:took({Bird, cohesionRadius}, erlang:max(0, Value)),
                ok; false -> ok end end end end end end end end
        end.

seek(This, Layer, Target, Weight) when is_number(Weight) ->
        (erlang:get({This, '$class'})):seek(This, Layer, (fun(Target_N67794) -> (erlang:get({Target_N67794, '$class'})):'CenterX'(Target_N67794) end)(erlang:get({Target, gdObject})), (fun(Target_N67818) -> (erlang:get({Target_N67818, '$class'})):'CenterY'(Target_N67818) end)(erlang:get({Target, gdObject})), Weight).

seek(This, Layer, X, Y, Weight) when is_number(X), is_number(Y), is_number(Weight) ->
        (fun(Target_N67945) -> (erlang:get({Target_N67945, '$class'})):point(Target_N67945, (X - (fun(Target_N67988) -> (erlang:get({Target_N67988, '$class'})):'CenterX'(Target_N67988) end)(erlang:get({Layer, gdObject}))), (Y - (fun(Target_N68025) -> (erlang:get({Target_N68025, '$class'})):'CenterY'(Target_N68025) end)(erlang:get({Layer, gdObject}))), Weight) end)((erlang:get({This, '$class'})):bird(This, Layer)).

avoid(This, Layer, X, Y, Radius, Weight) when is_number(X), is_number(Y), is_number(Radius), is_number(Weight) ->
        try
        Bird = (erlang:get({This, '$class'})):bird(This, Layer),
        Speed = allbinary_java:math_hypot(allbinary_java:handout({Bird, vx}), allbinary_java:handout({Bird, vy})),
        case ((Speed == 0.0) orelse (Radius =< 0.0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Dx = (X - (fun(Target_N68386) -> (erlang:get({Target_N68386, '$class'})):'CenterX'(Target_N68386) end)(erlang:get({Layer, gdObject}))),
        Dy = (Y - (fun(Target_N68453) -> (erlang:get({Target_N68453, '$class'})):'CenterY'(Target_N68453) end)(erlang:get({Layer, gdObject}))),
        Distance = ((((erlang:get({Bird, vy}) * Dx) - (erlang:get({Bird, vx}) * Dy))) / Speed),
        case ((Distance > 0.0) andalso (Distance < Radius)) of
            true ->
            (erlang:get({Bird, '$class'})):point(Bird, (-Dy), Dx, Weight);
            false ->
            case ((Distance < 0.0) andalso (Distance > (-Radius))) of
            true ->
            (erlang:get({Bird, '$class'})):point(Bird, Dy, (-Dx), Weight);
            false -> ok
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
step(This, Layers, Frame, Elapsed, Rotate) when is_integer(Frame), is_integer(Elapsed), is_boolean(Rotate) ->
        try
        case ((fun(Target_N68949) -> (erlang:get({Target_N68949, '$class'})):containsKey(Target_N68949, Layers) end)(erlang:get({This, 'stepped_pGDFlock'})) andalso ((fun(Target_N68983) -> (erlang:get({Target_N68983, '$class'})):get(Target_N68983, Layers) end)(erlang:get({This, 'stepped_pGDFlock'})) =:= Frame)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N69037) -> (erlang:get({Target_N69037, '$class'})):put(Target_N69037, Layers, Frame) end)(erlang:get({This, 'stepped_pGDFlock'})),
        Size = (erlang:get({Layers, '$class'})):size(Layers),
        case (array:size(erlang:get({This, 'birds_pGDFlock'})) < Size) of
            true ->
            erlang:put({This, 'birds_pGDFlock'}, array:new(Size, {default, undefined}));
            false -> ok
        end,
        lists:foreach(fun(I) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            Bird = (erlang:get({This, '$class'})):bird(This, Layer),
            case ((erlang:get({Layer, '$class'})):getXP(Layer) =/= erlang:round(erlang:get({Bird, x}))) of
                true ->
                allbinary_java:rput({Bird, x}, (erlang:get({Layer, '$class'})):getXP(Layer));
                false -> ok
            end,
            case ((erlang:get({Layer, '$class'})):getYP(Layer) =/= erlang:round(erlang:get({Bird, y}))) of
                true ->
                allbinary_java:rput({Bird, y}, (erlang:get({Layer, '$class'})):getYP(Layer));
                false -> ok
            end,
            allbinary_java:rput({Bird, rotate}, Rotate),
            erlang:put({Bird, configured}, true),
            OutWriterOld_N69630 = erlang:get({This, 'birds_pGDFlock'}),
            erlang:put({This, 'birds_pGDFlock'}, allbinary_java:rc_set(I, Bird, erlang:get({This, 'birds_pGDFlock'}))), allbinary_java:publish_array_update(OutWriterOld_N69630, erlang:get({This, 'birds_pGDFlock'}), {This, 'birds_pGDFlock'})
        end, allbinary_java:seq(0, Size - 1)),
        lists:foreach(fun(I) ->
            begin erlang:erase({'$out_array', 'steer', 2, 1}), erlang:put({'$out_array_taking', 'steer', 2, 1}, true), OutArrayCall_N69744 = (fun(Target_N69744) -> (erlang:get({Target_N69744, '$class'})):steer(Target_N69744, allbinary_java:handout({This, 'birds_pGDFlock'}), Size) end)(array:get(I, erlang:get({This, 'birds_pGDFlock'}))), erlang:erase({'$out_array_taking', 'steer', 2, 1}), case erlang:erase({'$out_array', 'steer', 2, 1}) of undefined -> ok; OutArray_N69776 -> allbinary_java:out_array_back({This, 'birds_pGDFlock'}, OutArray_N69776) end, OutArrayCall_N69744 end
        end, allbinary_java:seq(0, Size - 1)),
        Seconds = (erlang:max(0, Elapsed) * 0.001),
        lists:foreach(fun(I) ->
            (fun(Target_N69945) -> (erlang:get({Target_N69945, '$class'})):move(Target_N69945, (erlang:get({Layers, '$class'})):get(Layers, I), Seconds) end)(array:get(I, erlang:get({This, 'birds_pGDFlock'})))
        end, allbinary_java:seq(0, Size - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

remove(This, Layer) ->
        (fun(Target_N70219) -> (erlang:get({Target_N70219, '$class'})):remove(Target_N70219, Layer) end)(erlang:get({This, 'flock_pGDFlock'})).

clear(This) ->
        (fun(Target_N70298) -> (erlang:get({Target_N70298, '$class'})):clear(Target_N70298) end)(erlang:get({This, 'flock_pGDFlock'})),
        (fun(Target_N70321) -> (erlang:get({Target_N70321, '$class'})):clear(Target_N70321) end)(erlang:get({This, 'stepped_pGDFlock'})),
        erlang:put({This, 'birds_pGDFlock'}, array:new(0, {default, undefined})).

