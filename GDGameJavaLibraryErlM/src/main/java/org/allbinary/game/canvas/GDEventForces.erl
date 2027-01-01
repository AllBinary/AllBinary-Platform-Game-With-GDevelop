% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDEventForces.GDEventForces_Motion

-module('GDEventForces').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'motions_pGDEventForces'}, 'WeakHashMap':new()),
    ok.

'$fields'() -> ['motions_pGDEventForces'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


setVelocity(This, Layer, X, Y) when is_number(X), is_number(Y) ->
        Motion = 'GDEventForces_Motion':new(),
        allbinary_java:rput({Motion, vx}, X),
        allbinary_java:rput({Motion, vy}, Y),
        (fun(Target_N65904) -> (erlang:get({Target_N65904, '$class'})):put(Target_N65904, allbinary_java:handout({Layer, gdObject}), Motion) end)(erlang:get({This, 'motions_pGDEventForces'})).

add(This, Layer, Degrees, Speed) when is_number(Degrees), is_number(Speed) ->
        case (not (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):containsKey(Target_N66043, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            (fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):put(Target_N66090, allbinary_java:handout({Layer, gdObject}), 'GDEventForces_Motion':new()) end)(erlang:get({This, 'motions_pGDEventForces'}));
            false -> ok
        end,
        Motion = (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):get(Target_N66163, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        allbinary_java:rput({Motion, vx}, (erlang:get({Motion, vx}) + (math:cos(((Degrees) * math:pi() / 180)) * Speed))),
        allbinary_java:rput({Motion, vy}, (erlang:get({Motion, vy}) + (math:sin(((Degrees) * math:pi() / 180)) * Speed))).

speed(This, Layer) ->
        try
        case (not (fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):containsKey(Target_N66478, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Motion = (fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):get(Target_N66551, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        allbinary_java:math_hypot(erlang:get({Motion, vx}), erlang:get({Motion, vy}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

angle(This, Layer) ->
        try
        case (not (fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):containsKey(Target_N66714, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            throw({'$return', (fun(Target_N66761) -> (erlang:get({Target_N66761, '$class'})):'ForceAngle'(Target_N66761) end)(erlang:get({Layer, gdObject}))});
            false -> ok
        end,
        Motion = (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):get(Target_N66807, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        (((360 + ((math:atan2(erlang:get({Motion, vy}), erlang:get({Motion, vx}))) * 180 / math:pi()))) rem 360)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

reflectNormal(This, Layer, Nx, Ny) when is_number(Nx), is_number(Ny) ->
        try
        case (not (fun(Target_N67011) -> (erlang:get({Target_N67011, '$class'})):containsKey(Target_N67011, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Motion = (fun(Target_N67079) -> (erlang:get({Target_N67079, '$class'})):get(Target_N67079, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        Dot = ((erlang:get({Motion, vx}) * Nx) + (erlang:get({Motion, vy}) * Ny)),
        case (Dot >= 0.0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:rput({Motion, vx}, (erlang:get({Motion, vx}) - ((2.0 * Dot) * Nx))),
        allbinary_java:rput({Motion, vy}, (erlang:get({Motion, vy}) - ((2.0 * Dot) * Ny))),
        erlang:put({Motion, xFraction}, 0),
        erlang:put({Motion, yFraction}, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

reflect(This, Layer, Horizontal, Sign) when is_boolean(Horizontal), is_integer(Sign) ->
        try
        case (not (fun(Target_N67518) -> (erlang:get({Target_N67518, '$class'})):containsKey(Target_N67518, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Motion = (fun(Target_N67586) -> (erlang:get({Target_N67586, '$class'})):get(Target_N67586, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        case Horizontal of
            true ->
            allbinary_java:rput({Motion, vx}, (Sign * erlang:abs(erlang:get({Motion, vx})))),
            erlang:put({Motion, xFraction}, 0);
            false ->
            allbinary_java:rput({Motion, vy}, (Sign * erlang:abs(erlang:get({Motion, vy})))),
            erlang:put({Motion, yFraction}, 0)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

stop(This, Layer) ->
        (fun(Target_N67959) -> (erlang:get({Target_N67959, '$class'})):remove(Target_N67959, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        (erlang:get({Layer, '$class'})):'StopForce'(Layer).

% throws Exception
impulse(This, Layer, Degrees, Speed, Elapsed) when is_number(Degrees), is_number(Speed), is_integer(Elapsed) ->
        try
        case ((Elapsed =< 0) orelse (erlang:get({Layer, '$class'})):isDestroyed(Layer)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (not (fun(Target_N68122) -> (erlang:get({Target_N68122, '$class'})):containsKey(Target_N68122, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            (fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):put(Target_N68169, allbinary_java:handout({Layer, gdObject}), 'GDEventForces_Motion':new()) end)(erlang:get({This, 'motions_pGDEventForces'}));
            false -> ok
        end,
        Motion = (fun(Target_N68242) -> (erlang:get({Target_N68242, '$class'})):get(Target_N68242, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        Distance = ((Speed * float(Elapsed)) / 1000.0),
        (erlang:get({This, '$class'})):advance(This, Layer, Motion, (math:cos(((Degrees) * math:pi() / 180)) * Distance), (math:sin(((Degrees) * math:pi() / 180)) * Distance), Elapsed)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

component(This, Layer, Horizontal, Frame) when is_boolean(Horizontal), is_integer(Frame) ->
        try
        Motion = (fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):get(Target_N68651, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        case (Motion =:= undefined) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Base = case Horizontal of true -> erlang:get({Motion, vx}); false -> erlang:get({Motion, vy}) end,
        case (erlang:get({Motion, impulseFrame}) =/= Frame) of
            true ->
            throw({'$return', Base});
            false -> ok
        end,
        (Base + (case Horizontal of true -> allbinary_java:handout({Motion, frameX}); false -> allbinary_java:handout({Motion, frameY}) end))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

impulseXY(This, Layer, Vx, Vy, Elapsed) when is_number(Vx), is_number(Vy), is_integer(Elapsed) ->
        (erlang:get({This, '$class'})):moveBy(This, Layer, ((Vx * float(Elapsed)) / 1000.0), ((Vy * float(Elapsed)) / 1000.0), Elapsed).

impulseXY(This, Layer, Vx, Vy, Elapsed, Frame) when is_number(Vx), is_number(Vy), is_integer(Elapsed), is_integer(Frame) ->
        (erlang:get({This, '$class'})):impulseXY(This, Layer, Vx, Vy, Elapsed),
        Motion = (fun(Target_N69285) -> (erlang:get({Target_N69285, '$class'})):get(Target_N69285, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        case (erlang:get({Motion, impulseFrame}) =/= Frame) of
            true ->
            erlang:put({Motion, frameX}, 0),
            erlang:put({Motion, frameY}, 0),
            allbinary_java:rput({Motion, impulseFrame}, Frame);
            false -> ok
        end,
        allbinary_java:rput({Motion, frameX}, (erlang:get({Motion, frameX}) + Vx)),
        allbinary_java:rput({Motion, frameY}, (erlang:get({Motion, frameY}) + Vy)).

moveBy(This, Layer, Dx, Dy, Elapsed) when is_number(Dx), is_number(Dy), is_integer(Elapsed) ->
        case (not (fun(Target_N69669) -> (erlang:get({Target_N69669, '$class'})):containsKey(Target_N69669, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            (fun(Target_N69716) -> (erlang:get({Target_N69716, '$class'})):put(Target_N69716, allbinary_java:handout({Layer, gdObject}), 'GDEventForces_Motion':new()) end)(erlang:get({This, 'motions_pGDEventForces'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):advance(This, Layer, (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):get(Target_N69794, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})), Dx, Dy, Elapsed).

% throws Exception
rotate(This, Layer, Degrees) when is_number(Degrees) ->
        case (not (fun(Target_N69971) -> (erlang:get({Target_N69971, '$class'})):containsKey(Target_N69971, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) of
            true ->
            (fun(Target_N70018) -> (erlang:get({Target_N70018, '$class'})):put(Target_N70018, allbinary_java:handout({Layer, gdObject}), 'GDEventForces_Motion':new()) end)(erlang:get({This, 'motions_pGDEventForces'}));
            false -> ok
        end,
        Motion = (fun(Target_N70091) -> (erlang:get({Target_N70091, '$class'})):get(Target_N70091, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
        allbinary_java:rput({Motion, angleFraction}, (erlang:get({Motion, angleFraction}) + Degrees)),
        Turn = trunc(erlang:round(allbinary_java:handout({Motion, angleFraction}))),
        allbinary_java:rput({Motion, angleFraction}, (erlang:get({Motion, angleFraction}) - Turn)),
        case (Turn =/= 0) of
            true ->
            (fun(Target_N70313) -> (erlang:get({Target_N70313, '$class'})):setAngle(Target_N70313, trunc((((fun(Target_N70348) -> (erlang:get({Target_N70348, '$class'})):'Angle'(Target_N70348) end)(erlang:get({Layer, gdObject})) + Turn))), Layer) end)(erlang:get({Layer, gdObject}));
            false -> ok
        end.

advance(This, Layer, Motion, X, Y, Elapsed) when is_number(X), is_number(Y), is_integer(Elapsed) ->
        allbinary_java:rput({Motion, xFraction}, (erlang:get({Motion, xFraction}) + X)),
        allbinary_java:rput({Motion, yFraction}, (erlang:get({Motion, yFraction}) + Y)),
        Dx = trunc(erlang:round(allbinary_java:handout({Motion, xFraction}))),
        Dy = trunc(erlang:round(allbinary_java:handout({Motion, yFraction}))),
        allbinary_java:rput({Motion, xFraction}, (erlang:get({Motion, xFraction}) - Dx)),
        allbinary_java:rput({Motion, yFraction}, (erlang:get({Motion, yFraction}) - Dy)),
        (erlang:get({Layer, '$class'})):setPosition(Layer, ((erlang:get({Layer, '$class'})):getXP(Layer) + Dx), ((erlang:get({Layer, '$class'})):getYP(Layer) + Dy), (erlang:get({Layer, '$class'})):getZP(Layer)),
        (erlang:get({Layer, '$class'})):updateGDObject(Layer, Elapsed).

% throws Exception
step(This, Layers, Elapsed) when is_integer(Elapsed) ->
        try
        case (Elapsed =< 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            try
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case ((not (fun(Target_N71143) -> (erlang:get({Target_N71143, '$class'})):containsKey(Target_N71143, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'}))) orelse (erlang:get({Layer, '$class'})):isDestroyed(Layer)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Motion = (fun(Target_N71228) -> (erlang:get({Target_N71228, '$class'})):get(Target_N71228, allbinary_java:handout({Layer, gdObject})) end)(erlang:get({This, 'motions_pGDEventForces'})),
            (erlang:get({This, '$class'})):advance(This, Layer, Motion, ((erlang:get({Motion, vx}) * Elapsed) / 1000.0), ((erlang:get({Motion, vy}) * Elapsed) / 1000.0), Elapsed)
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

reset(This) ->
        (fun(Target_N71561) -> (erlang:get({Target_N71561, '$class'})):clear(Target_N71561) end)(erlang:get({This, 'motions_pGDEventForces'})).

