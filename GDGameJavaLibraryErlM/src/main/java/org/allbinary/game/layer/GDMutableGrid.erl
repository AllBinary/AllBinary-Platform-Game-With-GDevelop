% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.Arrays
% import javax.microedition.lcdui.MidpImage

-module('GDMutableGrid').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDMutableGrid':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'columns_pGDMutableGrid', 0),
    allbinary_java:init_field(This, 'rows_pGDMutableGrid', 0),
    allbinary_java:init_field(This, 'size_pGDMutableGrid', 0),
    allbinary_java:init_field(This, 'stride_pGDMutableGrid', 0),
    erlang:put({This,'ids_pGDMutableGrid'}, array:new(0, {default, 0})),
    erlang:put({This,'source_pGDMutableGrid'}, array:new(0, {default, 0})),
    erlang:put({This,'picture_pGDMutableGrid'}, array:new(0, {default, 0})),
    erlang:put({This,'solid_pGDMutableGrid'}, array:new(0, {default, false})),
    erlang:put({This,bounds}, array:new(0, {default, 0})),
    ok.

'$fields'() -> ['columns_pGDMutableGrid', 'rows_pGDMutableGrid', 'size_pGDMutableGrid', 'stride_pGDMutableGrid', 'ids_pGDMutableGrid', 'source_pGDMutableGrid', 'picture_pGDMutableGrid', 'solid_pGDMutableGrid', bounds].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Map, Resource, Columns, Rows, Size, Cells, Collision) when (is_list(Resource) orelse Resource =:= undefined), is_integer(Columns), is_integer(Rows), is_integer(Size), (is_list(Cells) orelse Cells =:= undefined), (is_list(Collision) orelse Collision =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Map, Resource, Columns, Rows, Size, Cells, Collision),
    This.

