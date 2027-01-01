% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.Random
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject

-module('GDDungeonGenerator').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'CORRIDOR'}, (-1)),
    allbinary_java:rput({?MODULE, 'FLOOR'}, (-2)),
    erlang:put({?MODULE, 'MAX_CELLS'}, 65536),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'random_pGDDungeonGenerator', undefined),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, tiles, undefined),
    allbinary_java:rput({This,rooms}, 'ArrayList':new()),
    allbinary_java:init_field(This, steps, 0),
    allbinary_java:init_field(This, restarts, 0),
    ok.

'$fields'() -> ['random_pGDDungeonGenerator', width, height, tiles, rooms, steps, restarts].


new(Width, Height, Random) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, Random),
    This.

'$init'(This, Width, Height, Random) when is_integer(Width), is_integer(Height) ->
    init_fields(This),
        case (((Width < 3) orelse (Height < 3)) orelse (Width > allbinary_java:divide(erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'MAX_CELLS')), Height))) of
            true ->
            erlang:error({'IllegalArgumentException', "Invalid dungeon grid"});
            false -> ok
        end,
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        erlang:put({This, tiles}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        allbinary_java:rput({This, 'random_pGDDungeonGenerator'}, Random).

range(This, Min, Max) when is_integer(Min), is_integer(Max) ->
        (Min + (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):nextInt(Target_N66395, erlang:max(1, ((((Max - Min) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) end)(erlang:get({This, 'random_pGDDungeonGenerator'}))).

free(This, X, Y, W, H) when is_integer(X), is_integer(Y), is_integer(W), is_integer(H) ->
        try
        lists:foreach(fun(Row) ->
            lists:foreach(fun(Col) ->
                case (array:get(((((Row * erlang:get({This, width})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, tiles})) =/= 0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end, allbinary_java:seq((((X - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((X + W) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
        end, allbinary_java:seq((((Y - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + H) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

rooms(This, Count, MinW, MaxW, MinH, MaxH, Attempts, Thickness, Loop, Extra) when is_integer(Count), is_integer(MinW), is_integer(MaxW), is_integer(MinH), is_integer(MaxH), is_integer(Attempts), is_integer(Thickness), is_boolean(Loop), is_integer(Extra) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66930'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66930'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66930', attempt}]] end,
        try
        try
        case ((MinW > (((erlang:get({This, width}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) orelse (MinH > (((erlang:get({This, height}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66930', attempt}, 0),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66930', attempt}) < Attempts) andalso ((fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):size(Target_N67874) end)(erlang:get({This, rooms})) < Count)) of true ->
            try
            W = (erlang:get({This, '$class'})):range(This, erlang:max(1, MinW), erlang:min((((erlang:get({This, width}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), MaxW)),
            H = (erlang:get({This, '$class'})):range(This, erlang:max(1, MinH), erlang:min((((erlang:get({This, height}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), MaxH)),
            X = (erlang:get({This, '$class'})):range(This, 1, ((((erlang:get({This, width}) - W) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Y = (erlang:get({This, '$class'})):range(This, 1, ((((erlang:get({This, height}) - H) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (not (erlang:get({This, '$class'})):free(This, X, Y, W, H)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):add(Target_N67505, array:from_list([X, Y, W, H])) end)(erlang:get({This, rooms})),
            lists:foreach(fun(Row) ->
                lists:foreach(fun(Col) ->
                    OutWriterOld_N67600 = erlang:get({This, tiles}),
            erlang:put({This, tiles}, array:set(((((Row * erlang:get({This, width})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (fun(Target_N67656) -> (erlang:get({Target_N67656, '$class'})):size(Target_N67656) end)(erlang:get({This, rooms})), erlang:get({This, tiles}))), allbinary_java:publish_array_update(OutWriterOld_N67600, erlang:get({This, tiles}), {This, tiles})
                end, allbinary_java:seq(X, (((X + W) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1))
            end, allbinary_java:seq(Y, (((Y + H) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1))
            catch throw:'$continue' -> ok end,
            erlang:put({local, ?MODULE, 'N66930', attempt}, ((erlang:get({local, ?MODULE, 'N66930', attempt}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        Size = (fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):size(Target_N67964) end)(erlang:get({This, rooms})),
        case (Size < 2) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            (erlang:get({This, '$class'})):join(This, (((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), I, Thickness)
        end, allbinary_java:seq(1, Size - 1)),
        case (Loop andalso (Size > 2)) of
            true ->
            (erlang:get({This, '$class'})):join(This, (((Size - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, Thickness);
            false -> ok
        end,
        lists:foreach(fun(I) ->
            Start = (fun(Target_N68265) -> (erlang:get({Target_N68265, '$class'})):nextInt(Target_N68265, Size) end)(erlang:get({This, 'random_pGDDungeonGenerator'})),
            (erlang:get({This, '$class'})):join(This, Start, (((((Start + (erlang:get({This, '$class'})):range(This, 1, (((Size - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Size), Thickness)
        end, allbinary_java:seq(0, Extra - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66930'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

join(This, From, To, Thickness) when is_integer(From), is_integer(To), is_integer(Thickness) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68665'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68665'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68665', a}, {local, ?MODULE, 'N68665', b}, {local, ?MODULE, 'N68665', x}, {local, ?MODULE, 'N68665', y}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N68665', a}, (fun(Target_N68691) -> (erlang:get({Target_N68691, '$class'})):get(Target_N68691, From) end)(erlang:get({This, rooms}))),
        erlang:put({local, ?MODULE, 'N68665', b}, (fun(Target_N68756) -> (erlang:get({Target_N68756, '$class'})):get(Target_N68756, To) end)(erlang:get({This, rooms}))),
        erlang:put({local, ?MODULE, 'N68665', x}, (((array:get(0, erlang:get({local, ?MODULE, 'N68665', a})) + (array:get(2, erlang:get({local, ?MODULE, 'N68665', a})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        erlang:put({local, ?MODULE, 'N68665', y}, (((array:get(1, erlang:get({local, ?MODULE, 'N68665', a})) + (array:get(3, erlang:get({local, ?MODULE, 'N68665', a})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        TargetX = (((array:get(0, erlang:get({local, ?MODULE, 'N68665', b})) + (array:get(2, erlang:get({local, ?MODULE, 'N68665', b})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        TargetY = (((array:get(1, erlang:get({local, ?MODULE, 'N68665', b})) + (array:get(3, erlang:get({local, ?MODULE, 'N68665', b})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Horizontal = (fun(Target_N69111) -> (erlang:get({Target_N69111, '$class'})):nextBoolean(Target_N69111) end)(erlang:get({This, 'random_pGDDungeonGenerator'})),
        Size = erlang:max(1, erlang:min(Thickness, erlang:min(erlang:get({This, width}), erlang:get({This, height})))),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N68665', x}) =/= TargetX) orelse (erlang:get({local, ?MODULE, 'N68665', y}) =/= TargetY)) of true ->
            case ((erlang:get({local, ?MODULE, 'N68665', x}) =/= TargetX) andalso ((Horizontal orelse (erlang:get({local, ?MODULE, 'N68665', y}) =:= TargetY)))) of
                true ->
                erlang:put({local, ?MODULE, 'N68665', x}, (((erlang:get({local, ?MODULE, 'N68665', x}) + case (erlang:get({local, ?MODULE, 'N68665', x}) < TargetX) of true -> 1; false -> (-1) end) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false ->
                erlang:put({local, ?MODULE, 'N68665', y}, (((erlang:get({local, ?MODULE, 'N68665', y}) + case (erlang:get({local, ?MODULE, 'N68665', y}) < TargetY) of true -> 1; false -> (-1) end) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end,
            lists:foreach(fun(Row) ->
                lists:foreach(fun(Col) ->
                    Cell = ((((Row * erlang:get({This, width})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    case (array:get(Cell, erlang:get({This, tiles})) =:= 0) of
                        true ->
                        OutWriterOld_N69589 = erlang:get({This, tiles}),
            erlang:put({This, tiles}, array:set(Cell, erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'CORRIDOR')), erlang:get({This, tiles}))), allbinary_java:publish_array_update(OutWriterOld_N69589, erlang:get({This, tiles}), {This, tiles});
                        false -> ok
                    end
                end, allbinary_java:seq(erlang:max(1, (((erlang:get({local, ?MODULE, 'N68665', x}) - (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, width}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({local, ?MODULE, 'N68665', x}) + (((((Size + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1))
            end, allbinary_java:seq(erlang:max(1, (((erlang:get({local, ?MODULE, 'N68665', y}) - (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, height}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((erlang:get({local, ?MODULE, 'N68665', y}) + (((((Size + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1)),
            erlang:put({This, steps}, ((erlang:get({This, steps}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68665'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

cave(This, Fraction, Brush, Border) when is_number(Fraction), is_integer(Brush), is_integer(Border) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70165'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70165'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70165', frontier}, {local, ?MODULE, 'N70165', queued}, {local, ?MODULE, 'N70165', head}, {local, ?MODULE, 'N70165', active}, {local, ?MODULE, 'N70165', carved}, {local, ?MODULE, 'N70165', retraced}, {local, ?MODULE, 'N70165', next}, {local, ?MODULE, 'N70165', next}]] end,
        try
        try
        Margin = erlang:max(1, Border),
        case (Margin > allbinary_java:divide(((erlang:min(erlang:get({This, width}), erlang:get({This, height})) - 1)), 2)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Target = erlang:min((((((erlang:get({This, width}) - (2 * Margin))) * ((erlang:get({This, height}) - (2 * Margin)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:round((erlang:min(1, Fraction) * array:size(erlang:get({This, tiles})))))),
        erlang:put({local, ?MODULE, 'N70165', frontier}, array:new(array:size(erlang:get({This, tiles})), {default, 0})),
        erlang:put({local, ?MODULE, 'N70165', queued}, array:new(array:size(erlang:get({This, tiles})), {default, false})),
        Center = (((((erlang:get({This, height}) div 2) * erlang:get({This, width})) + (erlang:get({This, width}) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({local, ?MODULE, 'N70165', head}, Center),
        erlang:put({local, ?MODULE, 'N70165', frontier}, array:set(0, erlang:get({local, ?MODULE, 'N70165', head}), erlang:get({local, ?MODULE, 'N70165', frontier}))),
        erlang:put({local, ?MODULE, 'N70165', queued}, array:set(erlang:get({local, ?MODULE, 'N70165', head}), true, erlang:get({local, ?MODULE, 'N70165', queued}))),
        erlang:put({local, ?MODULE, 'N70165', active}, 1),
        erlang:put({local, ?MODULE, 'N70165', carved}, 0),
        erlang:put({local, ?MODULE, 'N70165', retraced}, 0),
        Directions = array:from_list([1, (-1), erlang:get({This, width}), (((-erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)]),
        Size = erlang:max(1, erlang:min(Brush, erlang:min(erlang:get({This, width}), erlang:get({This, height})))),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N70165', carved}) < Target) andalso (erlang:get({local, ?MODULE, 'N70165', active}) > 0)) of true ->
            try
            case (erlang:get({local, ?MODULE, 'N70165', retraced}) >= (((Size * 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
                true ->
                Index = (fun(Target_N71208) -> (erlang:get({Target_N71208, '$class'})):nextInt(Target_N71208, erlang:get({local, ?MODULE, 'N70165', active})) end)(erlang:get({This, 'random_pGDDungeonGenerator'})),
                erlang:put({local, ?MODULE, 'N70165', head}, array:get(Index, erlang:get({local, ?MODULE, 'N70165', frontier}))),
                erlang:put({local, ?MODULE, 'N70165', frontier}, array:set(Index, array:get(begin erlang:put({local, ?MODULE, 'N70165', active}, ((erlang:get({local, ?MODULE, 'N70165', active}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:get({local, ?MODULE, 'N70165', active}) end, erlang:get({local, ?MODULE, 'N70165', frontier})), erlang:get({local, ?MODULE, 'N70165', frontier}))),
                case (array:get(erlang:get({local, ?MODULE, 'N70165', head}), erlang:get({This, tiles})) =/= 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({This, restarts}, ((erlang:get({This, restarts}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            Previous = erlang:get({local, ?MODULE, 'N70165', carved}),
            X = (erlang:get({local, ?MODULE, 'N70165', head}) rem erlang:get({This, width})),
            Y = (((erlang:get({local, ?MODULE, 'N70165', head}) div erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            lists:foreach(fun(Row) ->
                lists:foreach(fun(Col) ->
                    try
                    Cell = ((((Row * erlang:get({This, width})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    case (array:get(Cell, erlang:get({This, tiles})) =/= 0) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    OutWriterOld_N71692 = erlang:get({This, tiles}),
            erlang:put({This, tiles}, array:set(Cell, erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'FLOOR')), erlang:get({This, tiles}))), allbinary_java:publish_array_update(OutWriterOld_N71692, erlang:get({This, tiles}), {This, tiles}),
                    erlang:put({local, ?MODULE, 'N70165', carved}, ((erlang:get({local, ?MODULE, 'N70165', carved}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    lists:foreach(fun(Delta) ->
                        erlang:put({local, ?MODULE, 'N70165', next}, (((Cell + Delta) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        Nx = (erlang:get({local, ?MODULE, 'N70165', next}) rem erlang:get({This, width})),
                        Ny = (((erlang:get({local, ?MODULE, 'N70165', next}) div erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        case ((((((not array:get(erlang:get({local, ?MODULE, 'N70165', next}), erlang:get({local, ?MODULE, 'N70165', queued}))) andalso (array:get(erlang:get({local, ?MODULE, 'N70165', next}), erlang:get({This, tiles})) =:= 0)) andalso (Nx >= Margin)) andalso (Nx < (((erlang:get({This, width}) - Margin) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (Ny >= Margin)) andalso (Ny < (((erlang:get({This, height}) - Margin) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                            true ->
                            erlang:put({local, ?MODULE, 'N70165', frontier}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N70165', active}), erlang:put({local, ?MODULE, 'N70165', active}, ((erlang:get({local, ?MODULE, 'N70165', active}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N70165', next}), erlang:get({local, ?MODULE, 'N70165', frontier}))),
                            erlang:put({local, ?MODULE, 'N70165', queued}, array:set(erlang:get({local, ?MODULE, 'N70165', next}), true, erlang:get({local, ?MODULE, 'N70165', queued})));
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(Directions))
                    catch throw:'$continue' -> ok end
                end, allbinary_java:seq(erlang:max(Margin, (((X - (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, width}) - Margin) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((X + (((((Size + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1))
            end, allbinary_java:seq(erlang:max(Margin, (((Y - (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, height}) - Margin) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (((((Size + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1)),
            erlang:put({This, steps}, ((erlang:get({This, steps}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N70165', retraced}, case (Previous =:= erlang:get({local, ?MODULE, 'N70165', carved})) of true -> (((erlang:get({local, ?MODULE, 'N70165', retraced}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> 0 end),
            erlang:put({local, ?MODULE, 'N70165', next}, (((erlang:get({local, ?MODULE, 'N70165', head}) + array:get((fun(Target_N72752) -> (erlang:get({Target_N72752, '$class'})):nextInt(Target_N72752, 4) end)(erlang:get({This, 'random_pGDDungeonGenerator'})), Directions)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (((((erlang:get({local, ?MODULE, 'N70165', next}) rem erlang:get({This, width})) < Margin) orelse ((erlang:get({local, ?MODULE, 'N70165', next}) rem erlang:get({This, width})) >= (((erlang:get({This, width}) - Margin) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) orelse ((((erlang:get({local, ?MODULE, 'N70165', next}) div erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < Margin)) orelse ((((erlang:get({local, ?MODULE, 'N70165', next}) div erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= (((erlang:get({This, height}) - Margin) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                true ->
                erlang:put({local, ?MODULE, 'N70165', head}, Center),
                erlang:put({This, restarts}, ((erlang:get({This, restarts}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false ->
                erlang:put({local, ?MODULE, 'N70165', head}, erlang:get({local, ?MODULE, 'N70165', next}))
            end
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)()
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70165'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

neighbors(This, Cell) when is_integer(Cell) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73206'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73206'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73206', count}]] end,
        try
        erlang:put({local, ?MODULE, 'N73206', count}, 0),
        lists:foreach(fun(Dy) ->
            lists:foreach(fun(Dx) ->
                try
                X = ((((Cell rem erlang:get({This, width})) + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Y = ((((Cell div erlang:get({This, width})) + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                case (((((((Dx =:= 0) andalso (Dy =:= 0))) orelse (X < 0)) orelse (Y < 0)) orelse (X >= erlang:get({This, width}))) orelse (Y >= erlang:get({This, height}))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Adjacent = array:get(((((Y * erlang:get({This, width})) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, tiles})),
                case (Adjacent =/= 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73206', count}, ((erlang:get({local, ?MODULE, 'N73206', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq((-1), 1))
        end, allbinary_java:seq((-1), 1)),
        erlang:get({local, ?MODULE, 'N73206', count})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73206'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

entrance(This, Cell) when is_integer(Cell) ->
        ((array:get(Cell, erlang:get({This, tiles})) =:= erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'CORRIDOR'))) andalso (((((array:get((((Cell - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, tiles})) > 0) orelse (array:get((((Cell + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, tiles})) > 0)) orelse (array:get((((Cell - erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, tiles})) > 0)) orelse (array:get((((Cell + erlang:get({This, width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, tiles})) > 0)))).

enabled(Value) when (is_list(Value) orelse Value =:= undefined) ->
        ((string:equal("yes", Value, true) orelse string:equal("true", Value, true)) orelse ("1" =:= Value)).

% throws Exception
generate(Call, Cave, Objects, Images) when is_boolean(Cave) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74289'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74289'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N74289', bounds}, {local, ?MODULE, 'N74289', name}]] end,
        try
        try
        Tile = trunc((erlang:get({Call, '$class'})):n(Call, 1)),
        Width = trunc((erlang:get({Call, '$class'})):n(Call, 2)),
        Height = trunc((erlang:get({Call, '$class'})):n(Call, 3)),
        case (((((Tile =< 0) orelse (Width < 3)) orelse (Height < 3)) orelse (Width > allbinary_java:divide(erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'MAX_CELLS')), Height))) orelse (Tile > allbinary_java:divide('Integer':'MAX_VALUE'(), erlang:max(Width, Height)))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Map = 'GDDungeonGenerator':new(Width, Height, allbinary_java:handout({erlang:get({Call, state}), instanceRandom})),
        Layer = 'GDInstructionOperands':unquote((erlang:get({Call, '$class'})):p(Call, case Cave of true -> 6; false -> 8 end)),
        Clear = 'GDDungeonGenerator':enabled((erlang:get({Call, '$class'})):p(Call, case Cave of true -> 11; false -> 19 end)),
        Floor = (erlang:get({Call, '$class'})):p(Call, 5),
        Wall = (erlang:get({Call, '$class'})):p(Call, case Cave of true -> 12; false -> 20 end),
        case ((not (erlang:get({Objects, '$class'})):containsKey(Objects, Floor)) orelse (((not Cave) andalso (not (erlang:get({Objects, '$class'})):containsKey(Objects, (erlang:get({Call, '$class'})):p(Call, 6)))))) of
            true ->
            throw({'$return', begin ReleaseValue_N75194 = false, allbinary_java:release(Map), ReleaseValue_N75194 end});
            false -> ok
        end,
        case Cave of
            true ->
            (erlang:get({Map, '$class'})):cave(Map, (erlang:get({Call, '$class'})):n(Call, 8), trunc((erlang:get({Call, '$class'})):n(Call, 9)), trunc((erlang:get({Call, '$class'})):n(Call, 10)));
            false ->
            (erlang:get({Map, '$class'})):rooms(Map, trunc((erlang:get({Call, '$class'})):n(Call, 7)), trunc((erlang:get({Call, '$class'})):n(Call, 9)), trunc((erlang:get({Call, '$class'})):n(Call, 10)), trunc((erlang:get({Call, '$class'})):n(Call, 11)), trunc((erlang:get({Call, '$class'})):n(Call, 12)), trunc((erlang:get({Call, '$class'})):n(Call, 15)), trunc((erlang:get({Call, '$class'})):n(Call, 17)), 'GDDungeonGenerator':enabled((erlang:get({Call, '$class'})):p(Call, 16)), trunc((erlang:get({Call, '$class'})):n(Call, 18)))
        end,
        (fun(Target_N75655) -> (erlang:get({Target_N75655, '$class'})):set(Target_N75655, allbinary_java:handout({Call, scene}), "__DungeonGenerator.StepsTaken", erlang:get({Map, steps})) end)(erlang:get({Call, variables})),
        (fun(Target_N75722) -> (erlang:get({Target_N75722, '$class'})):set(Target_N75722, allbinary_java:handout({Call, scene}), "__DungeonGenerator.WalkerRestarts", erlang:get({Map, restarts})) end)(erlang:get({Call, variables})),
        State = erlang:get({Call, state}),
        case (fun(Target_N75839) -> (erlang:get({Target_N75839, '$class'})):add(Target_N75839, Layer) end)(erlang:get({State, dungeonLayers})) of
            true ->
            (erlang:get({State, '$class'})):centerWorldView(State, Layer, allbinary_java:divide((((((Width * Tile) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - (fun(Target_N75939) -> (erlang:get({Target_N75939, '$class'})):'SceneWindowWidth'(Target_N75939) end)(erlang:get({Call, util})))), 2), allbinary_java:divide((((((Height * Tile) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - (fun(Target_N76002) -> (erlang:get({Target_N76002, '$class'})):'SceneWindowHeight'(Target_N76002) end)(erlang:get({Call, util})))), 2)),
            Preview = (erlang:get({Call, '$class'})):numericVariable(Call, allbinary_java:handout({Call, scene}), "ZoomTarget"),
            case (Preview > 0.0) of
                true ->
                (erlang:get({State, '$class'})):setCameraZoom(State, Layer, Preview);
                false -> ok
            end;
            false -> ok
        end,
        lists:foreach(fun(I) ->
            allbinary_java:took({local, ?MODULE, 'N74289', bounds}, (fun(Target_N76201) -> (erlang:get({Target_N76201, '$class'})):get(Target_N76201, I) end)(erlang:get({Map, rooms}))),
            Room = 'GDDungeonGenerator':place(State, (erlang:get({Objects, '$class'})):get(Objects, Floor), (erlang:get({Images, '$class'})):get(Images, Floor), Layer, (((Tile * array:get(0, erlang:get({local, ?MODULE, 'N74289', bounds}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Tile * array:get(1, erlang:get({local, ?MODULE, 'N74289', bounds}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Tile * array:get(2, erlang:get({local, ?MODULE, 'N74289', bounds}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Tile * array:get(3, erlang:get({local, ?MODULE, 'N74289', bounds}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (fun(Target_N76495) -> (erlang:get({Target_N76495, '$class'})):set(Target_N76495, allbinary_java:handout({Room, gdObject}), "__DungeonGenerator.RoomID", (((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({State, variables})),
            (fun(Target_N76563) -> (erlang:get({Target_N76563, '$class'})):set(Target_N76563, allbinary_java:handout({Room, gdObject}), "__DungeonGenerator.RoomWidth", array:get(2, erlang:get({local, ?MODULE, 'N74289', bounds}))) end)(erlang:get({State, variables})),
            (fun(Target_N76630) -> (erlang:get({Target_N76630, '$class'})):set(Target_N76630, allbinary_java:handout({Room, gdObject}), "__DungeonGenerator.RoomHeight", array:get(3, erlang:get({local, ?MODULE, 'N74289', bounds}))) end)(erlang:get({State, variables})),
            (fun(Target_N76697) -> (erlang:get({Target_N76697, '$class'})):set(Target_N76697, allbinary_java:handout({Room, gdObject}), "__DungeonGenerator.Visited", true) end)(erlang:get({State, variables}))
        end, allbinary_java:seq(0, (fun(Target_N76763) -> (erlang:get({Target_N76763, '$class'})):size(Target_N76763) end)(erlang:get({Map, rooms})) - 1)),
        lists:foreach(fun(Cell) ->
            try
            Kind = array:get(Cell, erlang:get({Map, tiles})),
            case (Kind > 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N74289', name}, undefined),
            case (Kind =:= erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'FLOOR'))) of
                true ->
                erlang:put({local, ?MODULE, 'N74289', name}, Floor);
                false ->
                case (Kind =:= erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'CORRIDOR'))) of
                true ->
                erlang:put({local, ?MODULE, 'N74289', name}, (erlang:get({Call, '$class'})):p(Call, 6));
                false ->
                case ((erlang:get({Objects, '$class'})):containsKey(Objects, Wall) andalso ((erlang:get({Map, '$class'})):neighbors(Map, Cell) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N74289', name}, Wall);
                false ->
                case ((not Clear) andalso (erlang:get({Objects, '$class'})):containsKey(Objects, (erlang:get({Call, '$class'})):p(Call, 4))) of
                true ->
                erlang:put({local, ?MODULE, 'N74289', name}, (erlang:get({Call, '$class'})):p(Call, 4));
                false ->
                throw('$continue')
            end
            end
            end
            end,
            Item = 'GDDungeonGenerator':place(State, (erlang:get({Objects, '$class'})):get(Objects, erlang:get({local, ?MODULE, 'N74289', name})), (erlang:get({Images, '$class'})):get(Images, erlang:get({local, ?MODULE, 'N74289', name})), Layer, (((Tile * ((Cell rem Width))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Tile * ((Cell div Width))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Tile, Tile),
            case (Kind =:= erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'CORRIDOR'))) of
                true ->
                (fun(Target_N77752) -> (erlang:get({Target_N77752, '$class'})):set(Target_N77752, allbinary_java:handout({Item, gdObject}), "__DungeonGenerator.IsRoomEntrance", case (erlang:get({Map, '$class'})):entrance(Map, Cell) of true -> 1; false -> 0 end) end)(erlang:get({State, variables}));
                false ->
                case ((Kind =:= erlang:get(allbinary_java:static_key('GDDungeonGenerator', 'FLOOR'))) andalso 'GDDungeonGenerator':enabled((erlang:get({Call, '$class'})):p(Call, 13))) of
                true ->
                (fun(Target_N77666) -> (erlang:get({Target_N77666, '$class'})):set(Target_N77666, allbinary_java:handout({Item, gdObject}), "__DungeonGenerator.Neighbors", (erlang:get({Map, '$class'})):neighbors(Map, Cell)) end)(erlang:get({State, variables}));
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(erlang:get({Map, tiles})) - 1))
        , allbinary_java:release(Map),
        begin ReleaseValue_N77924 = true, allbinary_java:release(Map), ReleaseValue_N77924 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74289'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
place(State, Factory, Image, Layer, X, Y, Width, Height) when (is_list(Image) orelse Image =:= undefined), (is_list(Layer) orelse Layer =:= undefined), is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        Item = (erlang:get({Factory, '$class'})):createSized(Factory, State, X, Y, Layer, Width, Height, case (Image =:= "") of true -> allbinary_java:handout(allbinary_java:static_key('GDObject', 'NO_SHARED_FRAME')); false -> (erlang:get({State, '$class'})):worldImage(State, Image) end),
        (erlang:get({Item, '$class'})):setTextGeometry(Item, Width, Height),
        allbinary_java:took({Item, viewZoom}, (erlang:get({State, '$class'})):cameraZoom(State, Layer)),
        allbinary_java:took({Item, viewOriginX}, (erlang:get({State, '$class'})):cameraLeft(State, Layer)),
        allbinary_java:took({Item, viewOriginY}, (erlang:get({State, '$class'})):cameraTop(State, Layer)),
        Item.

