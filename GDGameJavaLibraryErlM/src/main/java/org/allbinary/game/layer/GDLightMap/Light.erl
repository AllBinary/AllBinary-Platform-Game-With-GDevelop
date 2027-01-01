% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDLightMap
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.GDLightMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage

-module('Light').
-allbinary_package('org.allbinary.game.layer.GDLightMap').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, layer, undefined),
    allbinary_java:init_field(This, textured, false),
    allbinary_java:init_field(This, radius, 0),
    allbinary_java:init_field(This, tint, undefined),
    allbinary_java:init_field(This, ray, undefined),
    erlang:put({This,reach}, array:new(erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')), {default, 0.0})),
    erlang:put({This,dx}, array:new(erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')), {default, 0.0})),
    erlang:put({This,dy}, array:new(erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')), {default, 0.0})),
    ok.

'$fields'() -> [layer, textured, radius, tint, ray, reach, dx, dy].


new(Layer, Radius, Red, Green, Blue, Texture) when is_integer(Radius), is_integer(Red), is_integer(Green), is_integer(Blue), (is_list(Texture) orelse Texture =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layer, Radius, Red, Green, Blue, Texture),
    This.

'$init'(This, Layer, Radius, Red, Green, Blue, Texture) when is_integer(Radius), is_integer(Red), is_integer(Green), is_integer(Blue), (is_list(Texture) orelse Texture =:= undefined) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66078'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66078'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66078', width}, {local, ?MODULE, 'N66078', height}, {local, ?MODULE, 'N66078', source}]] end,
        try
        allbinary_java:rput({This, layer}, Layer),
        erlang:put({This, textured}, (not (Texture =:= ""))),
        erlang:put({This, radius}, Radius),
        Side = (((Radius * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({This, tint}, array:new((((Side * Side) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({This, ray}, array:new((((Side * Side) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        erlang:put({local, ?MODULE, 'N66078', width}, 1),
        erlang:put({local, ?MODULE, 'N66078', height}, 1),
        erlang:put({local, ?MODULE, 'N66078', source}, array:from_list([(-1)])),
        case (not (Texture =:= "")) of
            true ->
            Image = 'GDWorldImage':load(Texture),
            erlang:put({local, ?MODULE, 'N66078', width}, (erlang:get({Image, '$class'})):getWidth(Image)),
            erlang:put({local, ?MODULE, 'N66078', height}, (erlang:get({Image, '$class'})):getHeight(Image)),
            erlang:put({local, ?MODULE, 'N66078', source}, array:new((((erlang:get({local, ?MODULE, 'N66078', width}) * erlang:get({local, ?MODULE, 'N66078', height})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66667 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({local, ?MODULE, 'N66078', source}), 0, erlang:get({local, ?MODULE, 'N66078', width}), 0, 0, erlang:get({local, ?MODULE, 'N66078', width}), erlang:get({local, ?MODULE, 'N66078', height})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66684 -> allbinary_java:out_array_back({local, ?MODULE, 'N66078', source}, OutArray_N66684) end, OutArrayCall_N66667 end;
            false -> ok
        end,
        lists:foreach(fun(I) ->
            OutWriterOld_N66745 = erlang:get({This, dx}),
            erlang:put({This, dx}, array:set(I, math:cos((I * erlang:get(allbinary_java:static_key('GDLightMap', 'ANGLE')))), erlang:get({This, dx}))), allbinary_java:publish_array_update(OutWriterOld_N66745, erlang:get({This, dx}), {This, dx}),
            OutWriterOld_N66825 = erlang:get({This, dy}),
            erlang:put({This, dy}, array:set(I, math:sin((I * erlang:get(allbinary_java:static_key('GDLightMap', 'ANGLE')))), erlang:get({This, dy}))), allbinary_java:publish_array_update(OutWriterOld_N66825, erlang:get({This, dy}), {This, dy})
        end, allbinary_java:seq(0, erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')) - 1)),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                try
                Index = ((((Y * Side) + X) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Distance = allbinary_java:math_hypot((((X - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case (Distance >= float(Radius)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Angle = math:atan2((((Y - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((X - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                OutWriterOld_N67276 = erlang:get({This, ray}),
            erlang:put({This, ray}, array:set(Index, trunc(((trunc(erlang:round((Angle / erlang:get(allbinary_java:static_key('GDLightMap', 'ANGLE'))))) band ((erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')) - 1))))), erlang:get({This, ray}))), allbinary_java:publish_array_update(OutWriterOld_N67276, erlang:get({This, ray}), {This, ray}),
                Pixel = array:get((((((((((Y * erlang:get({local, ?MODULE, 'N66078', height})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div Side)) * erlang:get({local, ?MODULE, 'N66078', width})) + ((((X * erlang:get({local, ?MODULE, 'N66078', width})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div Side)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N66078', source})),
                Strength = (((((1.0 - (Distance / float(Radius)))) * float(((((Pixel) band 16#FFFFFFFF) bsr (24))))) * float(((Pixel band 255)))) / 65025.0),
                OutWriterOld_N67667 = erlang:get({This, tint}),
            erlang:put({This, tint}, array:set(Index, ((((((allbinary_java:d2i(((float(Red) * Strength))) bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((((allbinary_java:d2i(((float(Green) * Strength))) bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor allbinary_java:d2i(((float(Blue) * Strength)))), erlang:get({This, tint}))), allbinary_java:publish_array_update(OutWriterOld_N67667, erlang:get({This, tint}), {This, tint})
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, Side - 1))
        end, allbinary_java:seq(0, Side - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66078'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

shadow(This, Points) when (is_tuple(Points) orelse Points =:= undefined) ->
        X = (fun(Target_N68138) -> (erlang:get({Target_N68138, '$class'})):getXP(Target_N68138) end)(erlang:get({This, layer})),
        Y = (fun(Target_N68187) -> (erlang:get({Target_N68187, '$class'})):getYP(Target_N68187) end)(erlang:get({This, layer})),
        lists:foreach(fun(I) ->
            J = (((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem array:size(Points)),
            Ax = (array:get(I, Points) - float(X)),
            Ay = (array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points) - float(Y)),
            Ex = (array:get(J, Points) - array:get(I, Points)),
            Ey = (array:get((((J + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points) - array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points)),
            Cross = ((Ax * Ey) - (Ay * Ex)),
            lists:foreach(fun(RayIndex) ->
                try
                Determinant = ((array:get(RayIndex, erlang:get({This, dx})) * Ey) - (array:get(RayIndex, erlang:get({This, dy})) * Ex)),
                case (erlang:abs(Determinant) < 0.000001) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Distance = (Cross / Determinant),
                case ((Distance < 0.0) orelse ((Distance * Distance) >= array:get(RayIndex, erlang:get({This, reach})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Position = ((((Ax * array:get(RayIndex, erlang:get({This, dy}))) - (Ay * array:get(RayIndex, erlang:get({This, dx}))))) / Determinant),
                case ((Position >= 0.0) andalso (Position =< 1.0)) of
                    true ->
                    OutWriterOld_N69153 = erlang:get({This, reach}),
            erlang:put({This, reach}, array:set(RayIndex, (Distance * Distance), erlang:get({This, reach}))), allbinary_java:publish_array_update(OutWriterOld_N69153, erlang:get({This, reach}), {This, reach});
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, erlang:get(allbinary_java:static_key('GDLightMap', 'RAYS')) - 1))
        end, allbinary_java:seq(0, array:size(Points) - 1, 2)).

