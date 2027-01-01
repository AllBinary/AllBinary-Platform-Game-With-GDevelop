% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject

-module('GDAbsorbus').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'REFERENCE_DIAMETER'}, 124.0),
    ok.

init_fields(This) ->
    ok.

'$fields'() -> [].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

selected(Candidates, Picked, Slot, Newest) when (is_tuple(Picked) orelse Picked =:= undefined), is_integer(Slot), is_boolean(Newest) ->
        try
        case (((Slot >= 0) andalso (Slot < array:size(Picked))) andalso (erlang:get({Candidates, '$class'})):contains(Candidates, array:get(Slot, Picked))) of
            true ->
            throw({'$return', array:get(Slot, Picked)});
            false -> ok
        end,
        lists:foreach(fun(Candidate) ->
            case ((Candidate =/= undefined) andalso (erlang:get({Candidates, '$class'})):contains(Candidates, Candidate)) of
                true ->
                throw({'$return', Candidate});
                false -> ok
            end
        end, allbinary_java:for_each_list(Picked)),
        (erlang:get({Candidates, '$class'})):get(Candidates, case Newest of true -> ((((erlang:get({Candidates, '$class'})):size(Candidates) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> 0 end)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
execute(Data, Action, Picked, SourceSlot, TargetSlot) when (is_list(Action) orelse Action =:= undefined), (is_tuple(Picked) orelse Picked =:= undefined), is_integer(SourceSlot), is_integer(TargetSlot) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66178'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66178'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66178', attached}, {local, ?MODULE, 'N66178', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N66178', picked}, Picked),
        try
        Place = (Action =:= "Absorbus::PlaceImage"),
        Remove = (Action =:= "Absorbus::RemoveWithImage"),
        Sources = 'ArrayList':new(),
        Targets = 'ArrayList':new(),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 1), Sources),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, case (Place orelse Remove) of true -> 2; false -> 3 end), Targets),
        case ((erlang:get({Sources, '$class'})):isEmpty(Sources) orelse (erlang:get({Targets, '$class'})):isEmpty(Targets)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        First = begin erlang:erase({'$out_array', 'selected', 4, 2}), erlang:put({'$out_array_taking', 'selected', 4, 2}, true), OutArrayCall_N66621 = 'GDAbsorbus':selected(Sources, allbinary_java:handout({local, ?MODULE, 'N66178', picked}), SourceSlot, Place), erlang:erase({'$out_array_taking', 'selected', 4, 2}), case erlang:erase({'$out_array', 'selected', 4, 2}) of undefined -> ok; OutArray_N66646 -> allbinary_java:out_array_back({local, ?MODULE, 'N66178', picked}, OutArray_N66646), erlang:put({'$out_array', 'execute', 5, 3}, OutArray_N66646) end, OutArrayCall_N66621 end,
        case (erlang:get({First, '$class'})):isDestroyed(First) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case Remove of
            true ->
            erlang:put({local, ?MODULE, 'N66178', attached}, false),
            lists:foreach(fun(Image) ->
                case ((not (erlang:get({Image, '$class'})):isDestroyed(Image)) andalso (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):attached(Target_N66802, Image, First) end)(erlang:get({Data, state}))) of
                    true ->
                    (erlang:get({Image, '$class'})):setDestroyed(Image, true),
                    erlang:put({local, ?MODULE, 'N66178', attached}, true);
                    false -> ok
                end
            end, allbinary_java:for_each_list(Targets)),
            case erlang:get({local, ?MODULE, 'N66178', attached}) of
                true ->
                (erlang:get({First, '$class'})):setDestroyed(First, true);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66178', attached})});
            false -> ok
        end,
        Second = begin erlang:erase({'$out_array', 'selected', 4, 2}), erlang:put({'$out_array_taking', 'selected', 4, 2}, true), OutArrayCall_N67022 = 'GDAbsorbus':selected(Targets, allbinary_java:handout({local, ?MODULE, 'N66178', picked}), TargetSlot, Place), erlang:erase({'$out_array_taking', 'selected', 4, 2}), case erlang:erase({'$out_array', 'selected', 4, 2}) of undefined -> ok; OutArray_N67047 -> allbinary_java:out_array_back({local, ?MODULE, 'N66178', picked}, OutArray_N67047), erlang:put({'$out_array', 'execute', 5, 3}, OutArray_N67047) end, OutArrayCall_N67022 end,
        case ((Second =:= First) orelse (erlang:get({Second, '$class'})):isDestroyed(Second)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case Place of
            true ->
            Scale = allbinary_java:divide(erlang:get({erlang:get({First, gdObject}), width}), erlang:get(allbinary_java:static_key('GDAbsorbus', 'REFERENCE_DIAMETER'))),
            allbinary_java:rput({erlang:get({Second, gdObject}), scaleX}, Scale),
            allbinary_java:rput({erlang:get({Second, gdObject}), scaleY}, Scale),
            (erlang:get({Second, '$class'})):setScalable(Second),
            'GDAbsorbus':center(Second, (fun(Target_N67371) -> (erlang:get({Target_N67371, '$class'})):'CenterX'(Target_N67371) end)(erlang:get({First, gdObject})), (fun(Target_N67395) -> (erlang:get({Target_N67395, '$class'})):'CenterY'(Target_N67395) end)(erlang:get({First, gdObject}))),
            throw({'$return', true});
            false -> ok
        end,
        Physics = (fun(Target_N67451) -> (erlang:get({Target_N67451, '$class'})):physics(Target_N67451) end)(erlang:get({Data, state})),
        case (not (erlang:get({Physics, '$class'})):ready(Physics)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Dx = ((fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):'CenterX'(Target_N67553) end)(erlang:get({Second, gdObject})) - (fun(Target_N67577) -> (erlang:get({Target_N67577, '$class'})):'CenterX'(Target_N67577) end)(erlang:get({First, gdObject}))),
        Dy = ((fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):'CenterY'(Target_N67636) end)(erlang:get({Second, gdObject})) - (fun(Target_N67660) -> (erlang:get({Target_N67660, '$class'})):'CenterY'(Target_N67660) end)(erlang:get({First, gdObject}))),
        Vx = (erlang:get({Physics, '$class'})):velocity(Physics, First, true),
        Vy = (erlang:get({Physics, '$class'})):velocity(Physics, First, false),
        OtherX = (erlang:get({Physics, '$class'})):velocity(Physics, Second, true),
        OtherY = (erlang:get({Physics, '$class'})):velocity(Physics, Second, false),
        case (Action =:= "Absorbus::AreGoingNearer") of
            true ->
            throw({'$return', (((Dx * ((Vx - OtherX))) + (Dy * ((Vy - OtherY)))) > 0.0)});
            false -> ok
        end,
        Diameter = allbinary_java:handout({erlang:get({First, gdObject}), width}),
        Other = allbinary_java:handout({erlang:get({Second, gdObject}), width}),
        Reduced = erlang:max(0, ((2 * allbinary_java:math_hypot(Dx, Dy)) - Diameter)),
        case ((Reduced >= Other) orelse (Diameter =< 0.0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Original = (Diameter * Diameter),
        Transferred = ((Other * Other) - (Reduced * Reduced)),
        Total = (Original + Transferred),
        'GDAbsorbus':resize(Physics, First, trunc(erlang:round(math:sqrt(Total)))),
        'GDAbsorbus':resize(Physics, Second, trunc(erlang:round(Reduced))),
        (erlang:get({Physics, '$class'})):velocity(Physics, First, ((((Vx * Original) + (OtherX * Transferred))) / Total), ((((Vy * Original) + (OtherY * Transferred))) / Total)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66178'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
center(Layer, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Layer, '$class'})):setPosition(Layer, (((erlang:get({Layer, '$class'})):getXP(Layer) + X) - (fun(Target_N69072) -> (erlang:get({Target_N69072, '$class'})):'CenterX'(Target_N69072) end)(erlang:get({Layer, gdObject}))), (((erlang:get({Layer, '$class'})):getYP(Layer) + Y) - (fun(Target_N69130) -> (erlang:get({Target_N69130, '$class'})):'CenterY'(Target_N69130) end)(erlang:get({Layer, gdObject}))), (erlang:get({Layer, '$class'})):getZP(Layer)),
        (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0).

% throws Exception
resize(Physics, Layer, Size) when is_integer(Size) ->
        AnyType = allbinary_java:handout({Layer, gdObject}),
        X = (erlang:get({AnyType, '$class'})):'CenterX'(AnyType),
        Y = (erlang:get({AnyType, '$class'})):'CenterY'(AnyType),
        allbinary_java:rput({AnyType, scaleX}, (erlang:get({AnyType, scaleX}) * (float(Size) / erlang:max(1, allbinary_java:handout({AnyType, width}))))),
        allbinary_java:rput({AnyType, scaleY}, (erlang:get({AnyType, scaleY}) * (float(Size) / erlang:max(1, allbinary_java:handout({AnyType, height}))))),
        (erlang:get({AnyType, '$class'})):updateSize(AnyType, Size, Size),
        (erlang:get({Layer, '$class'})):updateSize(Layer),
        (erlang:get({Layer, '$class'})):setScalable(Layer),
        'GDAbsorbus':center(Layer, X, Y),
        (erlang:get({Physics, '$class'})):resizeCircle(Physics, Layer, Size).

