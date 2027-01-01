% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.HashMap
% import java.util.Arrays
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDTiledScene.GDTiledScene_MapData
% import org.allbinary.game.layer.GDWorldImage

-module('GDTiledScene').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDTiledScene':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'maps_pGDTiledScene'}, 'HashMap':new()),
    erlang:put({This,'atlas_pGDTiledScene'}, array:new(0, {default, 0})),
    erlang:put({This,'frame_pGDTiledScene'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'stride_pGDTiledScene', 0),
    allbinary_java:init_field(This, 'width_pGDTiledScene', 0),
    allbinary_java:init_field(This, 'height_pGDTiledScene', 0),
    allbinary_java:init_field(This, 'fps_pGDTiledScene', 0.0),
    allbinary_java:init_field(This, 'elapsed_pGDTiledScene', 0.0),
    allbinary_java:rput({This,'lastIndex_pGDTiledScene'}, (-1)),
    erlang:put({This,'lastMode_pGDTiledScene'}, ""),
    erlang:put({This,'lastFile_pGDTiledScene'}, ""),
    allbinary_java:rput({This,'lastFrame_pGDTiledScene'}, (-1)),
    allbinary_java:init_field(This, tick, 0),
    erlang:put({This,file}, ""),
    erlang:put({This,mode}, ""),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, speed, 0.0),
    ok.

'$fields'() -> ['maps_pGDTiledScene', 'atlas_pGDTiledScene', 'frame_pGDTiledScene', 'stride_pGDTiledScene', 'width_pGDTiledScene', 'height_pGDTiledScene', 'fps_pGDTiledScene', 'elapsed_pGDTiledScene', 'lastIndex_pGDTiledScene', 'lastMode_pGDTiledScene', 'lastFile_pGDTiledScene', 'lastFrame_pGDTiledScene', tick, file, mode, index, speed].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(File, Mode, Index, Fps, Speed) when (is_list(File) orelse File =:= undefined), (is_list(Mode) orelse Mode =:= undefined), is_integer(Index), is_number(Fps), is_number(Speed) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, File, Mode, Index, Fps, Speed),
    This.

'$init'(This, File, Mode, Index, Fps, Speed) when (is_list(File) orelse File =:= undefined), (is_list(Mode) orelse Mode =:= undefined), is_integer(Index), is_number(Fps), is_number(Speed) ->
    init_fields(This),
        allbinary_java:rput({This, file}, File),
        allbinary_java:rput({This, mode}, Mode),
        erlang:put({This, index}, Index),
        erlang:put({This, 'fps_pGDTiledScene'}, Fps),
        erlang:put({This, speed}, Speed).

