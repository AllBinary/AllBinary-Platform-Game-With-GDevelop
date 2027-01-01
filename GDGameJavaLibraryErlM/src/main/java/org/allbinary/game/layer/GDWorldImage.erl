% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDWorldImage.Source

-module('GDWorldImage').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, loader}, 'Source':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'source_pGDWorldImage', undefined),
    allbinary_java:init_field(This, 'width_pGDWorldImage', 0),
    allbinary_java:init_field(This, 'height_pGDWorldImage', 0),
    erlang:put({This,'original_pGDWorldImage'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'suppliedFrame_pGDWorldImage', false),
    erlang:put({This,'rotated_pGDWorldImage'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'lastWidth_pGDWorldImage', 0),
    allbinary_java:init_field(This, 'lastHeight_pGDWorldImage', 0),
    allbinary_java:rput({This,'lastAngle_pGDWorldImage'}, (-1)),
    erlang:put({This,'panelPixels_pGDWorldImage'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'panelWidth_pGDWorldImage', 0),
    allbinary_java:init_field(This, 'panelHeight_pGDWorldImage', 0),
    erlang:put({This,'panelBorders_pGDWorldImage'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'tiledPanel_pGDWorldImage', false),
    erlang:put({This,'lastAlpha_pGDWorldImage'}, 255),
    erlang:put({This,'translucent_pGDWorldImage'}, array:new(0, {default, undefined})),
    erlang:put({This,'repeated_pGDWorldImage'}, array:new(0, {default, undefined})),
    erlang:put({This,'lastTint_pGDWorldImage'}, 16#ffffffff),
    ok.

'$fields'() -> ['source_pGDWorldImage', 'width_pGDWorldImage', 'height_pGDWorldImage', 'original_pGDWorldImage', 'suppliedFrame_pGDWorldImage', 'rotated_pGDWorldImage', 'lastWidth_pGDWorldImage', 'lastHeight_pGDWorldImage', 'lastAngle_pGDWorldImage', 'panelPixels_pGDWorldImage', 'panelWidth_pGDWorldImage', 'panelHeight_pGDWorldImage', 'panelBorders_pGDWorldImage', 'tiledPanel_pGDWorldImage', 'lastAlpha_pGDWorldImage', 'translucent_pGDWorldImage', 'repeated_pGDWorldImage', 'lastTint_pGDWorldImage'].


setFrame(This, Pixels) when (is_tuple(Pixels) orelse Pixels =:= undefined) ->
        case (array:size(Pixels) =/= (((erlang:get({This, 'width_pGDWorldImage'}) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:error({'IllegalArgumentException', "Incorrect frame dimensions"});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'original_pGDWorldImage'})) =/= array:size(Pixels)) of
            true ->
            erlang:put({This, 'original_pGDWorldImage'}, array:new(array:size(Pixels), {default, 0}));
            false -> ok
        end,
        allbinary_java:array_copy_into({This, 'original_pGDWorldImage'}, Pixels, 0, erlang:get({This, 'original_pGDWorldImage'}), 0, array:size(Pixels)),
        erlang:put({This, 'suppliedFrame_pGDWorldImage'}, true),
        erlang:put({This, 'lastAngle_pGDWorldImage'}, (-1)).

install(Loader) ->
        allbinary_java:rput(allbinary_java:static_key('GDWorldImage', loader), Loader).

% throws Exception
load(Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        (fun(Target_N66474) -> (erlang:get({Target_N66474, '$class'})):load(Target_N66474, Resource) end)(erlang:get(allbinary_java:static_key('GDWorldImage', loader))).

new(Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resource),
    This;
new(Image) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image),
    This.

'$init'(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, 'source_pGDWorldImage'}, 'GDWorldImage':load(Resource)),
        erlang:put({This, 'width_pGDWorldImage'}, (fun(Target_N66648) -> (erlang:get({Target_N66648, '$class'})):getWidth(Target_N66648) end)(erlang:get({This, 'source_pGDWorldImage'}))),
        erlang:put({This, 'height_pGDWorldImage'}, (fun(Target_N66687) -> (erlang:get({Target_N66687, '$class'})):getHeight(Target_N66687) end)(erlang:get({This, 'source_pGDWorldImage'})));
'$init'(This, Image) ->
    init_fields(This),
        allbinary_java:rput({This, 'source_pGDWorldImage'}, Image),
        erlang:put({This, 'width_pGDWorldImage'}, (erlang:get({Image, '$class'})):getWidth(Image)),
        erlang:put({This, 'height_pGDWorldImage'}, (erlang:get({Image, '$class'})):getHeight(Image)).

getSource(This) ->
        erlang:get({This, 'source_pGDWorldImage'}).


filter(This, Type, Amount, Color) when (is_list(Type) orelse Type =:= undefined), is_integer(Amount), is_integer(Color) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66956'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66956'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66956', pixels}, {local, ?MODULE, 'N66956', result}]] end,
        try
        erlang:put({local, ?MODULE, 'N66956', pixels}, array:new((((erlang:get({This, 'width_pGDWorldImage'}) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({local, ?MODULE, 'N66956', result}, array:new(array:size(erlang:get({local, ?MODULE, 'N66956', pixels})), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N67110 = (fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):getRGB(Target_N67110, allbinary_java:handout({local, ?MODULE, 'N66956', pixels}), 0, erlang:get({This, 'width_pGDWorldImage'}), 0, 0, erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'})) end)(erlang:get({This, 'source_pGDWorldImage'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N67130 -> allbinary_java:out_array_back({local, ?MODULE, 'N66956', pixels}, OutArray_N67130) end, OutArrayCall_N67110 end,
        Size = erlang:max(1, erlang:min(Amount, erlang:max(erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'})))),
        Pixelate = (Type =:= "Pixelate"),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                try
                Index = ((((Y * erlang:get({This, 'width_pGDWorldImage'})) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                case Pixelate of
                    true ->
                    Sx = erlang:min((((erlang:get({This, 'width_pGDWorldImage'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((((X div Size) * Size) + (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    Sy = erlang:min((((erlang:get({This, 'height_pGDWorldImage'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((((Y div Size) * Size) + (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    OutWriterOld_N68471 = erlang:get({local, ?MODULE, 'N66956', result}),
            erlang:put({local, ?MODULE, 'N66956', result}, array:set(Index, array:get(((((Sy * erlang:get({This, 'width_pGDWorldImage'})) + Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N66956', pixels})), erlang:get({local, ?MODULE, 'N66956', result}))), allbinary_java:publish_array_update(OutWriterOld_N68471, erlang:get({local, ?MODULE, 'N66956', result}), {local, ?MODULE, 'N66956', result});
                    false ->
                    OutWriterOld_N67462 = erlang:get({local, ?MODULE, 'N66956', result}),
            erlang:put({local, ?MODULE, 'N66956', result}, array:set(Index, array:get(Index, erlang:get({local, ?MODULE, 'N66956', pixels})), erlang:get({local, ?MODULE, 'N66956', result}))), allbinary_java:publish_array_update(OutWriterOld_N67462, erlang:get({local, ?MODULE, 'N66956', result}), {local, ?MODULE, 'N66956', result}),
                    case (((((array:get(Index, erlang:get({local, ?MODULE, 'N66956', pixels}))) band 16#FFFFFFFF) bsr (24))) > 0) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    try lists:foreach(fun(Row) ->
                        try lists:foreach(fun(Col) ->
                            case ((((((((Col - X)) * ((Col - X))) + (((Row - Y)) * ((Row - Y)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =< (((Size * Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) andalso (((((array:get(((((Row * erlang:get({This, 'width_pGDWorldImage'})) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N66956', pixels}))) band 16#FFFFFFFF) bsr (24))) > 0)) of
                                true ->
                                OutWriterOld_N67808 = erlang:get({local, ?MODULE, 'N66956', result}),
            erlang:put({local, ?MODULE, 'N66956', result}, array:set(Index, Color, erlang:get({local, ?MODULE, 'N66956', result}))), allbinary_java:publish_array_update(OutWriterOld_N67808, erlang:get({local, ?MODULE, 'N66956', result}), {local, ?MODULE, 'N66956', result}),
                                throw('$break');
                                false -> ok
                            end
                        end, allbinary_java:seq(erlang:max(0, (((X - Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, 'width_pGDWorldImage'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((X + Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) catch throw:'$break' -> ok end,
                        case (array:get(Index, erlang:get({local, ?MODULE, 'N66956', result})) =:= Color) of
                            true ->
                            throw('$break');
                            false -> ok
                        end
                    end, allbinary_java:seq(erlang:max(0, (((Y - Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min((((erlang:get({This, 'height_pGDWorldImage'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) catch throw:'$break' -> ok end
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, erlang:get({This, 'width_pGDWorldImage'}) - 1))
        end, allbinary_java:seq(0, erlang:get({This, 'height_pGDWorldImage'}) - 1)),
        'GDWorldImage':new(begin erlang:erase({'$out_array', 'createRGBImage', 4, 1}), erlang:put({'$out_array_taking', 'createRGBImage', 4, 1}, true), OutArrayCall_N68703 = 'MidpImage':createRGBImage(allbinary_java:handout({local, ?MODULE, 'N66956', result}), erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'}), true), erlang:erase({'$out_array_taking', 'createRGBImage', 4, 1}), case erlang:erase({'$out_array', 'createRGBImage', 4, 1}) of undefined -> ok; OutArray_N68721 -> allbinary_java:out_array_back({local, ?MODULE, 'N66956', result}, OutArray_N68721) end, OutArrayCall_N68703 end)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66956'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

panelCoordinate(Position, Span, SourceSpan, Start, End, Tiled) when is_integer(Position), is_integer(Span), is_integer(SourceSpan), is_integer(Start), is_integer(End), is_boolean(Tiled) ->
        try
        First = erlang:max(0, erlang:min(Start, erlang:min(SourceSpan, Span))),
        Last = erlang:max(0, erlang:min(End, (erlang:min(SourceSpan, Span) - First))),
        case (Position < First) of
            true ->
            throw({'$return', Position});
            false -> ok
        end,
        case (Position >= (((Span - Last) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            throw({'$return', (((SourceSpan - ((Span - Position))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)});
            false -> ok
        end,
        Center = ((((SourceSpan - First) - Last) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (Center =< 0) of
            true ->
            throw({'$return', erlang:min(First, (((SourceSpan - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))});
            false -> ok
        end,
        (((First + (case Tiled of true -> (((((Position - First) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Center); false -> ((((((((Position - First)) * Center) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div (((((Span - First) - Last) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

panel(This, Graphics, X, Y, W, H, Borders, Tiled) when is_integer(X), is_integer(Y), is_integer(W), is_integer(H), (is_tuple(Borders) orelse Borders =:= undefined), is_boolean(Tiled) ->
        try
        case (((W =< 0) orelse (H =< 0)) orelse ((((W * H) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) > 4194304)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case ((((erlang:get({This, 'panelWidth_pGDWorldImage'}) =/= W) orelse (erlang:get({This, 'panelHeight_pGDWorldImage'}) =/= H)) orelse (erlang:get({This, 'panelBorders_pGDWorldImage'}) =/= Borders)) orelse (erlang:get({This, 'tiledPanel_pGDWorldImage'}) =/= Tiled)) of
            true ->
            case (array:size(erlang:get({This, 'original_pGDWorldImage'})) =:= 0) of
                true ->
                erlang:put({This, 'original_pGDWorldImage'}, array:new((((erlang:get({This, 'width_pGDWorldImage'}) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
                begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N70170 = (fun(Target_N70170) -> (erlang:get({Target_N70170, '$class'})):getRGB(Target_N70170, allbinary_java:handout({This, 'original_pGDWorldImage'}), 0, erlang:get({This, 'width_pGDWorldImage'}), 0, 0, erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'})) end)(erlang:get({This, 'source_pGDWorldImage'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N70190 -> allbinary_java:out_array_back({This, 'original_pGDWorldImage'}, OutArray_N70190) end, OutArrayCall_N70170 end;
                false -> ok
            end,
            case (array:size(erlang:get({This, 'panelPixels_pGDWorldImage'})) =/= (((W * H) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
                true ->
                erlang:put({This, 'panelPixels_pGDWorldImage'}, array:new((((W * H) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
                false -> ok
            end,
            lists:foreach(fun(Row) ->
                Sy = 'GDWorldImage':panelCoordinate(Row, H, erlang:get({This, 'height_pGDWorldImage'}), array:get(1, Borders), array:get(3, Borders), Tiled),
                lists:foreach(fun(Col) ->
                    Sx = 'GDWorldImage':panelCoordinate(Col, W, erlang:get({This, 'width_pGDWorldImage'}), array:get(0, Borders), array:get(2, Borders), Tiled),
                    OutWriterOld_N70615 = erlang:get({This, 'panelPixels_pGDWorldImage'}),
            erlang:put({This, 'panelPixels_pGDWorldImage'}, array:set(((((Row * W) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), array:get(((((Sy * erlang:get({This, 'width_pGDWorldImage'})) + Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'original_pGDWorldImage'})), erlang:get({This, 'panelPixels_pGDWorldImage'}))), allbinary_java:publish_array_update(OutWriterOld_N70615, erlang:get({This, 'panelPixels_pGDWorldImage'}), {This, 'panelPixels_pGDWorldImage'})
                end, allbinary_java:seq(0, W - 1))
            end, allbinary_java:seq(0, H - 1)),
            erlang:put({This, 'panelWidth_pGDWorldImage'}, W),
            erlang:put({This, 'panelHeight_pGDWorldImage'}, H),
            allbinary_java:took({This, 'panelBorders_pGDWorldImage'}, Borders),
            erlang:put({This, 'tiledPanel_pGDWorldImage'}, Tiled);
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N70972 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'panelPixels_pGDWorldImage'}), 0, W, X, Y, W, H, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N70989 -> allbinary_java:out_array_back({This, 'panelPixels_pGDWorldImage'}, OutArray_N70989) end, OutArrayCall_N70972 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

tileImage(This, Opacity) when is_integer(Opacity) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71310'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71310'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71310', tinted}]] end,
        try
        try
        case (Opacity >= 255) of
            true ->
            throw({'$return', erlang:get({This, 'source_pGDWorldImage'})});
            false -> ok
        end,
        case (erlang:get({This, 'lastAlpha_pGDWorldImage'}) =/= Opacity) of
            true ->
            erlang:put({local, ?MODULE, 'N71310', tinted}, array:new((((erlang:get({This, 'width_pGDWorldImage'}) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N71473 = (fun(Target_N71473) -> (erlang:get({Target_N71473, '$class'})):getRGB(Target_N71473, allbinary_java:handout({local, ?MODULE, 'N71310', tinted}), 0, erlang:get({This, 'width_pGDWorldImage'}), 0, 0, erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'})) end)(erlang:get({This, 'source_pGDWorldImage'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N71493 -> allbinary_java:out_array_back({local, ?MODULE, 'N71310', tinted}, OutArray_N71493) end, OutArrayCall_N71473 end,
            lists:foreach(fun(I) ->
                Alpha = ((((((((array:get(I, erlang:get({local, ?MODULE, 'N71310', tinted}))) band 16#FFFFFFFF) bsr (24))) * Opacity) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
                OutWriterOld_N71645 = erlang:get({local, ?MODULE, 'N71310', tinted}),
            erlang:put({local, ?MODULE, 'N71310', tinted}, array:set(I, (((array:get(I, erlang:get({local, ?MODULE, 'N71310', tinted})) band 16#ffffff)) bor ((((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N71310', tinted}))), allbinary_java:publish_array_update(OutWriterOld_N71645, erlang:get({local, ?MODULE, 'N71310', tinted}), {local, ?MODULE, 'N71310', tinted})
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N71310', tinted})) - 1)),
            erlang:put({This, 'translucent_pGDWorldImage'}, array:from_list([allbinary_java:rc_slot(begin erlang:erase({'$out_array', 'createRGBImage', 4, 1}), erlang:put({'$out_array_taking', 'createRGBImage', 4, 1}, true), OutArrayCall_N71839 = 'MidpImage':createRGBImage(allbinary_java:handout({local, ?MODULE, 'N71310', tinted}), erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'}), true), erlang:erase({'$out_array_taking', 'createRGBImage', 4, 1}), case erlang:erase({'$out_array', 'createRGBImage', 4, 1}) of undefined -> ok; OutArray_N71857 -> allbinary_java:out_array_back({local, ?MODULE, 'N71310', tinted}, OutArray_N71857) end, OutArrayCall_N71839 end)])),
            erlang:put({This, 'lastAlpha_pGDWorldImage'}, Opacity);
            false -> ok
        end,
        array:get(0, erlang:get({This, 'translucent_pGDWorldImage'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71310'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

repeatedTile(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72064'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72064'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N72064', sourcePixels}, {local, ?MODULE, 'N72064', pixels}]] end,
        try
        case (array:size(erlang:get({This, 'repeated_pGDWorldImage'})) =:= 0) of
            true ->
            Width = ((((256 div erlang:get({This, 'width_pGDWorldImage'})) * erlang:get({This, 'width_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Height = ((((256 div erlang:get({This, 'height_pGDWorldImage'})) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            erlang:put({local, ?MODULE, 'N72064', sourcePixels}, array:new((((erlang:get({This, 'width_pGDWorldImage'}) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N72324 = (fun(Target_N72324) -> (erlang:get({Target_N72324, '$class'})):getRGB(Target_N72324, allbinary_java:handout({local, ?MODULE, 'N72064', sourcePixels}), 0, erlang:get({This, 'width_pGDWorldImage'}), 0, 0, erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'})) end)(erlang:get({This, 'source_pGDWorldImage'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N72344 -> allbinary_java:out_array_back({local, ?MODULE, 'N72064', sourcePixels}, OutArray_N72344) end, OutArrayCall_N72324 end,
            erlang:put({local, ?MODULE, 'N72064', pixels}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            lists:foreach(fun(Y) ->
                lists:foreach(fun(X) ->
                    allbinary_java:array_copy_into({local, ?MODULE, 'N72064', pixels}, erlang:get({local, ?MODULE, 'N72064', sourcePixels}), (((((Y rem erlang:get({This, 'height_pGDWorldImage'}))) * erlang:get({This, 'width_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N72064', pixels}), ((((Y * Width) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'width_pGDWorldImage'}))
                end, allbinary_java:seq(0, Width - 1, erlang:get({This, 'width_pGDWorldImage'})))
            end, allbinary_java:seq(0, Height - 1)),
            erlang:put({This, 'repeated_pGDWorldImage'}, array:from_list([allbinary_java:rc_slot(begin erlang:erase({'$out_array', 'createRGBImage', 4, 1}), erlang:put({'$out_array_taking', 'createRGBImage', 4, 1}, true), OutArrayCall_N72793 = 'MidpImage':createRGBImage(allbinary_java:handout({local, ?MODULE, 'N72064', pixels}), Width, Height, true), erlang:erase({'$out_array_taking', 'createRGBImage', 4, 1}), case erlang:erase({'$out_array', 'createRGBImage', 4, 1}) of undefined -> ok; OutArray_N72811 -> allbinary_java:out_array_back({local, ?MODULE, 'N72064', pixels}, OutArray_N72811) end, OutArrayCall_N72793 end)]));
            false -> ok
        end,
        array:get(0, erlang:get({This, 'repeated_pGDWorldImage'}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72064'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

tile(This, Graphics, X, Y, W, H, OffsetX, OffsetY, Opacity) when is_integer(X), is_integer(Y), is_integer(W), is_integer(H), is_integer(OffsetX), is_integer(OffsetY), is_integer(Opacity) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72901'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72901'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N72901', col}, {local, ?MODULE, 'N72901', row}]] end,
        try
        try
        case (Opacity =< 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Repeat = (((((((not erlang:get({This, 'suppliedFrame_pGDWorldImage'})) andalso (Opacity >= 255)) andalso (erlang:get({This, 'width_pGDWorldImage'}) > 0)) andalso (erlang:get({This, 'height_pGDWorldImage'}) > 0)) andalso (erlang:get({This, 'width_pGDWorldImage'}) =< 128)) andalso (erlang:get({This, 'height_pGDWorldImage'}) =< 128)) andalso ((((W * H) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) > (((256 * 256) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000))),
        Tile = case erlang:get({This, 'suppliedFrame_pGDWorldImage'}) of true -> erlang:get({This, 'source_pGDWorldImage'}); false -> case Repeat of true -> (erlang:get({This, '$class'})):repeatedTile(This); false -> (erlang:get({This, '$class'})):tileImage(This, Opacity) end end,
        TileWidth = (erlang:get({Tile, '$class'})):getWidth(Tile),
        TileHeight = (erlang:get({Tile, '$class'})):getHeight(Tile),
        Left = erlang:max(X, (erlang:get({Graphics, '$class'})):getClipX(Graphics)),
        Top = erlang:max(Y, (erlang:get({Graphics, '$class'})):getClipY(Graphics)),
        Right = erlang:min((((X + W) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics))),
        Bottom = erlang:min((((Y + H) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics))),
        erlang:put({local, ?MODULE, 'N72901', row}, Top),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N72901', row}) < Bottom) of true ->
            Sy = allbinary_java:math_floorMod(((((erlang:get({local, ?MODULE, 'N72901', row}) - Y) + OffsetY) + 16#80000000) band 16#FFFFFFFF - 16#80000000), TileHeight),
            Rows = erlang:min((((TileHeight - Sy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Bottom - erlang:get({local, ?MODULE, 'N72901', row})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N72901', col}, Left),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N72901', col}) < Right) of true ->
                Sx = allbinary_java:math_floorMod(((((erlang:get({local, ?MODULE, 'N72901', col}) - X) + OffsetX) + 16#80000000) band 16#FFFFFFFF - 16#80000000), TileWidth),
                Columns = erlang:min((((TileWidth - Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Right - erlang:get({local, ?MODULE, 'N72901', col})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case erlang:get({This, 'suppliedFrame_pGDWorldImage'}) of
                    true ->
                    begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N74247 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'original_pGDWorldImage'}), ((((Sy * TileWidth) + Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), TileWidth, erlang:get({local, ?MODULE, 'N72901', col}), erlang:get({local, ?MODULE, 'N72901', row}), Columns, Rows, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N74264 -> allbinary_java:out_array_back({This, 'original_pGDWorldImage'}, OutArray_N74264) end, OutArrayCall_N74247 end;
                    false ->
                    (erlang:get({Graphics, '$class'})):drawRegion(Graphics, Tile, Sx, Sy, Columns, Rows, 0, erlang:get({local, ?MODULE, 'N72901', col}), erlang:get({local, ?MODULE, 'N72901', row}), (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))))
                end,
                erlang:put({local, ?MODULE, 'N72901', col}, (((erlang:get({local, ?MODULE, 'N72901', col}) + Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N72901', row}, (((erlang:get({local, ?MODULE, 'N72901', row}) + Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)()
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72901'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

region(This, Graphics, X, Y, MaskX, MaskY, MaskWidth, MaskHeight) when is_integer(X), is_integer(Y), is_integer(MaskX), is_integer(MaskY), is_integer(MaskWidth), is_integer(MaskHeight) ->
        Left = erlang:max(X, MaskX),
        Top = erlang:max(Y, MaskY),
        Right = erlang:min((((X + erlang:get({This, 'width_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((MaskX + MaskWidth) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        Bottom = erlang:min((((Y + erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((MaskY + MaskHeight) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case ((Left < Right) andalso (Top < Bottom)) of
            true ->
            (erlang:get({Graphics, '$class'})):drawRegion(Graphics, erlang:get({This, 'source_pGDWorldImage'}), (((Left - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Right - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Bottom - Top) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, Left, Top, (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))));
            false -> ok
        end.

tint(Pixel, Tint) when is_integer(Pixel), is_integer(Tint) ->
        try
        case (Tint =:= 16#ffffffff) of
            true ->
            throw({'$return', Pixel});
            false -> ok
        end,
        Alpha = ((((((((Pixel) band 16#FFFFFFFF) bsr (24))) * ((((Tint) band 16#FFFFFFFF) bsr (24)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
        Red = (((((((Pixel bsr 16) band 255)) * (((Tint bsr 16) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
        Green = (((((((Pixel bsr 8) band 255)) * (((Tint bsr 8) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
        Blue = ((((((Pixel band 255)) * ((Tint band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
        ((((((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000) bor (((Red bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor (((Green bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor Blue)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

draw(This, Graphics, X, Y, Angle, W, H) when is_integer(X), is_integer(Y), is_integer(Angle), is_integer(W), is_integer(H) ->
        (erlang:get({This, '$class'})):draw(This, Graphics, X, Y, Angle, W, H, 16#ffffffff).

draw(This, Graphics, X, Y, Angle, W, H, Tint) when is_integer(X), is_integer(Y), is_integer(Angle), is_integer(W), is_integer(H), is_integer(Tint) ->
        try
        case ((W =< 0) orelse (H =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Heading = allbinary_java:math_floorMod(Angle, 360),
        case ((((erlang:get({This, 'suppliedFrame_pGDWorldImage'}) andalso (Heading =:= 0)) andalso (W =:= erlang:get({This, 'width_pGDWorldImage'}))) andalso (H =:= erlang:get({This, 'height_pGDWorldImage'}))) andalso (Tint =:= 16#ffffffff)) of
            true ->
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N76493 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'original_pGDWorldImage'}), 0, W, X, Y, W, H, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N76510 -> allbinary_java:out_array_back({This, 'original_pGDWorldImage'}, OutArray_N76510) end, OutArrayCall_N76493 end,
            throw({'$return', ok});
            false -> ok
        end,
        case ((not erlang:get({This, 'suppliedFrame_pGDWorldImage'})) andalso (((((((Tint =:= 16#ffffffff) andalso (Heading =:= 0)) andalso (W =:= erlang:get({This, 'width_pGDWorldImage'}))) andalso (H =:= erlang:get({This, 'height_pGDWorldImage'})))) orelse ((((W * H) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) > 1048576)))) of
            true ->
            Left = erlang:max(X, (erlang:get({Graphics, '$class'})):getClipX(Graphics)),
            Top = erlang:max(Y, (erlang:get({Graphics, '$class'})):getClipY(Graphics)),
            Right = erlang:min((((X + erlang:get({This, 'width_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics))),
            Bottom = erlang:min((((Y + erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics))),
            case ((Left < Right) andalso (Top < Bottom)) of
                true ->
                (erlang:get({Graphics, '$class'})):drawRegion(Graphics, erlang:get({This, 'source_pGDWorldImage'}), (((Left - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Right - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Bottom - Top) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, Left, Top, (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))));
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Columns = case (Heading =:= 0) of true -> W; false -> trunc(erlang:ceil(allbinary_java:math_hypot(W, H))) end,
        Rows = case (Heading =:= 0) of true -> H; false -> Columns end,
        DrawX = (((X + (((((W - Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        DrawY = (((Y + (((((H - Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (((((((DrawX + Columns) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =< (erlang:get({Graphics, '$class'})):getClipX(Graphics)) orelse ((((DrawY + Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =< (erlang:get({Graphics, '$class'})):getClipY(Graphics))) orelse (DrawX >= ((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics)))) orelse (DrawY >= ((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics)))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'original_pGDWorldImage'})) =:= 0) of
            true ->
            erlang:put({This, 'original_pGDWorldImage'}, array:new((((erlang:get({This, 'width_pGDWorldImage'}) * erlang:get({This, 'height_pGDWorldImage'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N78016 = (fun(Target_N78016) -> (erlang:get({Target_N78016, '$class'})):getRGB(Target_N78016, allbinary_java:handout({This, 'original_pGDWorldImage'}), 0, erlang:get({This, 'width_pGDWorldImage'}), 0, 0, erlang:get({This, 'width_pGDWorldImage'}), erlang:get({This, 'height_pGDWorldImage'})) end)(erlang:get({This, 'source_pGDWorldImage'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N78036 -> allbinary_java:out_array_back({This, 'original_pGDWorldImage'}, OutArray_N78036) end, OutArrayCall_N78016 end;
            false -> ok
        end,
        case (array:size(erlang:get({This, 'rotated_pGDWorldImage'})) =/= (((Columns * Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'rotated_pGDWorldImage'}, array:new((((Columns * Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        case ((((erlang:get({This, 'lastAngle_pGDWorldImage'}) =/= Heading) orelse (erlang:get({This, 'lastWidth_pGDWorldImage'}) =/= W)) orelse (erlang:get({This, 'lastHeight_pGDWorldImage'}) =/= H)) orelse (erlang:get({This, 'lastTint_pGDWorldImage'}) =/= Tint)) of
            true ->
            Cos = math:cos(((Heading) * math:pi() / 180)),
            Sin = math:sin(((Heading) * math:pi() / 180)),
            lists:foreach(fun(Row) ->
                Dy = ((float(Row) + 0.5) - (float(Rows) * 0.5)),
                lists:foreach(fun(Col) ->
                    Dx = ((float(Col) + 0.5) - (float(Columns) * 0.5)),
                    Sx = trunc(erlang:floor(((float(erlang:get({This, 'width_pGDWorldImage'})) * 0.5) + (((((Cos * Dx) + (Sin * Dy))) * float(erlang:get({This, 'width_pGDWorldImage'}))) / float(W))))),
                    Sy = trunc(erlang:floor(((float(erlang:get({This, 'height_pGDWorldImage'})) * 0.5) + ((((((-Sin) * Dx) + (Cos * Dy))) * float(erlang:get({This, 'height_pGDWorldImage'}))) / float(H))))),
                    OutWriterOld_N78967 = erlang:get({This, 'rotated_pGDWorldImage'}),
            erlang:put({This, 'rotated_pGDWorldImage'}, array:set(((((Row * Columns) + Col) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case ((((Sx < 0) orelse (Sy < 0)) orelse (Sx >= erlang:get({This, 'width_pGDWorldImage'}))) orelse (Sy >= erlang:get({This, 'height_pGDWorldImage'}))) of true -> 0; false -> 'GDWorldImage':tint(array:get(((((Sy * erlang:get({This, 'width_pGDWorldImage'})) + Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'original_pGDWorldImage'})), Tint) end, erlang:get({This, 'rotated_pGDWorldImage'}))), allbinary_java:publish_array_update(OutWriterOld_N78967, erlang:get({This, 'rotated_pGDWorldImage'}), {This, 'rotated_pGDWorldImage'})
                end, allbinary_java:seq(0, Columns - 1))
            end, allbinary_java:seq(0, Rows - 1)),
            erlang:put({This, 'lastWidth_pGDWorldImage'}, W),
            erlang:put({This, 'lastHeight_pGDWorldImage'}, H),
            erlang:put({This, 'lastAngle_pGDWorldImage'}, Heading),
            erlang:put({This, 'lastTint_pGDWorldImage'}, Tint);
            false -> ok
        end,
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N79456 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'rotated_pGDWorldImage'}), 0, Columns, DrawX, DrawY, Columns, Rows, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N79473 -> allbinary_java:out_array_back({This, 'rotated_pGDWorldImage'}, OutArray_N79473) end, OutArrayCall_N79456 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