'$init'(This, Map, Resource, Columns, Rows, Size, Cells, Collision) when (is_list(Resource) orelse Resource =:= undefined), is_integer(Columns), is_integer(Rows), is_integer(Size), (is_list(Cells) orelse Cells =:= undefined), (is_list(Collision) orelse Collision =:= undefined) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66051'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66051'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66051', tokens}]] end,
        try
        erlang:put({This, 'columns_pGDMutableGrid'}, Columns),
        erlang:put({This, 'rows_pGDMutableGrid'}, Rows),
        erlang:put({This, 'size_pGDMutableGrid'}, Size),
        Image = 'GDWorldImage':load(Resource),
        erlang:put({This, 'stride_pGDMutableGrid'}, (erlang:get({Image, '$class'})):getWidth(Image)),
        erlang:put({This, 'source_pGDMutableGrid'}, array:new((erlang:get({This, 'stride_pGDMutableGrid'}) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66311 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({This, 'source_pGDMutableGrid'}), 0, erlang:get({This, 'stride_pGDMutableGrid'}), 0, 0, erlang:get({This, 'stride_pGDMutableGrid'}), (erlang:get({Image, '$class'})):getHeight(Image)), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66328 -> allbinary_java:out_array_back({This, 'source_pGDMutableGrid'}, OutArray_N66328) end, OutArrayCall_N66311 end,
        erlang:put({This, 'solid_pGDMutableGrid'}, array:new(((((erlang:get({This, 'stride_pGDMutableGrid'}) div Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000) * (allbinary_java:divide((erlang:get({Image, '$class'})):getHeight(Image), Size))), {default, false})),
        lists:foreach(fun(Token) ->
            case (not (string:trim(Token) =:= "")) of
                true ->
                OutWriterOld_N66537 = erlang:get({This, 'solid_pGDMutableGrid'}),
            erlang:put({This, 'solid_pGDMutableGrid'}, array:set('Integer':parseInt(string:trim(Token)), true, erlang:get({This, 'solid_pGDMutableGrid'}))), allbinary_java:publish_array_update(OutWriterOld_N66537, erlang:get({This, 'solid_pGDMutableGrid'}), {This, 'solid_pGDMutableGrid'});
                false -> ok
            end
        end, allbinary_java:for_each_list((erlang:get({Collision, '$class'})):split(Collision, ","))),
        erlang:put({This, 'picture_pGDMutableGrid'}, array:new((((((Columns * Rows) * Size) * Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        allbinary_java:took({local, ?MODULE, 'N66051', tokens}, (erlang:get({Cells, '$class'})):split(Cells, ",")),
        case (array:size(erlang:get({local, ?MODULE, 'N66051', tokens})) =/= (((Columns * Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:error({'IllegalArgumentException', "Bad grid length"});
            false -> ok
        end,
        erlang:put({This, 'ids_pGDMutableGrid'}, array:new(array:size(erlang:get({local, ?MODULE, 'N66051', tokens})), {default, 0})),
        lists:foreach(fun(I) ->
            OutWriterOld_N66938 = erlang:get({This, 'ids_pGDMutableGrid'}),
            erlang:put({This, 'ids_pGDMutableGrid'}, array:set(I, 'Integer':parseInt(array:get(I, erlang:get({local, ?MODULE, 'N66051', tokens}))), erlang:get({This, 'ids_pGDMutableGrid'}))), allbinary_java:publish_array_update(OutWriterOld_N66938, erlang:get({This, 'ids_pGDMutableGrid'}), {This, 'ids_pGDMutableGrid'}),
            (erlang:get({This, '$class'})):copyCell(This, I)
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'ids_pGDMutableGrid'})) - 1)),
        (erlang:get({This, '$class'})):rebuild(This, Map)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66051'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

copyCell(This, At) when is_integer(At) ->
        Id = array:get(At, erlang:get({This, 'ids_pGDMutableGrid'})),
        Across = (((erlang:get({This, 'stride_pGDMutableGrid'}) div erlang:get({This, 'size_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        From = (((((((Id div Across) * erlang:get({This, 'stride_pGDMutableGrid'})) + (Id rem Across))) * erlang:get({This, 'size_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Width = (((erlang:get({This, 'columns_pGDMutableGrid'}) * erlang:get({This, 'size_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        To = (((((((At div erlang:get({This, 'columns_pGDMutableGrid'})) * Width) + (At rem erlang:get({This, 'columns_pGDMutableGrid'})))) * erlang:get({This, 'size_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(Y) ->
            case (Id < 0) of
                true ->
                allbinary_java:array_changed({This, 'picture_pGDMutableGrid'}, 'Arrays':fill(erlang:get({This, 'picture_pGDMutableGrid'}), (((To + (Y * Width)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((To + (Y * Width)) + erlang:get({This, 'size_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0));
                false ->
                allbinary_java:array_copy_into({This, 'picture_pGDMutableGrid'}, erlang:get({This, 'source_pGDMutableGrid'}), (((From + (Y * erlang:get({This, 'stride_pGDMutableGrid'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'picture_pGDMutableGrid'}), (((To + (Y * Width)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'size_pGDMutableGrid'}))
            end
        end, allbinary_java:seq(0, erlang:get({This, 'size_pGDMutableGrid'}) - 1)).

rebuild(This, Map) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68124'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68124'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68124', rectangles}, {local, ?MODULE, 'N68124', used}]] end,
        try
        begin erlang:erase({'$out_array', 'setFrame', 1, 1}), erlang:put({'$out_array_taking', 'setFrame', 1, 1}, true), OutArrayCall_N68135 = (fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):setFrame(Target_N68135, allbinary_java:handout({This, 'picture_pGDMutableGrid'})) end)(array:get(0, erlang:get({Map, worldImage}))), erlang:erase({'$out_array_taking', 'setFrame', 1, 1}), case erlang:erase({'$out_array', 'setFrame', 1, 1}) of undefined -> ok; OutArray_N68168 -> allbinary_java:out_array_back({This, 'picture_pGDMutableGrid'}, OutArray_N68168) end, OutArrayCall_N68135 end,
        erlang:put({local, ?MODULE, 'N68124', rectangles}, array:new((((array:size(erlang:get({This, 'ids_pGDMutableGrid'})) * 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({local, ?MODULE, 'N68124', used}, 0),
        lists:foreach(fun(I) ->
            try
            Id = array:get(I, erlang:get({This, 'ids_pGDMutableGrid'})),
            case ((Id < 0) orelse (not array:get(Id, erlang:get({This, 'solid_pGDMutableGrid'})))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            X = (I rem erlang:get({This, 'columns_pGDMutableGrid'})),
            Y = (((I div erlang:get({This, 'columns_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Left = allbinary_java:divide((X * erlang:get({erlang:get({Map, gdObject}), width})), erlang:get({This, 'columns_pGDMutableGrid'})),
            Top = allbinary_java:divide((Y * erlang:get({erlang:get({Map, gdObject}), height})), erlang:get({This, 'rows_pGDMutableGrid'})),
            OutWriterOld_N68689 = erlang:get({local, ?MODULE, 'N68124', rectangles}),
            erlang:put({local, ?MODULE, 'N68124', rectangles}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N68124', used}), erlang:put({local, ?MODULE, 'N68124', used}, ((erlang:get({local, ?MODULE, 'N68124', used}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), Left, erlang:get({local, ?MODULE, 'N68124', rectangles}))), allbinary_java:publish_array_update(OutWriterOld_N68689, erlang:get({local, ?MODULE, 'N68124', rectangles}), {local, ?MODULE, 'N68124', rectangles}),
            OutWriterOld_N68731 = erlang:get({local, ?MODULE, 'N68124', rectangles}),
            erlang:put({local, ?MODULE, 'N68124', rectangles}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N68124', used}), erlang:put({local, ?MODULE, 'N68124', used}, ((erlang:get({local, ?MODULE, 'N68124', used}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), Top, erlang:get({local, ?MODULE, 'N68124', rectangles}))), allbinary_java:publish_array_update(OutWriterOld_N68731, erlang:get({local, ?MODULE, 'N68124', rectangles}), {local, ?MODULE, 'N68124', rectangles}),
            OutWriterOld_N68773 = erlang:get({local, ?MODULE, 'N68124', rectangles}),
            erlang:put({local, ?MODULE, 'N68124', rectangles}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N68124', used}), erlang:put({local, ?MODULE, 'N68124', used}, ((erlang:get({local, ?MODULE, 'N68124', used}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), (allbinary_java:divide((((((X + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get({erlang:get({Map, gdObject}), width})), erlang:get({This, 'columns_pGDMutableGrid'})) - Left), erlang:get({local, ?MODULE, 'N68124', rectangles}))), allbinary_java:publish_array_update(OutWriterOld_N68773, erlang:get({local, ?MODULE, 'N68124', rectangles}), {local, ?MODULE, 'N68124', rectangles}),
            OutWriterOld_N68886 = erlang:get({local, ?MODULE, 'N68124', rectangles}),
            erlang:put({local, ?MODULE, 'N68124', rectangles}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N68124', used}), erlang:put({local, ?MODULE, 'N68124', used}, ((erlang:get({local, ?MODULE, 'N68124', used}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), (allbinary_java:divide((((((Y + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get({erlang:get({Map, gdObject}), height})), erlang:get({This, 'rows_pGDMutableGrid'})) - Top), erlang:get({local, ?MODULE, 'N68124', rectangles}))), allbinary_java:publish_array_update(OutWriterOld_N68886, erlang:get({local, ?MODULE, 'N68124', rectangles}), {local, ?MODULE, 'N68124', rectangles})
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'ids_pGDMutableGrid'})) - 1)),
        allbinary_java:took({This, bounds}, 'Arrays':copyOf(allbinary_java:handout({local, ?MODULE, 'N68124', rectangles}), erlang:get({local, ?MODULE, 'N68124', used}))),
        allbinary_java:took({Map, tileSurfaces}, 'Arrays':copyOf(allbinary_java:handout({This, bounds}), array:size(erlang:get({This, bounds})))),
        lists:foreach(fun(R) ->
            OutWriterOld_N69213 = erlang:get({Map, tileSurfaces}),
            erlang:put({Map, tileSurfaces}, allbinary_java:rc_set((((R + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (array:get((((R + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({Map, tileSurfaces})) + allbinary_java:handout_element({Map, tileSurfaces}, R)), erlang:get({Map, tileSurfaces}))), allbinary_java:publish_array_update(OutWriterOld_N69213, erlang:get({Map, tileSurfaces}), {Map, tileSurfaces}),
            OutWriterOld_N69287 = erlang:get({Map, tileSurfaces}),
            erlang:put({Map, tileSurfaces}, allbinary_java:rc_set((((R + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (array:get((((R + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({Map, tileSurfaces})) + allbinary_java:handout_element({Map, tileSurfaces}, (((R + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({Map, tileSurfaces}))), allbinary_java:publish_array_update(OutWriterOld_N69287, erlang:get({Map, tileSurfaces}), {Map, tileSurfaces})
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68124', used}) - 1, 4))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68124'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

at(This, Map, Cursor) ->
        try
        X = ((fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):'CenterX'(Target_N69511) end)(erlang:get({Cursor, gdObject})) - (fun(Target_N69535) -> (erlang:get({Target_N69535, '$class'})):'X'(Target_N69535) end)(erlang:get({Map, gdObject}))),
        Y = ((fun(Target_N69594) -> (erlang:get({Target_N69594, '$class'})):'CenterY'(Target_N69594) end)(erlang:get({Cursor, gdObject})) - (fun(Target_N69618) -> (erlang:get({Target_N69618, '$class'})):'Y'(Target_N69618) end)(erlang:get({Map, gdObject}))),
        case ((((X < 0) orelse (Y < 0)) orelse (X >= erlang:get({erlang:get({Map, gdObject}), width}))) orelse (Y >= erlang:get({erlang:get({Map, gdObject}), height}))) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        (((allbinary_java:divide((((Y * erlang:get({This, 'rows_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({erlang:get({Map, gdObject}), height}))) * erlang:get({This, 'columns_pGDMutableGrid'})) + allbinary_java:divide((((X * erlang:get({This, 'columns_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({erlang:get({Map, gdObject}), width})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

id(This, Cell) when is_integer(Cell) ->
        case ((Cell < 0) orelse (Cell >= array:size(erlang:get({This, 'ids_pGDMutableGrid'})))) of true -> (-1); false -> array:get(Cell, erlang:get({This, 'ids_pGDMutableGrid'})) end.

set(This, Map, Cell, Value) when is_integer(Cell), is_integer(Value) ->
        try
        case (((((Cell < 0) orelse (Cell >= array:size(erlang:get({This, 'ids_pGDMutableGrid'})))) orelse (Value < (-1))) orelse (Value >= array:size(erlang:get({This, 'solid_pGDMutableGrid'})))) orelse (array:get(Cell, erlang:get({This, 'ids_pGDMutableGrid'})) =:= Value)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        OutWriterOld_N70333 = erlang:get({This, 'ids_pGDMutableGrid'}),
            erlang:put({This, 'ids_pGDMutableGrid'}, array:set(Cell, Value, erlang:get({This, 'ids_pGDMutableGrid'}))), allbinary_java:publish_array_update(OutWriterOld_N70333, erlang:get({This, 'ids_pGDMutableGrid'}), {This, 'ids_pGDMutableGrid'}),
        (erlang:get({This, '$class'})):copyCell(This, Cell),
        (erlang:get({This, '$class'})):rebuild(This, Map)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
snap(This, Map, Cursor, Cell) when is_integer(Cell) ->
        try
        case (Cell < 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        X = ((fun(Target_N70567) -> (erlang:get({Target_N70567, '$class'})):'X'(Target_N70567) end)(erlang:get({Map, gdObject})) + allbinary_java:divide(((((((2 * ((Cell rem erlang:get({This, 'columns_pGDMutableGrid'})))) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get({erlang:get({Map, gdObject}), width})), ((((2 * erlang:get({This, 'columns_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        Y = ((fun(Target_N70734) -> (erlang:get({Target_N70734, '$class'})):'Y'(Target_N70734) end)(erlang:get({Map, gdObject})) + allbinary_java:divide(((((((2 * ((Cell div erlang:get({This, 'columns_pGDMutableGrid'})))) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get({erlang:get({Map, gdObject}), height})), ((((2 * erlang:get({This, 'rows_pGDMutableGrid'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        (erlang:get({Cursor, '$class'})):setPosition(Cursor, (X - allbinary_java:divide(erlang:get({erlang:get({Cursor, gdObject}), width}), 2)), (Y - allbinary_java:divide(erlang:get({erlang:get({Cursor, gdObject}), height}), 2)), (erlang:get({Cursor, '$class'})):getZP(Cursor)),
        (erlang:get({Cursor, '$class'})):updateGDObject(Cursor, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