% throws Exception
add(This, File, Texture, W, H, TileSize, Animated, Layers) when (is_list(File) orelse File =:= undefined), (is_list(Texture) orelse Texture =:= undefined), is_integer(W), is_integer(H), is_integer(TileSize), is_boolean(Animated), (is_tuple(Layers) orelse Layers =:= undefined) ->
        case (array:size(erlang:get({This, 'atlas_pGDTiledScene'})) =:= 0) of
            true ->
            Source = 'GDWorldImage':load(Texture),
            erlang:put({This, 'stride_pGDTiledScene'}, (erlang:get({Source, '$class'})):getWidth(Source)),
            erlang:put({This, 'atlas_pGDTiledScene'}, array:new((erlang:get({This, 'stride_pGDTiledScene'}) * (erlang:get({Source, '$class'})):getHeight(Source)), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66826 = (erlang:get({Source, '$class'})):getRGB(Source, allbinary_java:handout({This, 'atlas_pGDTiledScene'}), 0, erlang:get({This, 'stride_pGDTiledScene'}), 0, 0, erlang:get({This, 'stride_pGDTiledScene'}), (erlang:get({Source, '$class'})):getHeight(Source)), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66843 -> allbinary_java:out_array_back({This, 'atlas_pGDTiledScene'}, OutArray_N66843) end, OutArrayCall_N66826 end,
            erlang:put({This, 'width_pGDTiledScene'}, W),
            erlang:put({This, 'height_pGDTiledScene'}, H),
            erlang:put({This, 'frame_pGDTiledScene'}, array:new((((W * H) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        case ((erlang:get({This, 'width_pGDTiledScene'}) =/= W) orelse (erlang:get({This, 'height_pGDTiledScene'}) =/= H)) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Inconsistent map size ", File])});
            false -> ok
        end,
        (fun(Target_N67125) -> (erlang:get({Target_N67125, '$class'})):put(Target_N67125, File, 'GDTiledScene_MapData':new(TileSize, Animated, Layers)) end)(erlang:get({This, 'maps_pGDTiledScene'})).

update(This, Image, Milliseconds) when is_integer(Milliseconds) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67384'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67384'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67384', layer}, {local, ?MODULE, 'N67384', offset}]] end,
        try
        try
        Map = (fun(Target_N67410) -> (erlang:get({Target_N67410, '$class'})):get(Target_N67410, erlang:get({This, file})) end)(erlang:get({This, 'maps_pGDTiledScene'})),
        case (Map =:= undefined) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unknown Tiled map ", erlang:get({This, file})])});
            false -> ok
        end,
        case ((erlang:get({Map, animated}) andalso (erlang:get({This, speed}) > 0.0)) andalso (erlang:get({This, 'fps_pGDTiledScene'}) > 0.0)) of
            true ->
            erlang:put({This, 'elapsed_pGDTiledScene'}, (erlang:get({This, 'elapsed_pGDTiledScene'}) + (((float(Milliseconds) * 0.001) * erlang:get({This, 'fps_pGDTiledScene'})) * erlang:get({This, speed})))),
            Frames = allbinary_java:d2i(erlang:get({This, 'elapsed_pGDTiledScene'})),
            erlang:put({This, tick}, (((erlang:get({This, tick}) + Frames) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({This, 'elapsed_pGDTiledScene'}, (erlang:get({This, 'elapsed_pGDTiledScene'}) - float(Frames)));
            false -> ok
        end,
        case ((((erlang:get({This, tick}) =:= erlang:get({This, 'lastFrame_pGDTiledScene'})) andalso (erlang:get({This, index}) =:= erlang:get({This, 'lastIndex_pGDTiledScene'}))) andalso (erlang:get({This, mode}) =:= erlang:get({This, 'lastMode_pGDTiledScene'}))) andalso (erlang:get({This, file}) =:= erlang:get({This, 'lastFile_pGDTiledScene'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:array_changed({This, 'frame_pGDTiledScene'}, 'Arrays':fill(erlang:get({This, 'frame_pGDTiledScene'}), 0)),
        lists:foreach(fun(I) ->
            try
            allbinary_java:took({local, ?MODULE, 'N67384', layer}, array:get(I, erlang:get({Map, layers}))),
            case case ("index" =:= erlang:get({This, mode})) of true -> (I =/= erlang:get({This, index})); false -> (("visible" =:= erlang:get({This, mode})) andalso (array:get(0, erlang:get({local, ?MODULE, 'N67384', layer})) =:= 0)) end of
                true ->
                throw('$continue');
                false -> ok
            end,
            Size = erlang:get({Map, tileSize}),
            erlang:put({local, ?MODULE, 'N67384', offset}, 1),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67384', offset}) < array:size(erlang:get({local, ?MODULE, 'N67384', layer}))) of true ->
                X = array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N67384', offset}), erlang:put({local, ?MODULE, 'N67384', offset}, ((erlang:get({local, ?MODULE, 'N67384', offset}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N67384', layer})),
                Y = array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N67384', offset}), erlang:put({local, ?MODULE, 'N67384', offset}, ((erlang:get({local, ?MODULE, 'N67384', offset}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N67384', layer})),
                Flags = array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N67384', offset}), erlang:put({local, ?MODULE, 'N67384', offset}, ((erlang:get({local, ?MODULE, 'N67384', offset}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N67384', layer})),
                Count = array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N67384', offset}), erlang:put({local, ?MODULE, 'N67384', offset}, ((erlang:get({local, ?MODULE, 'N67384', offset}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({local, ?MODULE, 'N67384', layer})),
                Sample = (erlang:get({local, ?MODULE, 'N67384', offset}) + (allbinary_java:math_floorMod(erlang:get({This, tick}), Count) * 2)),
                U = array:get(Sample, erlang:get({local, ?MODULE, 'N67384', layer})),
                V = array:get((((Sample + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N67384', layer})),
                erlang:put({local, ?MODULE, 'N67384', offset}, (((erlang:get({local, ?MODULE, 'N67384', offset}) + (((Count * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                lists:foreach(fun(Dy) ->
                    try
                    case (((((Y + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < 0) orelse ((((Y + Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= erlang:get({This, 'height_pGDTiledScene'}))) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Iy = case (((Flags band 2)) =:= 0) of true -> Dy; false -> ((((Size - 1) - Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                    lists:foreach(fun(Dx) ->
                        try
                        case (((((X + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < 0) orelse ((((X + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000) >= erlang:get({This, 'width_pGDTiledScene'}))) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        Ix = case (((Flags band 4)) =:= 0) of true -> Dx; false -> ((((Size - 1) - Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
                        Pixel = case (((Flags band 1)) =:= 0) of true -> array:get((((((((V + Iy)) * erlang:get({This, 'stride_pGDTiledScene'})) + U) + Ix) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'atlas_pGDTiledScene'})); false -> array:get((((((((V + Ix)) * erlang:get({This, 'stride_pGDTiledScene'})) + U) + Iy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'atlas_pGDTiledScene'})) end,
                        case ((((Pixel) band 16#FFFFFFFF) bsr (24)) =/= 0) of
                            true ->
                            OutWriterOld_N69350 = erlang:get({This, 'frame_pGDTiledScene'}),
            erlang:put({This, 'frame_pGDTiledScene'}, array:set((((((((Y + Dy)) * erlang:get({This, 'width_pGDTiledScene'})) + X) + Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Pixel, erlang:get({This, 'frame_pGDTiledScene'}))), allbinary_java:publish_array_update(OutWriterOld_N69350, erlang:get({This, 'frame_pGDTiledScene'}), {This, 'frame_pGDTiledScene'});
                            false -> ok
                        end
                        catch throw:'$continue' -> ok end
                    end, allbinary_java:seq(0, Size - 1))
                    catch throw:'$continue' -> ok end
                end, allbinary_java:seq(0, Size - 1)),
                Loop();
            false -> ok end end)()
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(erlang:get({Map, layers})) - 1)),
        erlang:put({This, 'lastFrame_pGDTiledScene'}, erlang:get({This, tick})),
        erlang:put({This, 'lastIndex_pGDTiledScene'}, erlang:get({This, index})),
        allbinary_java:rput({This, 'lastMode_pGDTiledScene'}, erlang:get({This, mode})),
        allbinary_java:rput({This, 'lastFile_pGDTiledScene'}, erlang:get({This, file})),
        begin erlang:erase({'$out_array', 'setFrame', 1, 1}), erlang:put({'$out_array_taking', 'setFrame', 1, 1}, true), OutArrayCall_N69822 = (erlang:get({Image, '$class'})):setFrame(Image, allbinary_java:handout({This, 'frame_pGDTiledScene'})), erlang:erase({'$out_array_taking', 'setFrame', 1, 1}), case erlang:erase({'$out_array', 'setFrame', 1, 1}) of undefined -> ok; OutArray_N69839 -> allbinary_java:out_array_back({This, 'frame_pGDTiledScene'}, OutArray_N69839) end, OutArrayCall_N69822 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67384'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

