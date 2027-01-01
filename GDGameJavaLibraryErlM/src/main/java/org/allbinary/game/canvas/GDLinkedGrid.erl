% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDLinkedGrid.GDLinkedGrid_Node
% import org.allbinary.game.canvas.GDLinkedGrid.GDLinkedGrid_Motion
% import org.allbinary.game.canvas.GDInstruction
% import org.allbinary.game.canvas.GDInstanceSelection

-module('GDLinkedGrid').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'DISTANCE'}, "__linkTools.weightSum"),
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

enqueue(Open, Node) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65818'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65818'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65818', left}, {local, ?MODULE, 'N65818', right}]] end,
        try
        erlang:put({local, ?MODULE, 'N65818', left}, 0),
        erlang:put({local, ?MODULE, 'N65818', right}, (erlang:get({Open, '$class'})):size(Open)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65818', left}) < erlang:get({local, ?MODULE, 'N65818', right})) of true ->
            Middle = (((((erlang:get({local, ?MODULE, 'N65818', left}) + erlang:get({local, ?MODULE, 'N65818', right})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2),
            Current = (erlang:get({Open, '$class'})):get(Open, Middle),
            case ((erlang:get({Current, cost}) < erlang:get({Node, cost})) orelse (((erlang:get({Current, cost}) =:= erlang:get({Node, cost})) andalso (erlang:get({Current, depth}) < erlang:get({Node, depth}))))) of
                true ->
                erlang:put({local, ?MODULE, 'N65818', right}, Middle);
                false ->
                erlang:put({local, ?MODULE, 'N65818', left}, (((Middle + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end,
            Loop();
        false -> ok end end)(),
        (erlang:get({Open, '$class'})):add(Open, erlang:get({local, ?MODULE, 'N65818', left}), Node)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65818'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
pathAction(Data, Operation) when (is_list(Operation) orelse Operation =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66376'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66376'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66376', result}, {local, ?MODULE, 'N66376', motion}, {local, ?MODULE, 'N66376', motion}]] end,
        try
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 0), allbinary_java:handout({Data, selection})),
        Terrain = 'ArrayList':new(),
        Destinations = 'ArrayList':new(),
        case (Operation =:= "MoveTo") of
            true ->
            (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 2), Terrain),
            (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 3), Destinations);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66376', result}, false),
        erlang:put({Data, selected}, 0),
        (fun Loop() -> case (erlang:get({Data, selected}) < (fun(Target_N67573) -> (erlang:get({Target_N67573, '$class'})):size(Target_N67573) end)(erlang:get({Data, selection}))) of true ->
            try
            Actor = (fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):get(Target_N66759, allbinary_java:handout({Data, selected})) end)(erlang:get({Data, selection})),
            case (erlang:get({Actor, '$class'})):isDestroyed(Actor) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (Operation =:= "MoveTo") of
                true ->
                erlang:put({local, ?MODULE, 'N66376', motion}, 'GDLinkedGrid_Motion':new()),
                case (fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):route(Target_N66930, Data, Actor, Terrain, Destinations, (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 4))) end)(erlang:get({local, ?MODULE, 'N66376', motion})) of
                    true ->
                    (fun(Target_N67085) -> (erlang:get({Target_N67085, '$class'})):put(Target_N67085, Actor, erlang:get({local, ?MODULE, 'N66376', motion})) end)(erlang:get({erlang:get({Data, state}), linkMotion})),
                    erlang:put({local, ?MODULE, 'N66376', result}, true);
                    false ->
                    (fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):remove(Target_N67031, Actor) end)(erlang:get({erlang:get({Data, state}), linkMotion}))
                end,
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66376', motion}, (fun(Target_N67185) -> (erlang:get({Target_N67185, '$class'})):get(Target_N67185, Actor) end)(erlang:get({erlang:get({Data, state}), linkMotion}))),
            case (erlang:get({local, ?MODULE, 'N66376', motion}) =:= undefined) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (Operation =:= "ForgetPath") of
                true ->
                (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):remove(Target_N67483, Actor) end)(erlang:get({erlang:get({Data, state}), linkMotion})),
                erlang:put({local, ?MODULE, 'N66376', result}, true);
                false ->
                case ((((Operation =:= "HasReachedNode") andalso erlang:get({erlang:get({local, ?MODULE, 'N66376', motion}), atNode})) orelse ((Operation =:= "HasReachedDestination") andalso (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):arrived(Target_N67383) end)(erlang:get({local, ?MODULE, 'N66376', motion})))) orelse ((Operation =:= "IsMoving") andalso (fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):moving(Target_N67428) end)(erlang:get({local, ?MODULE, 'N66376', motion})))) of
                true ->
                erlang:put({local, ?MODULE, 'N66376', result}, true);
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end,
            allbinary_java:rput({Data, selected}, erlang:get({Data, selected}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N66376', result})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66376'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
reach(Data, Node, Weighted) when is_integer(Node), is_boolean(Weighted) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67743'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67743'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67743', layer}, {local, ?MODULE, 'N67743', layer}, {local, ?MODULE, 'N67743', found}]] end,
        try
        try
        Matches = (fun(Target_N67769) -> (erlang:get({Target_N67769, '$class'})):picks(Target_N67769, Node) end)(erlang:get({Data, state})),
        (erlang:get({Matches, '$class'})):reset(Matches),
        Candidates = 'ArrayList':new(),
        (erlang:get({Data, '$class'})):collectScene(Data, (erlang:get({Data, '$class'})):p(Data, 1), Candidates),
        lists:foreach(fun(Item_N67953) -> erlang:put({local, ?MODULE, 'N67743', layer}, Item_N67953),
            (erlang:get({Matches, '$class'})):consider(Matches, erlang:get({local, ?MODULE, 'N67743', layer}))
        end, allbinary_java:for_each_list(Candidates)),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 1), Candidates),
        Available = 'IdentityHashMap':new(),
        lists:foreach(fun(Item_N68154) -> erlang:put({local, ?MODULE, 'N67743', layer}, Item_N68154),
            case (not (fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):isDestroyed(Target_N68169) end)(erlang:get({local, ?MODULE, 'N67743', layer}))) of
                true ->
                (erlang:get({Available, '$class'})):put(Available, erlang:get({local, ?MODULE, 'N67743', layer}), true);
                false -> ok
            end
        end, allbinary_java:for_each_list(Candidates)),
        Targets = 'ArrayList':new(),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 2), Targets),
        case ((erlang:get({Targets, '$class'})):isEmpty(Targets) orelse (erlang:get({Available, '$class'})):isEmpty(Available)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Initial = case Weighted of true -> (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, 3)); false -> "" end,
        Limit = (erlang:get({Data, '$class'})):n(Data, case Weighted of true -> 4; false -> 3 end),
        CostClass = (erlang:get({Data, '$class'})):text(Data, (erlang:get({Data, '$class'})):p(Data, case Weighted of true -> 5; false -> 4 end)),
        MaxDepth = case Weighted of true -> (erlang:get({Data, '$class'})):n(Data, 6); false -> 'Integer':'MAX_VALUE'() end,
        SkipFirst = (Weighted andalso ((string:equal("yes", (erlang:get({Data, '$class'})):p(Data, 7), true) orelse string:equal("true", (erlang:get({Data, '$class'})):p(Data, 7), true)))),
        Path = allbinary_java:string_concat(["linktools_Cost.", CostClass]),
        Open = 'ArrayList':new(),
        lists:foreach(fun(Target) ->
            try
            case (erlang:get({Target, '$class'})):isDestroyed(Target) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Start = case (Initial =:= "") of true -> 0; false -> (erlang:get({Data, '$class'})):numericVariable(Data, allbinary_java:handout({Target, gdObject}), Initial) end,
            (fun(Target_N69162) -> (erlang:get({Target_N69162, '$class'})):set(Target_N69162, allbinary_java:handout({Target, gdObject}), erlang:get(allbinary_java:static_key('GDLinkedGrid', 'DISTANCE')), Start) end)(erlang:get({Data, variables})),
            'GDLinkedGrid':enqueue(Open, 'GDLinkedGrid_Node':new(Target, Start, 0))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Targets)),
        erlang:put({local, ?MODULE, 'N67743', found}, false),
        (fun Loop() -> case (not (erlang:get({Open, '$class'})):isEmpty(Open)) of true ->
            try
            Current = (erlang:get({Open, '$class'})):remove(Open, ((((erlang:get({Open, '$class'})):size(Open) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (erlang:get({Current, depth}) >= MaxDepth) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Links = allbinary_java:handout({erlang:get({Current, layer}), linkedGDGameLayerList}),
            lists:foreach(fun(I) ->
                try
                Next = (erlang:get({Links, '$class'})):get(Links, I),
                case (not (erlang:get({Available, '$class'})):containsKey(Available, Next)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case ((not (CostClass =:= "")) andalso (not (fun(Target_N69712) -> (erlang:get({Target_N69712, '$class'})):has(Target_N69712, allbinary_java:handout({Next, gdObject}), Path) end)(erlang:get({Data, variables})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Terrain = case (CostClass =:= "") of true -> 1; false -> (erlang:get({Data, '$class'})):numericVariable(Data, allbinary_java:handout({Next, gdObject}), Path) end,
                Cost = case ((Terrain == 0.0) orelse Weighted) of true -> Terrain; false -> 1 end,
                case ((erlang:get({Current, cost}) + Cost) > Limit) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Sum = case (SkipFirst andalso (erlang:get({Current, depth}) =:= 0)) of true -> erlang:get({Current, cost}); false -> (erlang:get({Current, cost}) + Cost) end,
                (erlang:get({Available, '$class'})):remove(Available, Next),
                (erlang:get({Matches, '$class'})):include(Matches, Next),
                erlang:put({local, ?MODULE, 'N67743', found}, true),
                (fun(Target_N70212) -> (erlang:get({Target_N70212, '$class'})):set(Target_N70212, allbinary_java:handout({Next, gdObject}), erlang:get(allbinary_java:static_key('GDLinkedGrid', 'DISTANCE')), Sum) end)(erlang:get({Data, variables})),
                'GDLinkedGrid':enqueue(Open, 'GDLinkedGrid_Node':new(Next, Sum, (erlang:get({Current, depth}) + 1)))
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (erlang:get({Links, '$class'})):size(Links) - 1))
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N67743', found})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67743'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
snap(Data) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70574'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70574'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70574', col}, {local, ?MODULE, 'N70574', row}]] end,
        try
        try
        Width = (erlang:get({Data, '$class'})):n(Data, 2),
        Height = (erlang:get({Data, '$class'})):n(Data, 3),
        case (not ((Width > 0.0) andalso (Height > 0.0))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        OffsetX = (erlang:get({Data, '$class'})):n(Data, 4),
        OffsetY = (erlang:get({Data, '$class'})):n(Data, 5),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 1), allbinary_java:handout({Data, selection})),
        lists:foreach(fun(Layer) ->
            try
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            X = ((((fun(Target_N70990) -> (erlang:get({Target_N70990, '$class'})):'X'(Target_N70990) end)(erlang:get({Layer, gdObject})) - OffsetX)) / Width),
            Y = ((((fun(Target_N71074) -> (erlang:get({Target_N71074, '$class'})):'Y'(Target_N71074) end)(erlang:get({Layer, gdObject})) - OffsetY)) / Height),
            erlang:put({local, ?MODULE, 'N70574', col}, erlang:round((2.0 * X))),
            erlang:put({local, ?MODULE, 'N70574', row}, erlang:round((2.0 * Y))),
            case ((((((erlang:get({local, ?MODULE, 'N70574', col}) + erlang:get({local, ?MODULE, 'N70574', row})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) rem 2) =/= 0) of
                true ->
                Dx = (X - (float(erlang:get({local, ?MODULE, 'N70574', col})) * 0.5)),
                Dy = (Y - (float(erlang:get({local, ?MODULE, 'N70574', row})) * 0.5)),
                case (erlang:abs(Dx) > erlang:abs(Dy)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N70574', col}, (((erlang:get({local, ?MODULE, 'N70574', col}) + case (Dx > 0.0) of true -> 1; false -> (-1) end) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000));
                    false ->
                    erlang:put({local, ?MODULE, 'N70574', row}, (((erlang:get({local, ?MODULE, 'N70574', row}) + case (Dy > 0.0) of true -> 1; false -> (-1) end) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))
                end;
                false -> ok
            end,
            (erlang:get({Layer, '$class'})):setPosition(Layer, trunc(erlang:round((OffsetX + ((float(erlang:get({local, ?MODULE, 'N70574', col})) * 0.5) * Width)))), trunc(erlang:round((OffsetY + ((float(erlang:get({local, ?MODULE, 'N70574', row})) * 0.5) * Height)))), (erlang:get({Layer, '$class'})):getZP(Layer)),
            (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({Data, selection}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70574'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
linkIsometric(Data) ->
        try
        Width = (erlang:get({Data, '$class'})):n(Data, 3),
        Height = (erlang:get({Data, '$class'})):n(Data, 4),
        case (not ((Width > 0.0) andalso (Height > 0.0))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Diagonal = (string:equal("yes", (erlang:get({Data, '$class'})):p(Data, 5), true) orelse string:equal("true", (erlang:get({Data, '$class'})):p(Data, 5), true)),
        Neighbors = 'ArrayList':new(),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 1), allbinary_java:handout({Data, selection})),
        (erlang:get({Data, '$class'})):collect(Data, (erlang:get({Data, '$class'})):p(Data, 2), Neighbors),
        lists:foreach(fun(Source) ->
            try
            case (erlang:get({Source, '$class'})):isDestroyed(Source) of
                true ->
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Neighbor) ->
                try
                case ((Source =:= Neighbor) orelse (erlang:get({Neighbor, '$class'})):isDestroyed(Neighbor)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                X = erlang:abs(((fun(Target_N72527) -> (erlang:get({Target_N72527, '$class'})):'X'(Target_N72527) end)(erlang:get({Source, gdObject})) - (fun(Target_N72551) -> (erlang:get({Target_N72551, '$class'})):'X'(Target_N72551) end)(erlang:get({Neighbor, gdObject})))),
                Y = erlang:abs(((fun(Target_N72629) -> (erlang:get({Target_N72629, '$class'})):'Y'(Target_N72629) end)(erlang:get({Source, gdObject})) - (fun(Target_N72653) -> (erlang:get({Target_N72653, '$class'})):'Y'(Target_N72653) end)(erlang:get({Neighbor, gdObject})))),
                case ('GDLinkedGrid':inCell((X - (Width * 0.5)), (Y - (Height * 0.5)), Width, Height) orelse ((Diagonal andalso (('GDLinkedGrid':inCell((X - Width), Y, Width, Height) orelse 'GDLinkedGrid':inCell(X, (Y - Height), Width, Height)))))) of
                    true ->
                    'GDInstruction':link(Source, Neighbor);
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Neighbors))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({Data, selection}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

inCell(X, Y, Width, Height) when is_number(X), is_number(Y), is_number(Width), is_number(Height) ->
        (((erlang:abs(X) / Width) + (erlang:abs(Y) / Height)) < 0.5).

