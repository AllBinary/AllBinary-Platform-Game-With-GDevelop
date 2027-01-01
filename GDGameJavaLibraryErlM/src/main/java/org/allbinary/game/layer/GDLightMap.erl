% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.GDLightMap.Light
% import org.allbinary.game.layer.GDLightMap.GDLightMap_Obstacle
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDCameraProjection

-module('GDLightMap').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'NONE'}, 'GDLightMap':new()),
    erlang:put({?MODULE, 'RAYS'}, 1024),
    allbinary_java:rput({?MODULE, 'ANGLE'}, allbinary_java:divide((2 * erlang:get(allbinary_java:static_key('Math', 'PI'))), erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')))),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'lights_pGDLightMap'}, 'ArrayList':new()),
    allbinary_java:rput({This,'obstacles_pGDLightMap'}, 'ArrayList':new()),
    erlang:put({This,'pixels_pGDLightMap'}, array:new(0, {default, 0})),
    erlang:put({This,'colors_pGDLightMap'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'width_pGDLightMap', 0),
    allbinary_java:init_field(This, 'height_pGDLightMap', 0),
    allbinary_java:init_field(This, 'ambient_pGDLightMap', 0),
    allbinary_java:init_field(This, 'ready_pGDLightMap', false),
    ok.

'$fields'() -> ['lights_pGDLightMap', 'obstacles_pGDLightMap', 'pixels_pGDLightMap', 'colors_pGDLightMap', 'width_pGDLightMap', 'height_pGDLightMap', 'ambient_pGDLightMap', 'ready_pGDLightMap'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        erlang:put({This, 'ready_pGDLightMap'}, false),
        (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):clear(Target_N66312) end)(erlang:get({This, 'lights_pGDLightMap'})),
        (fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):clear(Target_N66335) end)(erlang:get({This, 'obstacles_pGDLightMap'})),
        erlang:put({This, 'width_pGDLightMap'}, 0).

initialized(This) ->
        (erlang:get({This, 'width_pGDLightMap'}) > 0).

'begin'(This, Width, Height, Red, Green, Blue) when is_integer(Width), is_integer(Height), is_integer(Red), is_integer(Green), is_integer(Blue) ->
        erlang:put({This, 'width_pGDLightMap'}, Width),
        erlang:put({This, 'height_pGDLightMap'}, Height),
        erlang:put({This, 'ambient_pGDLightMap'}, ((((((Red bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((((Green bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor Blue)),
        erlang:put({This, 'pixels_pGDLightMap'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({This, 'colors_pGDLightMap'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})).

% throws Exception
addLight(This, Layers, Radius, Red, Green, Blue, Texture) when is_integer(Radius), is_integer(Red), is_integer(Green), is_integer(Blue), (is_list(Texture) orelse Texture =:= undefined) ->
        lists:foreach(fun(I) ->
            Layer = (erlang:get({Layers, '$class'})):get(Layers, I),
            case (fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):isEmpty(Target_N66918) end)(erlang:get({This, 'lights_pGDLightMap'})) of
                true ->
                allbinary_java:rput({Layer, lightMap}, This);
                false -> ok
            end,
            (fun(Target_N66976) -> (erlang:get({Target_N66976, '$class'})):add(Target_N66976, 'Light':new(Layer, Radius, Red, Green, Blue, Texture)) end)(erlang:get({This, 'lights_pGDLightMap'}))
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)).

addObstacle(This, Layers, Width, Height, Points) when is_number(Width), is_number(Height), (is_tuple(Points) orelse Points =:= undefined) ->
        lists:foreach(fun(I) ->
            (fun(Target_N67314) -> (erlang:get({Target_N67314, '$class'})):add(Target_N67314, 'GDLightMap_Obstacle':new((erlang:get({Layers, '$class'})):get(Layers, I), Width, Height, Points)) end)(erlang:get({This, 'obstacles_pGDLightMap'}))
        end, allbinary_java:seq(0, (erlang:get({Layers, '$class'})):size(Layers) - 1)).

finish(This) ->
        erlang:put({This, 'ready_pGDLightMap'}, true).

paint(This, Graphics) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67648'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67648'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67648', obstacle}, {local, ?MODULE, 'N67648', obstacle}, {local, ?MODULE, 'N67648', index}, {local, ?MODULE, 'N67648', sample}, {local, ?MODULE, 'N67648', rgb}, {local, ?MODULE, 'N67648', x}]] end,
        try
        try
        case (((not erlang:get({This, 'ready_pGDLightMap'})) orelse (erlang:get({This, 'width_pGDLightMap'}) =:= 0)) orelse (not begin erlang:erase({'$out_array', 'readFrame', 4, 2}), erlang:put({'$out_array_taking', 'readFrame', 4, 2}, true), OutArrayCall_N67708 = (fun(Target_N67708) -> (erlang:get({Target_N67708, '$class'})):readFrame(Target_N67708, Graphics, allbinary_java:handout({This, 'pixels_pGDLightMap'}), erlang:get({This, 'width_pGDLightMap'}), erlang:get({This, 'height_pGDLightMap'})) end)('GDCameraProjection':getInstance()), erlang:erase({'$out_array_taking', 'readFrame', 4, 2}), case erlang:erase({'$out_array', 'readFrame', 4, 2}) of undefined -> ok; OutArray_N67741 -> allbinary_java:out_array_back({This, 'pixels_pGDLightMap'}, OutArray_N67741) end, OutArrayCall_N67708 end)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:array_changed({This, 'colors_pGDLightMap'}, 'Arrays':fill(erlang:get({This, 'colors_pGDLightMap'}), erlang:get({This, 'ambient_pGDLightMap'}))),
        lists:foreach(fun(Item_N67834) -> erlang:put({local, ?MODULE, 'N67648', obstacle}, Item_N67834),
            (fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):update(Target_N67845) end)(erlang:get({local, ?MODULE, 'N67648', obstacle}))
        end, allbinary_java:for_each_list(erlang:get({This, 'obstacles_pGDLightMap'}))),
        lists:foreach(fun(Light) ->
            try
            case ((not (fun(Target_N67926) -> (erlang:get({Target_N67926, '$class'})):isVisible(Target_N67926) end)(erlang:get({Light, layer}))) orelse (not erlang:get({erlang:get({Light, layer}), sceneLayerVisible}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Radius = erlang:get({Light, radius}),
            allbinary_java:array_changed({Light, reach}, 'Arrays':fill(erlang:get({Light, reach}), (((Radius * Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            lists:foreach(fun(Item_N68098) -> erlang:put({local, ?MODULE, 'N67648', obstacle}, Item_N68098),
                case ((fun(Target_N68113) -> (erlang:get({Target_N68113, '$class'})):isVisible(Target_N68113) end)(erlang:get({erlang:get({local, ?MODULE, 'N67648', obstacle}), layer})) andalso erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N67648', obstacle}), layer}), sceneLayerVisible})) of
                    true ->
                    (erlang:get({Light, '$class'})):shadow(Light, allbinary_java:handout({erlang:get({local, ?MODULE, 'N67648', obstacle}), world}));
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, 'obstacles_pGDLightMap'}))),
            Cx = (fun(Target_N68272) -> (erlang:get({Target_N68272, '$class'})):getXP(Target_N68272) end)(erlang:get({Light, layer})),
            Cy = (fun(Target_N68326) -> (erlang:get({Target_N68326, '$class'})):getYP(Target_N68326) end)(erlang:get({Light, layer})),
            Angle = case erlang:get({Light, textured}) of true -> (fun(Target_N68403) -> (erlang:get({Target_N68403, '$class'})):'Angle'(Target_N68403) end)(erlang:get({erlang:get({Light, layer}), gdObject})); false -> 0 end,
            Cos = math:cos(((Angle) * math:pi() / 180)),
            Sin = math:sin(((Angle) * math:pi() / 180)),
            Right = erlang:min((((Cx + Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'width_pGDLightMap'})),
            Bottom = erlang:min((((Cy + Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'height_pGDLightMap'})),
            Left = erlang:max(0, (((Cx - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            lists:foreach(fun(Y) ->
                Dy = (((Y - Cy) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                erlang:put({local, ?MODULE, 'N67648', index}, ((((Y * erlang:get({This, 'width_pGDLightMap'})) + Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                erlang:put({local, ?MODULE, 'N67648', sample}, (((((((((Dy + Radius)) * Radius) * 2) + Left) - Cx) + Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                erlang:put({local, ?MODULE, 'N67648', x}, Left),
                (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67648', x}) < Right) of true ->
                    try
                    Dx = (((erlang:get({local, ?MODULE, 'N67648', x}) - Cx) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    erlang:put({local, ?MODULE, 'N67648', rgb}, 0),
                    case (Angle =:= 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67648', rgb}, allbinary_java:handout_element({Light, tint}, erlang:get({local, ?MODULE, 'N67648', sample})));
                        false ->
                        U = (((Radius + trunc(erlang:round(((float(Dx) * Cos) + (float(Dy) * Sin))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        V = (((Radius + trunc(erlang:round(((float(Dy) * Cos) - (float(Dx) * Sin))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                        case ((((U < 0) orelse (V < 0)) orelse (U >= (((Radius * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) orelse (V >= (((Radius * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N67648', rgb}, allbinary_java:handout_element({Light, tint}, (((((V * Radius) * 2) + U) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
                    end,
                    case ((erlang:get({local, ?MODULE, 'N67648', rgb}) =:= 0) orelse (((((Dx * Dx) + (Dy * Dy)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) > array:get(array:get(erlang:get({local, ?MODULE, 'N67648', sample}), erlang:get({Light, ray})), erlang:get({Light, reach})))) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Old = array:get(erlang:get({local, ?MODULE, 'N67648', index}), erlang:get({This, 'colors_pGDLightMap'})),
                    OutWriterOld_N69866 = erlang:get({This, 'colors_pGDLightMap'}),
            erlang:put({This, 'colors_pGDLightMap'}, array:set(erlang:get({local, ?MODULE, 'N67648', index}), ((((erlang:min(255, (((((Old bsr 16)) + ((erlang:get({local, ?MODULE, 'N67648', rgb}) bsr 16))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bsl 16)) bor ((erlang:min(255, (((((((Old bsr 8)) band 255)) + ((((erlang:get({local, ?MODULE, 'N67648', rgb}) bsr 8)) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bsl 8))) bor erlang:min(255, (((((Old band 255)) + ((erlang:get({local, ?MODULE, 'N67648', rgb}) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({This, 'colors_pGDLightMap'}))), allbinary_java:publish_array_update(OutWriterOld_N69866, erlang:get({This, 'colors_pGDLightMap'}), {This, 'colors_pGDLightMap'})
                    catch throw:'$continue' -> ok end,
                    erlang:put({local, ?MODULE, 'N67648', x}, ((erlang:get({local, ?MODULE, 'N67648', x}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    erlang:put({local, ?MODULE, 'N67648', index}, ((erlang:get({local, ?MODULE, 'N67648', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    erlang:put({local, ?MODULE, 'N67648', sample}, ((erlang:get({local, ?MODULE, 'N67648', sample}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    Loop();
                false -> ok end end)()
            end, allbinary_java:seq(erlang:max(0, (((Cy - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), Bottom - 1))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, 'lights_pGDLightMap'}))),
        lists:foreach(fun(Index) ->
            Pixel = array:get(Index, erlang:get({This, 'pixels_pGDLightMap'})),
            Color = array:get(Index, erlang:get({This, 'colors_pGDLightMap'})),
            OutWriterOld_N70530 = erlang:get({This, 'pixels_pGDLightMap'}),
            erlang:put({This, 'pixels_pGDLightMap'}, array:set(Index, (((16#ff000000 bor ((((((((((((Pixel bsr 16) band 255)) * ((Color bsr 16))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255)) bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor ((((((((((((Pixel bsr 8) band 255)) * (((Color bsr 8) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255)) bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor ((((((Pixel band 255)) * ((Color band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255)), erlang:get({This, 'pixels_pGDLightMap'}))), allbinary_java:publish_array_update(OutWriterOld_N70530, erlang:get({This, 'pixels_pGDLightMap'}), {This, 'pixels_pGDLightMap'})
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'pixels_pGDLightMap'})) - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N70887 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDLightMap'}), 0, erlang:get({This, 'width_pGDLightMap'}), 0, 0, erlang:get({This, 'width_pGDLightMap'}), erlang:get({This, 'height_pGDLightMap'}), false), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N70904 -> allbinary_java:out_array_back({This, 'pixels_pGDLightMap'}, OutArray_N70904) end, OutArrayCall_N70887 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67648'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

