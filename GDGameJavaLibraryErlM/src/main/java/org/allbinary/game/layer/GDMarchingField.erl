% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics

-module('GDMarchingField').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDMarchingField':new(0, 0, 1, 1)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'cellWidth_pGDMarchingField', 0.0),
    allbinary_java:init_field(This, 'cellHeight_pGDMarchingField', 0.0),
    erlang:put({This,'threshold_pGDMarchingField'}, 1.0),
    allbinary_java:init_field(This, 'outside_pGDMarchingField', false),
    allbinary_java:init_field(This, 'interpolated_pGDMarchingField', false),
    erlang:put({This,'territoryBorder_pGDMarchingField'}, 19.0),
    allbinary_java:init_field(This, 'values_pGDMarchingField', undefined),
    allbinary_java:init_field(This, 'width_pGDMarchingField', 0),
    allbinary_java:init_field(This, 'height_pGDMarchingField', 0),
    erlang:put({This,'runs_pGDMarchingField'}, array:new(0, {default, 0})),
    erlang:put({This,'bounds_pGDMarchingField'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'dirty_pGDMarchingField', false),
    allbinary_java:init_field(This, 'hitboxesDirty_pGDMarchingField', false),
    erlang:put({This,'pixels_pGDMarchingField'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'fill_pGDMarchingField', 0),
    allbinary_java:init_field(This, 'firstRow_pGDMarchingField', 0),
    allbinary_java:init_field(This, 'lastRow_pGDMarchingField', 0),
    erlang:put({This,'floodQueue_pGDMarchingField'}, array:new(0, {default, 0})),
    ok.

'$fields'() -> ['cellWidth_pGDMarchingField', 'cellHeight_pGDMarchingField', 'threshold_pGDMarchingField', 'outside_pGDMarchingField', 'interpolated_pGDMarchingField', 'territoryBorder_pGDMarchingField', 'values_pGDMarchingField', 'width_pGDMarchingField', 'height_pGDMarchingField', 'runs_pGDMarchingField', 'bounds_pGDMarchingField', 'dirty_pGDMarchingField', 'hitboxesDirty_pGDMarchingField', 'pixels_pGDMarchingField', 'fill_pGDMarchingField', 'firstRow_pGDMarchingField', 'lastRow_pGDMarchingField', 'floodQueue_pGDMarchingField'].


setFill(This, Red, Green, Blue, Alpha) when is_integer(Red), is_integer(Green), is_integer(Blue), is_integer(Alpha) ->
        erlang:put({This, 'fill_pGDMarchingField'}, (((((((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((((Red bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor ((((Green bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor Blue)),
        erlang:put({This, 'pixels_pGDMarchingField'}, array:new((((erlang:get({This, 'width_pGDMarchingField'}) * erlang:get({This, 'height_pGDMarchingField'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({This, 'dirty_pGDMarchingField'}, true).

fillOpacity(This) ->
        (((erlang:get({This, 'fill_pGDMarchingField'})) band 16#FFFFFFFF) bsr (24)).

setFillColor(This, Color) when is_integer(Color) ->
        Next = (((erlang:get({This, 'fill_pGDMarchingField'}) band 16#ff000000)) bor ((Color band 16#ffffff))),
        case ((erlang:get({This, 'fill_pGDMarchingField'}) =/= Next) andalso (This =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY')))) of
            true ->
            erlang:put({This, 'fill_pGDMarchingField'}, Next),
            erlang:put({This, 'dirty_pGDMarchingField'}, true);
            false -> ok
        end.

setFillOpacity(This, Opacity) when is_integer(Opacity) ->
        Next = (((erlang:get({This, 'fill_pGDMarchingField'}) band 16#ffffff)) bor ((erlang:max(0, erlang:min(255, Opacity)) bsl 24))),
        case ((erlang:get({This, 'fill_pGDMarchingField'}) =/= Next) andalso (This =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY')))) of
            true ->
            erlang:put({This, 'fill_pGDMarchingField'}, Next),
            erlang:put({This, 'dirty_pGDMarchingField'}, true);
            false -> ok
        end.

threshold(This) ->
        erlang:get({This, 'threshold_pGDMarchingField'}).

cellWidth(This) ->
        erlang:get({This, 'cellWidth_pGDMarchingField'}).

cellHeight(This) ->
        erlang:get({This, 'cellHeight_pGDMarchingField'}).

fillOutside(This) ->
        erlang:get({This, 'outside_pGDMarchingField'}).

setInterpolated(This, Value) when is_boolean(Value) ->
        erlang:put({This, 'interpolated_pGDMarchingField'}, Value).

setThreshold(This, Threshold) when is_number(Threshold) ->
        case ((This =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) andalso (erlang:get({This, 'threshold_pGDMarchingField'}) /= Threshold)) of
            true ->
            erlang:put({This, 'threshold_pGDMarchingField'}, Threshold),
            erlang:put({This, 'dirty_pGDMarchingField'}, true),
            erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true);
            false -> ok
        end.

setFillOutside(This, Value) when is_boolean(Value) ->
        case ((This =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) andalso (erlang:get({This, 'outside_pGDMarchingField'}) =/= Value)) of
            true ->
            erlang:put({This, 'outside_pGDMarchingField'}, Value),
            erlang:put({This, 'dirty_pGDMarchingField'}, true);
            false -> ok
        end.

setCellSize(This, Width, Height) when is_number(Width), is_number(Height) ->
        try
        case (((((This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) orelse (Width < 1.0)) orelse (Height < 1.0)) orelse 'Double':isNaN(Width)) orelse 'Double':isNaN(Height)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((Width /= erlang:get({This, 'cellWidth_pGDMarchingField'})) orelse (Height /= erlang:get({This, 'cellHeight_pGDMarchingField'}))) of
            true ->
            erlang:put({This, 'cellWidth_pGDMarchingField'}, Width),
            erlang:put({This, 'cellHeight_pGDMarchingField'}, Height),
            case erlang:get({This, 'interpolated_pGDMarchingField'}) of
                true ->
                (erlang:get({This, '$class'})):clear(This);
                false -> ok
            end,
            erlang:put({This, 'dirty_pGDMarchingField'}, true),
            erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

valueAt(This, X, Y) when is_number(X), is_number(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68132'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68132'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68132', weighted}, {local, ?MODULE, 'N68132', total}]] end,
        try
        try
        Column = trunc(erlang:floor((X / erlang:get({This, 'cellWidth_pGDMarchingField'})))),
        Row = trunc(erlang:floor((Y / erlang:get({This, 'cellHeight_pGDMarchingField'})))),
        case ((((Row < 0) orelse (Column < 0)) orelse (Row >= array:size(erlang:get({This, 'values_pGDMarchingField'})))) orelse (Column >= array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        case (not erlang:get({This, 'interpolated_pGDMarchingField'})) of
            true ->
            throw({'$return', array:get(Column, array:get(Row, erlang:get({This, 'values_pGDMarchingField'})))});
            false -> ok
        end,
        case (((((Row + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= (erlang:get({This, '$class'})):rows(This)) orelse ((((Column + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= (erlang:get({This, '$class'})):columns(This))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        GridX = (X / erlang:get({This, 'cellWidth_pGDMarchingField'})),
        GridY = (Y / erlang:get({This, 'cellHeight_pGDMarchingField'})),
        erlang:put({local, ?MODULE, 'N68132', weighted}, 0.0),
        erlang:put({local, ?MODULE, 'N68132', total}, 0.0),
        lists:foreach(fun(V) ->
            lists:foreach(fun(U) ->
                Distance = allbinary_java:math_hypot((float(U) - GridX), (float(V) - GridY)),
                case (Distance == 0.0) of
                    true ->
                    throw({'$return', array:get(U, array:get(V, erlang:get({This, 'values_pGDMarchingField'})))});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68132', weighted}, (erlang:get({local, ?MODULE, 'N68132', weighted}) + (array:get(U, array:get(V, erlang:get({This, 'values_pGDMarchingField'}))) / Distance))),
                erlang:put({local, ?MODULE, 'N68132', total}, (erlang:get({local, ?MODULE, 'N68132', total}) + (1.0 / Distance)))
            end, allbinary_java:seq(Column, (((Column + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
        end, allbinary_java:seq(Row, (((Row + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        (erlang:get({local, ?MODULE, 'N68132', weighted}) / erlang:get({local, ?MODULE, 'N68132', total}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68132'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

contains(This, X, Y) when is_number(X), is_number(Y) ->
        try
        case (erlang:get({This, 'interpolated_pGDMarchingField'}) andalso erlang:get({This, 'outside_pGDMarchingField'})) of
            true ->
            throw({'$return', ((erlang:get({This, '$class'})):valueAt(This, X, Y) < erlang:get({This, 'threshold_pGDMarchingField'}))});
            false -> ok
        end,
        ((erlang:get({This, '$class'})):valueAt(This, X, Y) > erlang:get({This, 'threshold_pGDMarchingField'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

initializeTerritory(This, Border) when is_number(Border) ->
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'territoryBorder_pGDMarchingField'}, Border),
        (erlang:get({This, '$class'})):clear(This),
        (erlang:get({This, '$class'})):stroke(This, 0, 0, erlang:get({This, 'width_pGDMarchingField'}), 0, Border, 1.5, false),
        (erlang:get({This, '$class'})):stroke(This, erlang:get({This, 'width_pGDMarchingField'}), 0, erlang:get({This, 'width_pGDMarchingField'}), erlang:get({This, 'height_pGDMarchingField'}), Border, 1.5, false),
        (erlang:get({This, '$class'})):stroke(This, erlang:get({This, 'width_pGDMarchingField'}), erlang:get({This, 'height_pGDMarchingField'}), 0, erlang:get({This, 'height_pGDMarchingField'}), Border, 1.5, false),
        (erlang:get({This, '$class'})):stroke(This, 0, erlang:get({This, 'height_pGDMarchingField'}), 0, 0, Border, 1.5, false),
        (erlang:get({This, '$class'})):draw(This),
        (erlang:get({This, '$class'})):updateHitboxes(This)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

completion(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69903'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69903'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69903', count}]] end,
        try
        Start = (erlang:get({This, 'territoryBorder_pGDMarchingField'}) * 1.5),
        StrideX = (((float(erlang:get({This, 'width_pGDMarchingField'})) - (2.0 * Start))) / 9.0),
        StrideY = (((float(erlang:get({This, 'height_pGDMarchingField'})) - (2.0 * Start))) / 9.0),
        erlang:put({local, ?MODULE, 'N69903', count}, 0),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                case ((erlang:get({This, '$class'})):valueAt(This, (Start + (float(X) * StrideX)), (Start + (float(Y) * StrideY))) > 1.0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69903', count}, ((erlang:get({local, ?MODULE, 'N69903', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end
            end, allbinary_java:seq(0, 10 - 1))
        end, allbinary_java:seq(0, 10 - 1)),
        erlang:get({local, ?MODULE, 'N69903', count})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69903'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

visit(This, X, Y, Threshold, FillValue, Erase, Count) when is_integer(X), is_integer(Y), is_number(Threshold), is_number(FillValue), is_boolean(Erase), is_integer(Count) ->
        try
        case ((((X < 0) orelse (X >= (erlang:get({This, '$class'})):columns(This))) orelse (Y < 0)) orelse (Y >= (erlang:get({This, '$class'})):rows(This))) of
            true ->
            throw({'$return', Count});
            false -> ok
        end,
        Old = array:get(X, array:get(Y, erlang:get({This, 'values_pGDMarchingField'}))),
        case ((Old == FillValue) orelse (case Erase of true -> (Old =< Threshold); false -> (Old >= Threshold) end)) of
            true ->
            throw({'$return', Count});
            false -> ok
        end,
        OutWriterOld_N70782 = erlang:get({This, 'values_pGDMarchingField'}),
            erlang:put({This, 'values_pGDMarchingField'}, array:set(Y, allbinary_java:rc_set(X, FillValue, array:get(Y, erlang:get({This, 'values_pGDMarchingField'}))), erlang:get({This, 'values_pGDMarchingField'}))), allbinary_java:publish_array_update(OutWriterOld_N70782, erlang:get({This, 'values_pGDMarchingField'}), {This, 'values_pGDMarchingField'}), allbinary_java:publish_array_update(array:get(Y, OutWriterOld_N70782), array:get(Y, erlang:get({This, 'values_pGDMarchingField'})), {'$element', {This, 'values_pGDMarchingField'}, Y}),
        OutWriterOld_N70834 = erlang:get({This, 'floodQueue_pGDMarchingField'}),
            erlang:put({This, 'floodQueue_pGDMarchingField'}, array:set(Count, ((((Y * (erlang:get({This, '$class'})):columns(This)) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'floodQueue_pGDMarchingField'}))), allbinary_java:publish_array_update(OutWriterOld_N70834, erlang:get({This, 'floodQueue_pGDMarchingField'}), {This, 'floodQueue_pGDMarchingField'}),
        (((Count + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

flood(This, OriginX, OriginY, Limit, Thickness, CappingRatio, Erase) when is_number(OriginX), is_number(OriginY), is_number(Limit), is_number(Thickness), is_number(CappingRatio), is_boolean(Erase) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71062'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71062'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71062', count}, {local, ?MODULE, 'N71062', x}, {local, ?MODULE, 'N71062', y}, {local, ?MODULE, 'N71062', x}, {local, ?MODULE, 'N71062', y}]] end,
        try
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Columns = (erlang:get({This, '$class'})):columns(This),
        Rows = (erlang:get({This, '$class'})):rows(This),
        case (array:size(erlang:get({This, 'floodQueue_pGDMarchingField'})) < (((Rows * Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'floodQueue_pGDMarchingField'}, array:new((((Rows * Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        Radius = (Thickness / erlang:get({This, 'cellWidth_pGDMarchingField'})),
        FillValue = case Erase of true -> 0; false -> erlang:max(Limit, (((Radius * Radius) * 1024.0) * 1024.0)) end,
        erlang:put({local, ?MODULE, 'N71062', count}, (erlang:get({This, '$class'})):visit(This, trunc(erlang:round((OriginX / erlang:get({This, 'cellWidth_pGDMarchingField'})))), trunc(erlang:round((OriginY / erlang:get({This, 'cellHeight_pGDMarchingField'})))), Limit, FillValue, Erase, 0)),
        case (erlang:get({local, ?MODULE, 'N71062', count}) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N71062', x}, (array:get(I, erlang:get({This, 'floodQueue_pGDMarchingField'})) rem Columns)),
            erlang:put({local, ?MODULE, 'N71062', y}, (((array:get(I, erlang:get({This, 'floodQueue_pGDMarchingField'})) div Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N71062', count}, (erlang:get({This, '$class'})):visit(This, (((erlang:get({local, ?MODULE, 'N71062', x}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71062', y}), Limit, FillValue, Erase, erlang:get({local, ?MODULE, 'N71062', count}))),
            erlang:put({local, ?MODULE, 'N71062', count}, (erlang:get({This, '$class'})):visit(This, (((erlang:get({local, ?MODULE, 'N71062', x}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71062', y}), Limit, FillValue, Erase, erlang:get({local, ?MODULE, 'N71062', count}))),
            erlang:put({local, ?MODULE, 'N71062', count}, (erlang:get({This, '$class'})):visit(This, erlang:get({local, ?MODULE, 'N71062', x}), (((erlang:get({local, ?MODULE, 'N71062', y}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Limit, FillValue, Erase, erlang:get({local, ?MODULE, 'N71062', count}))),
            erlang:put({local, ?MODULE, 'N71062', count}, (erlang:get({This, '$class'})):visit(This, erlang:get({local, ?MODULE, 'N71062', x}), (((erlang:get({local, ?MODULE, 'N71062', y}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Limit, FillValue, Erase, erlang:get({local, ?MODULE, 'N71062', count})))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N71062', count}) - 1)),
        case ((CappingRatio > 0.0) andalso (Thickness > 0.0)) of
            true ->
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N71062', x}, (array:get(I, erlang:get({This, 'floodQueue_pGDMarchingField'})) rem Columns)),
                erlang:put({local, ?MODULE, 'N71062', y}, (((array:get(I, erlang:get({This, 'floodQueue_pGDMarchingField'})) div Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case ((((((erlang:get({local, ?MODULE, 'N71062', x}) > 0) andalso (array:get((((erlang:get({local, ?MODULE, 'N71062', x}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(erlang:get({local, ?MODULE, 'N71062', y}), erlang:get({This, 'values_pGDMarchingField'}))) /= FillValue))) orelse ((((((erlang:get({local, ?MODULE, 'N71062', x}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < Columns) andalso (array:get((((erlang:get({local, ?MODULE, 'N71062', x}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(erlang:get({local, ?MODULE, 'N71062', y}), erlang:get({This, 'values_pGDMarchingField'}))) /= FillValue)))) orelse (((erlang:get({local, ?MODULE, 'N71062', y}) > 0) andalso (array:get(erlang:get({local, ?MODULE, 'N71062', x}), array:get((((erlang:get({local, ?MODULE, 'N71062', y}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'values_pGDMarchingField'}))) /= FillValue)))) orelse ((((((erlang:get({local, ?MODULE, 'N71062', y}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < Rows) andalso (array:get(erlang:get({local, ?MODULE, 'N71062', x}), array:get((((erlang:get({local, ?MODULE, 'N71062', y}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'values_pGDMarchingField'}))) /= FillValue)))) of
                    true ->
                    (erlang:get({This, '$class'})):stroke(This, (float(erlang:get({local, ?MODULE, 'N71062', x})) * erlang:get({This, 'cellWidth_pGDMarchingField'})), (float(erlang:get({local, ?MODULE, 'N71062', y})) * erlang:get({This, 'cellHeight_pGDMarchingField'})), (float(erlang:get({local, ?MODULE, 'N71062', x})) * erlang:get({This, 'cellWidth_pGDMarchingField'})), (float(erlang:get({local, ?MODULE, 'N71062', y})) * erlang:get({This, 'cellHeight_pGDMarchingField'})), Thickness, CappingRatio, Erase),
                    OutWriterOld_N72933 = erlang:get({This, 'values_pGDMarchingField'}),
            erlang:put({This, 'values_pGDMarchingField'}, array:set(erlang:get({local, ?MODULE, 'N71062', y}), allbinary_java:rc_set(erlang:get({local, ?MODULE, 'N71062', x}), FillValue, array:get(erlang:get({local, ?MODULE, 'N71062', y}), erlang:get({This, 'values_pGDMarchingField'}))), erlang:get({This, 'values_pGDMarchingField'}))), allbinary_java:publish_array_update(OutWriterOld_N72933, erlang:get({This, 'values_pGDMarchingField'}), {This, 'values_pGDMarchingField'}), allbinary_java:publish_array_update(array:get(erlang:get({local, ?MODULE, 'N71062', y}), OutWriterOld_N72933), array:get(erlang:get({local, ?MODULE, 'N71062', y}), erlang:get({This, 'values_pGDMarchingField'})), {'$element', {This, 'values_pGDMarchingField'}, erlang:get({local, ?MODULE, 'N71062', y})});
                    false -> ok
                end
            end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N71062', count}) - 1));
            false -> ok
        end,
        erlang:put({This, 'dirty_pGDMarchingField'}, true),
        erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71062'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

width(This) ->
        erlang:get({This, 'width_pGDMarchingField'}).

height(This) ->
        erlang:get({This, 'height_pGDMarchingField'}).

columns(This) ->
        array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))).

rows(This) ->
        array:size(erlang:get({This, 'values_pGDMarchingField'})).

setGridValue(This, Column, Row, Value) when is_integer(Column), is_integer(Row), is_number(Value) ->
        try
        case (((((This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) orelse (Column < 0)) orelse (Row < 0)) orelse (Column >= (erlang:get({This, '$class'})):columns(This))) orelse (Row >= (erlang:get({This, '$class'})):rows(This))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:get(Column, array:get(Row, erlang:get({This, 'values_pGDMarchingField'}))) /= Value) of
            true ->
            OutWriterOld_N73641 = erlang:get({This, 'values_pGDMarchingField'}),
            erlang:put({This, 'values_pGDMarchingField'}, array:set(Row, allbinary_java:rc_set(Column, Value, array:get(Row, erlang:get({This, 'values_pGDMarchingField'}))), erlang:get({This, 'values_pGDMarchingField'}))), allbinary_java:publish_array_update(OutWriterOld_N73641, erlang:get({This, 'values_pGDMarchingField'}), {This, 'values_pGDMarchingField'}), allbinary_java:publish_array_update(array:get(Row, OutWriterOld_N73641), array:get(Row, erlang:get({This, 'values_pGDMarchingField'})), {'$element', {This, 'values_pGDMarchingField'}, Row}),
            erlang:put({This, 'dirty_pGDMarchingField'}, true),
            erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

transform(This, Coefficient, Offset) when is_number(Coefficient), is_number(Offset) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73821'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73821'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73821', row}]] end,
        try
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:for_each_row({This, 'values_pGDMarchingField'}, fun(Item_N73867) -> erlang:put({local, ?MODULE, 'N73821', row}, Item_N73867),
            lists:foreach(fun(X) ->
                OutWriterOld_N73886 = erlang:get({local, ?MODULE, 'N73821', row}),
            erlang:put({local, ?MODULE, 'N73821', row}, array:set(X, case (Coefficient == 0.0) of true -> Offset; false -> ((Coefficient * array:get(X, erlang:get({local, ?MODULE, 'N73821', row}))) + Offset) end, erlang:get({local, ?MODULE, 'N73821', row}))), allbinary_java:publish_array_update(OutWriterOld_N73886, erlang:get({local, ?MODULE, 'N73821', row}), {local, ?MODULE, 'N73821', row})
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N73821', row})) - 1)),
            erlang:get({local, ?MODULE, 'N73821', row})
        end),
        erlang:put({This, 'dirty_pGDMarchingField'}, true),
        erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73821'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

clamp(This, Minimum, Maximum) when is_number(Minimum), is_number(Maximum) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74214'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74214'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N74214', row}]] end,
        try
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:for_each_row({This, 'values_pGDMarchingField'}, fun(Item_N74260) -> erlang:put({local, ?MODULE, 'N74214', row}, Item_N74260),
            lists:foreach(fun(X) ->
                OutWriterOld_N74279 = erlang:get({local, ?MODULE, 'N74214', row}),
            erlang:put({local, ?MODULE, 'N74214', row}, array:set(X, erlang:max(Minimum, erlang:min(Maximum, array:get(X, erlang:get({local, ?MODULE, 'N74214', row})))), erlang:get({local, ?MODULE, 'N74214', row}))), allbinary_java:publish_array_update(OutWriterOld_N74279, erlang:get({local, ?MODULE, 'N74214', row}), {local, ?MODULE, 'N74214', row})
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N74214', row})) - 1)),
            erlang:get({local, ?MODULE, 'N74214', row})
        end),
        erlang:put({This, 'dirty_pGDMarchingField'}, true),
        erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74214'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

combine(Old, Value, Operation) when is_number(Old), is_number(Value), (is_list(Operation) orelse Operation =:= undefined) ->
        try
        begin
            Switch_N74614 = Operation,
            case lists:member(Switch_N74614, ["Addition"]) of true ->
                throw({'$return', (Old + Value)}); false ->
            case lists:member(Switch_N74614, ["Subtraction"]) of true ->
                throw({'$return', (Old - Value)}); false ->
            case lists:member(Switch_N74614, ["Multiplication"]) of true ->
                throw({'$return', (Old * Value)}); false ->
            case lists:member(Switch_N74614, ["Minimum"]) of true ->
                throw({'$return', erlang:min(Old, Value)}); false ->
            begin
                throw({'$return', erlang:max(Old, Value)}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hill(This, CenterX, CenterY, Height, Radius, Opacity, CappingRatio, Operation) when is_number(CenterX), is_number(CenterY), is_number(Height), is_number(Radius), is_number(Opacity), is_number(CappingRatio), (is_list(Operation) orelse Operation =:= undefined) ->
        try
        case ((This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) orelse (Radius =< 0.0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Peak = erlang:max(1, Height),
        Scale = (((math:log(Peak) * erlang:get({This, 'cellWidth_pGDMarchingField'})) * erlang:get({This, 'cellWidth_pGDMarchingField'})) / ((Radius * Radius))),
        Reach = (Radius * CappingRatio),
        FirstX = erlang:max(0, trunc(erlang:floor((((CenterX - Reach)) / erlang:get({This, 'cellWidth_pGDMarchingField'}))))),
        LastX = erlang:min(((((erlang:get({This, '$class'})):columns(This) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:ceil((((CenterX + Reach)) / erlang:get({This, 'cellWidth_pGDMarchingField'}))))),
        FirstY = erlang:max(0, trunc(erlang:floor((((CenterY - Reach)) / erlang:get({This, 'cellHeight_pGDMarchingField'}))))),
        LastY = erlang:min(((((erlang:get({This, '$class'})):rows(This) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:ceil((((CenterY + Reach)) / erlang:get({This, 'cellHeight_pGDMarchingField'}))))),
        lists:foreach(fun(Y) ->
            Dy = (float(Y) - (CenterY / erlang:get({This, 'cellHeight_pGDMarchingField'}))),
            lists:foreach(fun(X) ->
                Dx = (float(X) - (CenterX / erlang:get({This, 'cellWidth_pGDMarchingField'}))),
                DistanceSquared = erlang:max((1.0 / float(((((1024 * 1024) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))), ((Dx * Dx) + (Dy * Dy))),
                Strength = ((Opacity * Peak) * math:exp(((-DistanceSquared) * Scale))),
                (erlang:get({This, '$class'})):setGridValue(This, X, Y, 'GDMarchingField':combine(array:get(X, array:get(Y, erlang:get({This, 'values_pGDMarchingField'}))), Strength, Operation))
            end, allbinary_java:seq(FirstX, LastX))
        end, allbinary_java:seq(FirstY, LastY))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

normal(This, PointX, PointY, Component) when is_number(PointX), is_number(PointY), is_integer(Component) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76544'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76544'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76544', nx}, {local, ?MODULE, 'N76544', ny}, {local, ?MODULE, 'N76544', nz}]] end,
        try
        try
        case ((((PointX < 0.0) orelse (PointY < 0.0)) orelse (PointX > float(erlang:get({This, 'width_pGDMarchingField'})))) orelse (PointY > float(erlang:get({This, 'height_pGDMarchingField'})))) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        case (((erlang:get({This, '$class'})):rows(This) < 3) orelse ((erlang:get({This, '$class'})):columns(This) < 3)) of
            true ->
            throw({'$return', float(case (Component =:= 2) of true -> 1; false -> 0 end)});
            false -> ok
        end,
        GridX = erlang:max(1, erlang:min(((((erlang:get({This, '$class'})):columns(This) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (PointX / erlang:get({This, 'cellWidth_pGDMarchingField'})))),
        GridY = erlang:max(1, erlang:min(((((erlang:get({This, '$class'})):rows(This) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (PointY / erlang:get({This, 'cellHeight_pGDMarchingField'})))),
        Column = allbinary_java:d2i(GridX),
        Row = allbinary_java:d2i(GridY),
        erlang:put({local, ?MODULE, 'N76544', nx}, 0.0),
        erlang:put({local, ?MODULE, 'N76544', ny}, 0.0),
        erlang:put({local, ?MODULE, 'N76544', nz}, 0.0),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                Z = array:get(X, array:get(Y, erlang:get({This, 'values_pGDMarchingField'}))),
                Left = (array:get((((X - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(Y, erlang:get({This, 'values_pGDMarchingField'}))) - Z),
                Right = (array:get((((X + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(Y, erlang:get({This, 'values_pGDMarchingField'}))) - Z),
                Top = (array:get(X, array:get((((Y - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'values_pGDMarchingField'}))) - Z),
                Bottom = (array:get(X, array:get((((Y + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'values_pGDMarchingField'}))) - Z),
                L = allbinary_java:divide(1, allbinary_java:math_hypot(1, Left)),
                R = allbinary_java:divide(1, allbinary_java:math_hypot(1, Right)),
                T = allbinary_java:divide(1, allbinary_java:math_hypot(1, Top)),
                B = allbinary_java:divide(1, allbinary_java:math_hypot(1, Bottom)),
                Distance = allbinary_java:math_hypot((GridX - float(X)), (GridY - float(Y))),
                Weight = case (Distance == 0.0) of true -> 1; false -> (1.0 / Distance) end,
                erlang:put({local, ?MODULE, 'N76544', nx}, (erlang:get({local, ?MODULE, 'N76544', nx}) + (((((Left * L) - (Right * R))) * ((T + B))) * Weight))),
                erlang:put({local, ?MODULE, 'N76544', ny}, (erlang:get({local, ?MODULE, 'N76544', ny}) + (((((Top * T) - (Bottom * B))) * ((L + R))) * Weight))),
                erlang:put({local, ?MODULE, 'N76544', nz}, (erlang:get({local, ?MODULE, 'N76544', nz}) + ((((L + R)) * ((T + B))) * Weight)))
            end, allbinary_java:seq(Column, erlang:ceil(GridX)))
        end, allbinary_java:seq(Row, erlang:ceil(GridY))),
        Length = math:sqrt((((erlang:get({local, ?MODULE, 'N76544', nx}) * erlang:get({local, ?MODULE, 'N76544', nx})) + (erlang:get({local, ?MODULE, 'N76544', ny}) * erlang:get({local, ?MODULE, 'N76544', ny}))) + (erlang:get({local, ?MODULE, 'N76544', nz}) * erlang:get({local, ?MODULE, 'N76544', nz})))),
        case (Length == 0.0) of
            true ->
            throw({'$return', float(case (Component =:= 2) of true -> 1; false -> 0 end)});
            false -> ok
        end,
        ((case (Component =:= 0) of true -> erlang:get({local, ?MODULE, 'N76544', nx}); false -> case (Component =:= 1) of true -> erlang:get({local, ?MODULE, 'N76544', ny}); false -> erlang:get({local, ?MODULE, 'N76544', nz}) end end) / Length)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76544'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

merge(This, Source, Operation) when (is_list(Operation) orelse Operation =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N78874'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N78874'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N78874', output}, {local, ?MODULE, 'N78874', input}]] end,
        try
        try
        case ((This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) orelse (Source =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY')))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Rows = erlang:min(array:size(erlang:get({This, 'values_pGDMarchingField'})), array:size(erlang:get({Source, 'values_pGDMarchingField'}))),
        Columns = erlang:min(array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))), array:size(array:get(0, erlang:get({Source, 'values_pGDMarchingField'})))),
        lists:foreach(fun(Row) ->
            allbinary_java:took({local, ?MODULE, 'N78874', output}, allbinary_java:handout_element({This, 'values_pGDMarchingField'}, Row)),
            allbinary_java:took({local, ?MODULE, 'N78874', input}, allbinary_java:handout_element({Source, 'values_pGDMarchingField'}, Row)),
            lists:foreach(fun(Column) ->
                Old = array:get(Column, erlang:get({local, ?MODULE, 'N78874', output})),
                Value = array:get(Column, erlang:get({local, ?MODULE, 'N78874', input})),
                OutWriterOld_N79394 = erlang:get({local, ?MODULE, 'N78874', output}),
            erlang:put({local, ?MODULE, 'N78874', output}, array:set(Column, 'GDMarchingField':combine(Old, Value, Operation), erlang:get({local, ?MODULE, 'N78874', output}))), allbinary_java:publish_array_update(OutWriterOld_N79394, erlang:get({local, ?MODULE, 'N78874', output}), {local, ?MODULE, 'N78874', output}),
                case (array:get(Column, erlang:get({local, ?MODULE, 'N78874', output})) /= Old) of
                    true ->
                    erlang:put({This, 'dirty_pGDMarchingField'}, true),
                    erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true);
                    false -> ok
                end
            end, allbinary_java:seq(0, Columns - 1))
        end, allbinary_java:seq(0, Rows - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N78874'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

clear(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N79755'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N79755'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N79755', row}]] end,
        try
        Columns = (((1 + trunc(erlang:ceil((float(erlang:get({This, 'width_pGDMarchingField'})) / erlang:get({This, 'cellWidth_pGDMarchingField'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Rows = (((1 + trunc(erlang:ceil((float(erlang:get({This, 'height_pGDMarchingField'})) / erlang:get({This, 'cellHeight_pGDMarchingField'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((array:size(erlang:get({This, 'values_pGDMarchingField'})) =/= Rows) orelse (array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))) =/= Columns)) of
            true ->
            erlang:put({This, 'values_pGDMarchingField'}, array:new(Rows, {default, array:new(Columns, {default, 0.0})}));
            false ->
            allbinary_java:for_each_row({This, 'values_pGDMarchingField'}, fun(Item_N80034) -> erlang:put({local, ?MODULE, 'N79755', row}, Item_N80034),
                allbinary_java:array_changed({local, ?MODULE, 'N79755', row}, 'Arrays':fill(erlang:get({local, ?MODULE, 'N79755', row}), 0.0)),
                erlang:get({local, ?MODULE, 'N79755', row})
            end)
        end,
        erlang:put({This, 'dirty_pGDMarchingField'}, true),
        erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N79755'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

new(Width, Height, CellWidth, CellHeight) when is_integer(Width), is_integer(Height), is_integer(CellWidth), is_integer(CellHeight) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, CellWidth, CellHeight),
    This.

'$init'(This, Width, Height, CellWidth, CellHeight) when is_integer(Width), is_integer(Height), is_integer(CellWidth), is_integer(CellHeight) ->
    init_fields(This),
        erlang:put({This, 'width_pGDMarchingField'}, Width),
        erlang:put({This, 'height_pGDMarchingField'}, Height),
        erlang:put({This, 'cellWidth_pGDMarchingField'}, erlang:max(1, CellWidth)),
        erlang:put({This, 'cellHeight_pGDMarchingField'}, erlang:max(1, CellHeight)),
        erlang:put({This, 'values_pGDMarchingField'}, array:new((((1 + trunc(erlang:ceil((float(Height) / erlang:get({This, 'cellHeight_pGDMarchingField'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, array:new((((1 + trunc(erlang:ceil((float(Width) / erlang:get({This, 'cellWidth_pGDMarchingField'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0.0})})).

stroke(This, StartX, StartY, EndX, EndY, Radius, Cap, Erase) when is_number(StartX), is_number(StartY), is_number(EndX), is_number(EndY), is_number(Radius), is_number(Cap), is_boolean(Erase) ->
        (erlang:get({This, '$class'})):stroke(This, StartX, StartY, EndX, EndY, Radius, Cap, Erase, false).

stroke(This, StartX, StartY, EndX, EndY, Radius, Cap, Erase, Additive) when is_number(StartX), is_number(StartY), is_number(EndX), is_number(EndY), is_number(Radius), is_number(Cap), is_boolean(Erase), is_boolean(Additive) ->
        try
        case ((Radius =< 0.0) orelse (This =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY')))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Dx = (EndX - StartX),
        Dy = (EndY - StartY),
        Length2 = ((Dx * Dx) + (Dy * Dy)),
        R2 = (Radius * Radius),
        Reach = case (Cap =< 0.0) of true -> 'Double':'POSITIVE_INFINITY'(); false -> (Cap * Radius) end,
        FirstX = erlang:max(0, trunc(erlang:ceil((((erlang:min(StartX, EndX) - Reach)) / erlang:get({This, 'cellWidth_pGDMarchingField'}))))),
        LastX = erlang:min((((array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:floor((((erlang:max(StartX, EndX) + Reach)) / erlang:get({This, 'cellWidth_pGDMarchingField'}))))),
        FirstY = erlang:max(0, trunc(erlang:ceil((((erlang:min(StartY, EndY) - Reach)) / erlang:get({This, 'cellHeight_pGDMarchingField'}))))),
        LastY = erlang:min((((array:size(erlang:get({This, 'values_pGDMarchingField'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), trunc(erlang:floor((((erlang:max(StartY, EndY) + Reach)) / erlang:get({This, 'cellHeight_pGDMarchingField'}))))),
        lists:foreach(fun(Row) ->
            Y = ((float(Row) * erlang:get({This, 'cellHeight_pGDMarchingField'})) - StartY),
            lists:foreach(fun(Col) ->
                try
                X = ((float(Col) * erlang:get({This, 'cellWidth_pGDMarchingField'})) - StartX),
                T = case (Length2 == 0.0) of true -> 0; false -> erlang:max(0, erlang:min(1, ((((X * Dx) + (Y * Dy))) / Length2))) end,
                A = (X - (T * Dx)),
                B = (Y - (T * Dy)),
                D2 = ((A * A) + (B * B)),
                case ((Cap > 0.0) andalso (D2 > ((Cap * Cap) * R2))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Old = array:get(Col, array:get(Row, erlang:get({This, 'values_pGDMarchingField'}))),
                Strength = (R2 / erlang:max(D2, 0.000001)),
                Value = case Erase of true -> erlang:min(Old, (D2 / R2)); false -> case Additive of true -> (Old + Strength); false -> erlang:max(Old, Strength) end end,
                case (Old /= Value) of
                    true ->
                    OutWriterOld_N82886 = erlang:get({This, 'values_pGDMarchingField'}),
            erlang:put({This, 'values_pGDMarchingField'}, array:set(Row, allbinary_java:rc_set(Col, Value, array:get(Row, erlang:get({This, 'values_pGDMarchingField'}))), erlang:get({This, 'values_pGDMarchingField'}))), allbinary_java:publish_array_update(OutWriterOld_N82886, erlang:get({This, 'values_pGDMarchingField'}), {This, 'values_pGDMarchingField'}), allbinary_java:publish_array_update(array:get(Row, OutWriterOld_N82886), array:get(Row, erlang:get({This, 'values_pGDMarchingField'})), {'$element', {This, 'values_pGDMarchingField'}, Row}),
                    erlang:put({This, 'dirty_pGDMarchingField'}, true),
                    erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, true);
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(FirstX, LastX))
        end, allbinary_java:seq(FirstY, LastY))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

spans(This, Vertical) when is_boolean(Vertical) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N83306'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N83306'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N83306', result}, {local, ?MODULE, 'N83306', size}, {local, ?MODULE, 'N83306', start}, {local, ?MODULE, 'N83306', previous}, {local, ?MODULE, 'N83306', wasInside}, {local, ?MODULE, 'N83306', edge}]] end,
        try
        Across = case Vertical of true -> erlang:get({This, 'height_pGDMarchingField'}); false -> erlang:get({This, 'width_pGDMarchingField'}) end,
        Along = case Vertical of true -> erlang:get({This, 'width_pGDMarchingField'}); false -> erlang:get({This, 'height_pGDMarchingField'}) end,
        Step = case Vertical of true -> erlang:get({This, 'cellHeight_pGDMarchingField'}); false -> erlang:get({This, 'cellWidth_pGDMarchingField'}) end,
        Stride = case Vertical of true -> erlang:get({This, 'cellWidth_pGDMarchingField'}); false -> erlang:get({This, 'cellHeight_pGDMarchingField'}) end,
        Axis = case Vertical of true -> 1; false -> 0 end,
        Cells = ((((case Vertical of true -> array:size(erlang:get({This, 'values_pGDMarchingField'})); false -> array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))) end) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Strips = ((((case Vertical of true -> array:size(array:get(0, erlang:get({This, 'values_pGDMarchingField'}))); false -> array:size(erlang:get({This, 'values_pGDMarchingField'})) end) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Inverse = ((not Vertical) andalso erlang:get({This, 'outside_pGDMarchingField'})),
        erlang:put({local, ?MODULE, 'N83306', result}, array:new(128, {default, 0})),
        erlang:put({local, ?MODULE, 'N83306', size}, 0),
        try lists:foreach(fun(Offset) ->
            Index = allbinary_java:d2i(((float(Offset) / Stride))),
            case (Index >= Strips) of
                true ->
                throw('$break');
                false -> ok
            end,
            Fraction = erlang:min(1, ((((float(Offset) rem Stride) + 0.5)) / Stride)),
            erlang:put({local, ?MODULE, 'N83306', start}, (-1)),
            erlang:put({local, ?MODULE, 'N83306', previous}, 0.0),
            erlang:put({local, ?MODULE, 'N83306', wasInside}, false),
            lists:foreach(fun(I) ->
                try
                Lo = case Vertical of true -> array:get(Index, array:get(I, erlang:get({This, 'values_pGDMarchingField'}))); false -> array:get(I, array:get(Index, erlang:get({This, 'values_pGDMarchingField'}))) end,
                Hi = case Vertical of true -> array:get((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(I, erlang:get({This, 'values_pGDMarchingField'}))); false -> array:get(I, array:get((((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'values_pGDMarchingField'}))) end,
                Value = (Lo + (((Hi - Lo)) * Fraction)),
                Inside = (Inverse =/= ((Value >= erlang:get({This, 'threshold_pGDMarchingField'})))),
                case ((Inside =/= erlang:get({local, ?MODULE, 'N83306', wasInside})) orelse ((Inside andalso (I =:= Cells)))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N83306', edge}, 0),
                    case (Inside andalso erlang:get({local, ?MODULE, 'N83306', wasInside})) of
                        true ->
                        erlang:put({local, ?MODULE, 'N83306', edge}, Across);
                        false ->
                        case (I =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N83306', edge}, 0);
                        false ->
                        erlang:put({local, ?MODULE, 'N83306', edge}, erlang:min(Across, trunc(erlang:round((((float((((I - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + (((erlang:get({This, 'threshold_pGDMarchingField'}) - erlang:get({local, ?MODULE, 'N83306', previous}))) / ((Value - erlang:get({local, ?MODULE, 'N83306', previous})))))) * Step)))))
                    end
                    end,
                    case (Inside andalso (not erlang:get({local, ?MODULE, 'N83306', wasInside}))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N83306', start}, erlang:get({local, ?MODULE, 'N83306', edge}));
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N83306', wasInside}, Inside),
                    case ((not Inside) orelse (I =:= Cells)) of
                        true ->
                        case ((((erlang:get({local, ?MODULE, 'N83306', size}) + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000) > array:size(erlang:get({local, ?MODULE, 'N83306', result}))) of
                            true ->
                            allbinary_java:took({local, ?MODULE, 'N83306', result}, 'Arrays':copyOf(allbinary_java:handout({local, ?MODULE, 'N83306', result}), (((array:size(erlang:get({local, ?MODULE, 'N83306', result})) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
                            false -> ok
                        end,
                        End = case Inside of true -> Across; false -> erlang:get({local, ?MODULE, 'N83306', edge}) end,
                        Thickness = erlang:min(2, (((Along - Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        case (End =:= erlang:get({local, ?MODULE, 'N83306', start})) of
                            true ->
                            erlang:put({local, ?MODULE, 'N83306', previous}, Value),
                            throw('$continue');
                            false -> ok
                        end,
                        case ((((erlang:get({local, ?MODULE, 'N83306', size}) >= 4) andalso (array:get(((((erlang:get({local, ?MODULE, 'N83306', size}) - 4) + Axis) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N83306', result})) =:= erlang:get({local, ?MODULE, 'N83306', start}))) andalso (array:get(((((erlang:get({local, ?MODULE, 'N83306', size}) - 2) + Axis) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N83306', result})) =:= (((End - erlang:get({local, ?MODULE, 'N83306', start})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso ((((array:get(((((erlang:get({local, ?MODULE, 'N83306', size}) - 3) - Axis) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N83306', result})) + array:get(((((erlang:get({local, ?MODULE, 'N83306', size}) - 1) - Axis) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N83306', result}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =:= Offset)) of
                            true ->
                            OutWriterOld_N85744 = erlang:get({local, ?MODULE, 'N83306', result}),
            erlang:put({local, ?MODULE, 'N83306', result}, array:set(((((erlang:get({local, ?MODULE, 'N83306', size}) - 1) - Axis) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((array:get(((((erlang:get({local, ?MODULE, 'N83306', size}) - 1) - Axis) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N83306', result})) + Thickness) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N83306', result}))), allbinary_java:publish_array_update(OutWriterOld_N85744, erlang:get({local, ?MODULE, 'N83306', result}), {local, ?MODULE, 'N83306', result}),
                            erlang:put({local, ?MODULE, 'N83306', previous}, Value),
                            throw('$continue');
                            false -> ok
                        end,
                        OutWriterOld_N85838 = erlang:get({local, ?MODULE, 'N83306', result}),
            erlang:put({local, ?MODULE, 'N83306', result}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N83306', size}), erlang:put({local, ?MODULE, 'N83306', size}, ((erlang:get({local, ?MODULE, 'N83306', size}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), case Vertical of true -> Offset; false -> erlang:get({local, ?MODULE, 'N83306', start}) end, erlang:get({local, ?MODULE, 'N83306', result}))), allbinary_java:publish_array_update(OutWriterOld_N85838, erlang:get({local, ?MODULE, 'N83306', result}), {local, ?MODULE, 'N83306', result}),
                        OutWriterOld_N85900 = erlang:get({local, ?MODULE, 'N83306', result}),
            erlang:put({local, ?MODULE, 'N83306', result}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N83306', size}), erlang:put({local, ?MODULE, 'N83306', size}, ((erlang:get({local, ?MODULE, 'N83306', size}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), case Vertical of true -> erlang:get({local, ?MODULE, 'N83306', start}); false -> Offset end, erlang:get({local, ?MODULE, 'N83306', result}))), allbinary_java:publish_array_update(OutWriterOld_N85900, erlang:get({local, ?MODULE, 'N83306', result}), {local, ?MODULE, 'N83306', result}),
                        OutWriterOld_N85962 = erlang:get({local, ?MODULE, 'N83306', result}),
            erlang:put({local, ?MODULE, 'N83306', result}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N83306', size}), erlang:put({local, ?MODULE, 'N83306', size}, ((erlang:get({local, ?MODULE, 'N83306', size}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), case Vertical of true -> Thickness; false -> (((End - erlang:get({local, ?MODULE, 'N83306', start})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, erlang:get({local, ?MODULE, 'N83306', result}))), allbinary_java:publish_array_update(OutWriterOld_N85962, erlang:get({local, ?MODULE, 'N83306', result}), {local, ?MODULE, 'N83306', result}),
                        OutWriterOld_N86037 = erlang:get({local, ?MODULE, 'N83306', result}),
            erlang:put({local, ?MODULE, 'N83306', result}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N83306', size}), erlang:put({local, ?MODULE, 'N83306', size}, ((erlang:get({local, ?MODULE, 'N83306', size}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), case Vertical of true -> (((End - erlang:get({local, ?MODULE, 'N83306', start})) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> Thickness end, erlang:get({local, ?MODULE, 'N83306', result}))), allbinary_java:publish_array_update(OutWriterOld_N86037, erlang:get({local, ?MODULE, 'N83306', result}), {local, ?MODULE, 'N83306', result});
                        false -> ok
                    end;
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N83306', previous}, Value)
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, Cells))
        end, allbinary_java:seq(0, Along - 1, 2)) catch throw:'$break' -> ok end,
        'Arrays':copyOf(allbinary_java:handout({local, ?MODULE, 'N83306', result}), erlang:get({local, ?MODULE, 'N83306', size}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N83306'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

draw(This) ->
        case erlang:get({This, 'dirty_pGDMarchingField'}) of
            true ->
            allbinary_java:took({This, 'runs_pGDMarchingField'}, (erlang:get({This, '$class'})):spans(This, false)),
            case (array:size(erlang:get({This, 'pixels_pGDMarchingField'})) > 0) of
                true ->
                allbinary_java:array_changed({This, 'pixels_pGDMarchingField'}, 'Arrays':fill(erlang:get({This, 'pixels_pGDMarchingField'}), 0)),
                erlang:put({This, 'firstRow_pGDMarchingField'}, erlang:get({This, 'height_pGDMarchingField'})),
                erlang:put({This, 'lastRow_pGDMarchingField'}, 0),
                lists:foreach(fun(I) ->
                    Top = array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'runs_pGDMarchingField'})),
                    Bottom = (((Top + array:get((((I + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'runs_pGDMarchingField'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    erlang:put({This, 'firstRow_pGDMarchingField'}, erlang:min(erlang:get({This, 'firstRow_pGDMarchingField'}), Top)),
                    erlang:put({This, 'lastRow_pGDMarchingField'}, erlang:max(erlang:get({This, 'lastRow_pGDMarchingField'}), Bottom)),
                    lists:foreach(fun(Y) ->
                        Start = ((((erlang:get({This, 'width_pGDMarchingField'}) * Y) + array:get(I, erlang:get({This, 'runs_pGDMarchingField'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        allbinary_java:array_changed({This, 'pixels_pGDMarchingField'}, 'Arrays':fill(erlang:get({This, 'pixels_pGDMarchingField'}), Start, (((Start + array:get((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'runs_pGDMarchingField'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'fill_pGDMarchingField'})))
                    end, allbinary_java:seq(Top, Bottom - 1))
                end, allbinary_java:seq(0, array:size(erlang:get({This, 'runs_pGDMarchingField'})) - 1, 4));
                false -> ok
            end,
            erlang:put({This, 'dirty_pGDMarchingField'}, false);
            false -> ok
        end.

updateHitboxes(This) ->
        case erlang:get({This, 'hitboxesDirty_pGDMarchingField'}) of
            true ->
            allbinary_java:took({This, 'bounds_pGDMarchingField'}, (erlang:get({This, '$class'})):spans(This, true)),
            erlang:put({This, 'hitboxesDirty_pGDMarchingField'}, false);
            false -> ok
        end.

hitboxes(This) ->
        allbinary_java:handout({This, 'bounds_pGDMarchingField'}).

paintFill(This, Graphics) ->
        case (erlang:get({This, 'lastRow_pGDMarchingField'}) > erlang:get({This, 'firstRow_pGDMarchingField'})) of
            true ->
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N87403 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDMarchingField'}), (((erlang:get({This, 'firstRow_pGDMarchingField'}) * erlang:get({This, 'width_pGDMarchingField'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'width_pGDMarchingField'}), 0, erlang:get({This, 'firstRow_pGDMarchingField'}), erlang:get({This, 'width_pGDMarchingField'}), (((erlang:get({This, 'lastRow_pGDMarchingField'}) - erlang:get({This, 'firstRow_pGDMarchingField'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N87420 -> allbinary_java:out_array_back({This, 'pixels_pGDMarchingField'}, OutArray_N87420) end, OutArrayCall_N87403 end;
            false -> ok
        end.

paint(This, Graphics, Image, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N87576'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N87576'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N87576', spans}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N87576', spans}, allbinary_java:handout({This, 'runs_pGDMarchingField'})),
        lists:foreach(fun(I) ->
            (erlang:get({Image, '$class'})):region(Image, Graphics, X, Y, array:get(I, erlang:get({local, ?MODULE, 'N87576', spans})), array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N87576', spans})), array:get((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N87576', spans})), array:get((((I + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N87576', spans})))
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N87576', spans})) - 1, 4))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N87576'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

