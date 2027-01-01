% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDTiledScene
% import java.util.HashMap
% import java.util.Arrays
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDTiledScene

-module('GDTiledScene_MapData').
-allbinary_package('org.allbinary.game.layer.GDTiledScene').
-allbinary_java_name('MapData').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, layers, undefined),
    allbinary_java:init_field(This, animated, false),
    allbinary_java:init_field(This, tileSize, 0),
    ok.

'$fields'() -> [layers, animated, tileSize].


new(TileSize, Animated, Layers) when is_integer(TileSize), is_boolean(Animated), (is_tuple(Layers) orelse Layers =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TileSize, Animated, Layers),
    This.

'$init'(This, TileSize, Animated, Layers) when is_integer(TileSize), is_boolean(Animated), (is_tuple(Layers) orelse Layers =:= undefined) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65749'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65749'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65749', tokens}]] end,
        try
        erlang:put({This, tileSize}, TileSize),
        erlang:put({This, animated}, Animated),
        erlang:put({This, layers}, array:new(array:size(Layers), {default, undefined})),
        lists:foreach(fun(I) ->
            allbinary_java:took({local, ?MODULE, 'N65749', tokens}, (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):split(Target_N65893, ",") end)(array:get(I, Layers))),
            OutWriterOld_N65952 = erlang:get({This, layers}),
            erlang:put({This, layers}, array:set(I, array:new(array:size(erlang:get({local, ?MODULE, 'N65749', tokens})), {default, 0}), erlang:get({This, layers}))), allbinary_java:publish_array_update(OutWriterOld_N65952, erlang:get({This, layers}), {This, layers}),
            lists:foreach(fun(K) ->
                OutWriterOld_N66023 = erlang:get({This, layers}),
            erlang:put({This, layers}, array:set(I, allbinary_java:rc_set(K, 'Integer':parseInt(array:get(K, erlang:get({local, ?MODULE, 'N65749', tokens}))), array:get(I, erlang:get({This, layers}))), erlang:get({This, layers}))), allbinary_java:publish_array_update(OutWriterOld_N66023, erlang:get({This, layers}), {This, layers}), allbinary_java:publish_array_update(array:get(I, OutWriterOld_N66023), array:get(I, erlang:get({This, layers})), {'$element', {This, layers}, I})
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N65749', tokens})) - 1))
        end, allbinary_java:seq(0, array:size(Layers) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65749'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

