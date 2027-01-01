% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDLinkedGrid
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDLinkedGrid
% import org.allbinary.game.canvas.GDLinkedGrid.GDLinkedGrid_Node
% import org.allbinary.game.canvas.GDInstruction

-module('GDLinkedGrid_Motion').
-allbinary_package('org.allbinary.game.canvas.GDLinkedGrid').
-allbinary_java_name('Motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'path_pGDLinkedGrid_Motion'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'next_pGDLinkedGrid_Motion', 0),
    allbinary_java:init_field(This, 'x_pGDLinkedGrid_Motion', 0.0),
    allbinary_java:init_field(This, 'y_pGDLinkedGrid_Motion', 0.0),
    allbinary_java:init_field(This, 'speed_pGDLinkedGrid_Motion', 0.0),
    allbinary_java:init_field(This, atNode, false),
    ok.

'$fields'() -> ['path_pGDLinkedGrid_Motion', 'next_pGDLinkedGrid_Motion', 'x_pGDLinkedGrid_Motion', 'y_pGDLinkedGrid_Motion', 'speed_pGDLinkedGrid_Motion', atNode].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


moving(This) ->
        (erlang:get({This, 'next_pGDLinkedGrid_Motion'}) < (fun(Target_N65945) -> (erlang:get({Target_N65945, '$class'})):size(Target_N65945) end)(erlang:get({This, 'path_pGDLinkedGrid_Motion'}))).

arrived(This) ->
        (erlang:get({This, atNode}) andalso (not (erlang:get({This, '$class'})):moving(This))).

% throws Exception
route(This, Data, Actor, Terrain, Destinations, CostClass) when (is_list(CostClass) orelse CostClass =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66032'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66032'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66032', destination}, {local, ?MODULE, 'N66032', step}, {local, ?MODULE, 'N66032', destination}]] end,
        try
        (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):clear(Target_N66043) end)(erlang:get({This, 'path_pGDLinkedGrid_Motion'})),
        erlang:put({This, 'next_pGDLinkedGrid_Motion'}, 0),
        erlang:put({This, atNode}, false),
        erlang:put({This, 'speed_pGDLinkedGrid_Motion'}, 0.0),
        erlang:put({This, 'x_pGDLinkedGrid_Motion'}, (fun(Target_N66153) -> (erlang:get({Target_N66153, '$class'})):'X'(Target_N66153) end)(erlang:get({Actor, gdObject}))),
        erlang:put({This, 'y_pGDLinkedGrid_Motion'}, (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):'Y'(Target_N66197) end)(erlang:get({Actor, gdObject}))),
        Toward = 'IdentityHashMap':new(),
        Available = 'IdentityHashMap':new(),
        lists:foreach(fun(Cell) ->
            case (not (erlang:get({Cell, '$class'})):isDestroyed(Cell)) of
                true ->
                (erlang:get({Available, '$class'})):put(Available, Cell, true);
                false -> ok
            end
        end, allbinary_java:for_each_list(Terrain)),
        Open = 'ArrayList':new(),
        lists:foreach(fun(Item_N66545) -> erlang:put({local, ?MODULE, 'N66032', destination}, Item_N66545),
            case (not (fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):isDestroyed(Target_N66560) end)(erlang:get({local, ?MODULE, 'N66032', destination}))) of
                true ->
                (erlang:get({Open, '$class'})):add(Open, 'GDLinkedGrid_Node':new(erlang:get({local, ?MODULE, 'N66032', destination}), 0, 0)),
                (erlang:get({Available, '$class'})):remove(Available, erlang:get({local, ?MODULE, 'N66032', destination}));
                false -> ok
            end
        end, allbinary_java:for_each_list(Destinations)),
        Field = allbinary_java:string_concat(["linktools_Cost.", CostClass]),
        (fun Loop() -> case ((not (erlang:get({Open, '$class'})):isEmpty(Open)) andalso (not (erlang:get({Toward, '$class'})):containsKey(Toward, Actor))) of true ->
            Current = (erlang:get({Open, '$class'})):remove(Open, ((((erlang:get({Open, '$class'})):size(Open) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Linked = allbinary_java:handout({erlang:get({Current, layer}), linkedGDGameLayerList}),
            try lists:foreach(fun(I) ->
                try
                Adjacent = (erlang:get({Linked, '$class'})):get(Linked, I),
                case (Adjacent =:= Actor) of
                    true ->
                    (erlang:get({Toward, '$class'})):put(Toward, Actor, allbinary_java:handout({Current, layer})),
                    throw('$break');
                    false -> ok
                end,
                case ((erlang:get({Available, '$class'})):remove(Available, Adjacent) =:= undefined) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case ((not (CostClass =:= "")) andalso (not (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):has(Target_N67152, allbinary_java:handout({Adjacent, gdObject}), Field) end)(erlang:get({Data, variables})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Weight = case (CostClass =:= "") of true -> 1; false -> (erlang:get({Data, '$class'})):numericVariable(Data, allbinary_java:handout({Adjacent, gdObject}), Field) end,
                (erlang:get({Toward, '$class'})):put(Toward, Adjacent, allbinary_java:handout({Current, layer})),
                'GDLinkedGrid':enqueue(Open, 'GDLinkedGrid_Node':new(Adjacent, (erlang:get({Current, cost}) + Weight), (erlang:get({Current, depth}) + 1)))
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (erlang:get({Linked, '$class'})):size(Linked) - 1)) catch throw:'$break' -> ok end,
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66032', step}, Actor),
        (fun Loop() -> case (erlang:get({Toward, '$class'})):containsKey(Toward, erlang:get({local, ?MODULE, 'N66032', step})) of true ->
            erlang:put({local, ?MODULE, 'N66032', destination}, (erlang:get({Toward, '$class'})):get(Toward, erlang:get({local, ?MODULE, 'N66032', step}))),
            case (((fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):'X'(Target_N67719) end)(erlang:get({erlang:get({local, ?MODULE, 'N66032', destination}), gdObject})) =/= (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):'X'(Target_N67743) end)(erlang:get({erlang:get({local, ?MODULE, 'N66032', step}), gdObject}))) orelse ((fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):'Y'(Target_N67772) end)(erlang:get({erlang:get({local, ?MODULE, 'N66032', destination}), gdObject})) =/= (fun(Target_N67796) -> (erlang:get({Target_N67796, '$class'})):'Y'(Target_N67796) end)(erlang:get({erlang:get({local, ?MODULE, 'N66032', step}), gdObject})))) of
                true ->
                (fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):add(Target_N67830, array:from_list([allbinary_java:rc_slot((fun(Target_N67862) -> (erlang:get({Target_N67862, '$class'})):'X'(Target_N67862) end)(erlang:get({erlang:get({local, ?MODULE, 'N66032', destination}), gdObject}))), allbinary_java:rc_slot((fun(Target_N67886) -> (erlang:get({Target_N67886, '$class'})):'Y'(Target_N67886) end)(erlang:get({erlang:get({local, ?MODULE, 'N66032', destination}), gdObject})))])) end)(erlang:get({This, 'path_pGDLinkedGrid_Motion'}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66032', step}, erlang:get({local, ?MODULE, 'N66032', destination})),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, '$class'})):moving(This)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66032'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
step(This, Actor, Millis, Acceleration, Maximum, Rotate, RotationSpeed, Offset) when is_integer(Millis), is_number(Acceleration), is_number(Maximum), is_boolean(Rotate), is_number(RotationSpeed), is_number(Offset) ->
        try
        case (not (erlang:get({This, '$class'})):moving(This)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Dt = (float(Millis) / 1000.0),
        erlang:put({This, 'speed_pGDLinkedGrid_Motion'}, erlang:min(Maximum, (erlang:get({This, 'speed_pGDLinkedGrid_Motion'}) + (Acceleration * Dt)))),
        allbinary_java:took({local, ?MODULE, 'N68162', target}, (fun(Target_N68349) -> (erlang:get({Target_N68349, '$class'})):get(Target_N68349, erlang:get({This, 'next_pGDLinkedGrid_Motion'})) end)(erlang:get({This, 'path_pGDLinkedGrid_Motion'}))),
        Dx = (float(array:get(0, erlang:get({local, ?MODULE, 'N68162', target}))) - erlang:get({This, 'x_pGDLinkedGrid_Motion'})),
        Dy = (float(array:get(1, erlang:get({local, ?MODULE, 'N68162', target}))) - erlang:get({This, 'y_pGDLinkedGrid_Motion'})),
        Remaining = allbinary_java:math_hypot(Dx, Dy),
        Travel = (erlang:get({This, 'speed_pGDLinkedGrid_Motion'}) * Dt),
        erlang:put({This, atNode}, (Remaining =< Travel)),
        case erlang:get({This, atNode}) of
            true ->
            erlang:put({This, 'x_pGDLinkedGrid_Motion'}, float(array:get(0, erlang:get({local, ?MODULE, 'N68162', target})))),
            erlang:put({This, 'y_pGDLinkedGrid_Motion'}, float(array:get(1, erlang:get({local, ?MODULE, 'N68162', target})))),
            erlang:put({This, 'next_pGDLinkedGrid_Motion'}, ((erlang:get({This, 'next_pGDLinkedGrid_Motion'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (not (erlang:get({This, '$class'})):moving(This)) of
                true ->
                erlang:put({This, 'speed_pGDLinkedGrid_Motion'}, 0.0);
                false -> ok
            end;
            false ->
            erlang:put({This, 'x_pGDLinkedGrid_Motion'}, (erlang:get({This, 'x_pGDLinkedGrid_Motion'}) + ((Dx * Travel) / Remaining))),
            erlang:put({This, 'y_pGDLinkedGrid_Motion'}, (erlang:get({This, 'y_pGDLinkedGrid_Motion'}) + ((Dy * Travel) / Remaining)))
        end,
        case Rotate of
            true ->
            Heading = (((math:atan2(Dy, Dx)) * 180 / math:pi()) + Offset),
            Angle = (fun(Target_N69094) -> (erlang:get({Target_N69094, '$class'})):'Angle'(Target_N69094) end)(erlang:get({Actor, gdObject})),
            Turn = allbinary_java:math_IEEEremainder((Heading - Angle), 360),
            MaxTurn = (RotationSpeed * Dt),
            (fun(Target_N69258) -> (erlang:get({Target_N69258, '$class'})):setAngle(Target_N69258, trunc(erlang:round((Angle + erlang:max((-MaxTurn), erlang:min(MaxTurn, Turn))))), Actor) end)(erlang:get({Actor, gdObject}));
            false -> ok
        end,
        (erlang:get({Actor, '$class'})):setPosition(Actor, trunc(erlang:round(erlang:get({This, 'x_pGDLinkedGrid_Motion'}))), trunc(erlang:round(erlang:get({This, 'y_pGDLinkedGrid_Motion'}))), (erlang:get({Actor, '$class'})):getZP(Actor)),
        (erlang:get({Actor, '$class'})):updateGDObject(Actor, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

