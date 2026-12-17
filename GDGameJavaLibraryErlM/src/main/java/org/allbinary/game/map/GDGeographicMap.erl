% 
%Copyright (c) 2006 All Binary 
%All Rights Reserved. 
%Don't Duplicate or Distributed. 
%Trade Secret Information 
%For Internal Use Only 
%Confidential 
%Unpublished 
% 
%Created By: Travis Berthelot 
%Date: August 6, 2006 
% 
% 
%Modified By         When       ? 
%  
% Generated Code Do Not Modify
% package org.allbinary.game.map
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.layer.AllBinaryJ2METiledLayer
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
% import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.mapeditor.core.Animation
% import org.mapeditor.core.Frame
% import org.mapeditor.core.Tile
% import org.mapeditor.core.TileLayer
% import org.mapeditor.core.TileSet
% import org.mapeditor.core.TiledMap

-module('GDGeographicMap').
-allbinary_package('org.allbinary.game.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RaceTrackGeographicMap']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RaceTrackGeographicMap', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'map_pGDGeographicMap', undefined),
    allbinary_java:init_field(This, 'animationTileIndexArray_pGDGeographicMap', undefined),
    allbinary_java:init_field(This, 'startTimeFrameArray_pGDGeographicMap', undefined),
    allbinary_java:init_field(This, 'currentFrameArray_pGDGeographicMap', undefined),
    allbinary_java:init_field(This, 'animationArray_pGDGeographicMap', undefined),
    ok.


new(TiledLayerFactoryInterface, TileLayer, CellTypeIdToGeographicMapCellType, Map, TileSetImage, GeographicMapCellTypeFactory, ForegroundColor, BackgroundColor, DebugColor, CustomMapGeneratorBaseFactory) when (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TiledLayerFactoryInterface, TileLayer, CellTypeIdToGeographicMapCellType, Map, TileSetImage, GeographicMapCellTypeFactory, ForegroundColor, BackgroundColor, DebugColor, CustomMapGeneratorBaseFactory),
    This.

'$init'(This, TiledLayerFactoryInterface, TileLayer, CellTypeIdToGeographicMapCellType, Map, TileSetImage, GeographicMapCellTypeFactory, ForegroundColor, BackgroundColor, DebugColor, CustomMapGeneratorBaseFactory) when (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
        'RaceTrackGeographicMap':'$init'(This, 'RaceTrackInfo':new((fun(Target_N66785) -> (erlang:get({Target_N66785, '$class'})):getAt(Target_N66785, (erlang:get({TileLayer, '$class'})):getId(TileLayer)) end)('SmallIntegerSingletonFactory':getInstance()), (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):toString(Target_N66828) end)((fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):getAt(Target_N66835, (erlang:get({TileLayer, '$class'})):getId(TileLayer)) end)('SmallIntegerSingletonFactory':getInstance())), 'RaceTrackFrictionProperties':new(0, 0), ForegroundColor, BackgroundColor, 0, 0, 0), 'RaceTrackData':new((fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):getAt(Target_N66945, 0) end)('SmallIntegerSingletonFactory':getInstance()), (erlang:get({Map, '$class'})):getTileWidth(Map), (erlang:get({Map, '$class'})):getTileHeight(Map), allbinary_java:divide((erlang:get({Map, '$class'})):getTileWidth(Map), 4), allbinary_java:divide((erlang:get({Map, '$class'})):getTileHeight(Map), 4), CellTypeIdToGeographicMapCellType, (erlang:get({TileLayer, '$class'})):getMapArray(TileLayer)), TiledLayerFactoryInterface, 'SimpleGeographicMapCellPositionFactory':new(), 'GeographicMapCellPositionBaseFactory':new(), GeographicMapCellTypeFactory, CustomMapGeneratorBaseFactory),
        init_fields(This),
        erlang:put({This, 'map_pGDGeographicMap'}, Map),
        TileList = 'BasicArrayListD':new(),
        (erlang:get({This, '$class'})):createAnimationTiles(This, TileList),
        Size = (erlang:get({TileList, '$class'})):size(TileList),
        erlang:put({This, 'animationTileIndexArray_pGDGeographicMap'}, array:new(Size, {default, 0})),
        erlang:put({This, 'startTimeFrameArray_pGDGeographicMap'}, array:new(Size, {default, 0})),
        erlang:put({This, 'currentFrameArray_pGDGeographicMap'}, array:new(Size, {default, 0})),
        erlang:put({This, 'animationArray_pGDGeographicMap'}, array:new(Size, {default, undefined})),
        (erlang:get({This, '$class'})):setAnimations(This, TileList).

getMap(This) ->
        erlang:get({This, 'map_pGDGeographicMap'}).

createAnimationTiles(This, TileList) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67801'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67801'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67801', tileSet}, {local, ?MODULE, 'N67801', tile}, {local, ?MODULE, 'N67801', animation}, {local, ?MODULE, 'N67801', tileCount}]] end,
        try
        TileSetList = (fun(Target_N67827) -> (erlang:get({Target_N67827, '$class'})):getTileSets(Target_N67827) end)(erlang:get({This, 'map_pGDGeographicMap'})),
        Size = (erlang:get({TileSetList, '$class'})):size(TileSetList),
        case (Size > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67801', tileSet}, undefined),
            erlang:put({local, ?MODULE, 'N67801', tile}, undefined),
            erlang:put({local, ?MODULE, 'N67801', animation}, undefined),
            erlang:put({local, ?MODULE, 'N67801', tileCount}, 0),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67801', tileSet}, (erlang:get({TileSetList, '$class'})):get(TileSetList, Index)),
                erlang:put({local, ?MODULE, 'N67801', tileCount}, (fun(Target_N68116) -> (erlang:get({Target_N68116, '$class'})):getTilecount(Target_N68116) end)(erlang:get({local, ?MODULE, 'N67801', tileSet}))),
                lists:foreach(fun(Index2) ->
                    erlang:put({local, ?MODULE, 'N67801', tile}, (fun(Target_N68157) -> (erlang:get({Target_N68157, '$class'})):getTile(Target_N68157, Index2) end)(erlang:get({local, ?MODULE, 'N67801', tileSet}))),
                    erlang:put({local, ?MODULE, 'N67801', animation}, (fun(Target_N68201) -> (erlang:get({Target_N68201, '$class'})):getAnimation(Target_N68201) end)(erlang:get({local, ?MODULE, 'N67801', tile}))),
                    case (erlang:get({local, ?MODULE, 'N67801', animation}) =/= erlang:get(allbinary_java:static_key('Animation', 'NULL_ANIMATION'))) of
                        true ->
                        (erlang:get({TileList, '$class'})):add(TileList, erlang:get({local, ?MODULE, 'N67801', tile}));
                        false -> ok
                    end
                end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N67801', tileCount}) - 1))
            end, allbinary_java:seq(0, Size - 1));
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67801'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setAnimations(This, TileList) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68469'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68469'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68469', animationTileIndex}, {local, ?MODULE, 'N68469', tile}, {local, ?MODULE, 'N68469', animation}]] end,
        try
        try
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (erlang:get({TileList, '$class'})):size(TileList),
        erlang:put({local, ?MODULE, 'N68469', animationTileIndex}, 0),
        CREATING_ANIMATION_TILE = "Creating AnimationTile: ",
        erlang:put({local, ?MODULE, 'N68469', tile}, undefined),
        erlang:put({local, ?MODULE, 'N68469', animation}, undefined),
        AllBinaryJ2METiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        TiledLayer = (erlang:get({AllBinaryJ2METiledLayer, '$class'})):getTiledLayer(AllBinaryJ2METiledLayer),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68469', tile}, (erlang:get({TileList, '$class'})):get(TileList, Index)),
            erlang:put({local, ?MODULE, 'N68469', animationTileIndex}, (erlang:get({TiledLayer, '$class'})):createAnimatedTile(TiledLayer, (fun(Target_N69030) -> (erlang:get({Target_N69030, '$class'})):getId(Target_N69030) end)(erlang:get({local, ?MODULE, 'N68469', tile})))),
            (fun(Target_N69053) -> (erlang:get({Target_N69053, '$class'})):putF(Target_N69053, allbinary_java:string_concat([CREATING_ANIMATION_TILE, erlang:get({local, ?MODULE, 'N68469', animationTileIndex})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N68469', animation}, (fun(Target_N69161) -> (erlang:get({Target_N69161, '$class'})):getAnimation(Target_N69161) end)(erlang:get({local, ?MODULE, 'N68469', tile}))),
            erlang:put({This, 'animationArray_pGDGeographicMap'}, array:set(Index, erlang:get({local, ?MODULE, 'N68469', animation}), erlang:get({This, 'animationArray_pGDGeographicMap'}))),
            erlang:put({This, 'animationTileIndexArray_pGDGeographicMap'}, array:set(Index, erlang:get({local, ?MODULE, 'N68469', animationTileIndex}), erlang:get({This, 'animationTileIndexArray_pGDGeographicMap'}))),
            (erlang:get({AllBinaryJ2METiledLayer, '$class'})):updateCells(AllBinaryJ2METiledLayer, (fun(Target_N69240) -> (erlang:get({Target_N69240, '$class'})):getMapArray(Target_N69240) end)(((fun(Target_N69253) -> (erlang:get({Target_N69253, '$class'})):getLayer(Target_N69253, 0) end)(erlang:get({This, 'map_pGDGeographicMap'})))), (fun(Target_N69290) -> (erlang:get({Target_N69290, '$class'})):getTileid(Target_N69290) end)(((fun(Target_N69303) -> (erlang:get({Target_N69303, '$class'})):get(Target_N69303, 0) end)((fun(Target_N69310) -> (erlang:get({Target_N69310, '$class'})):getFrame(Target_N69310) end)(erlang:get({local, ?MODULE, 'N68469', animation}))))), erlang:get({local, ?MODULE, 'N68469', animationTileIndex}))
        end, allbinary_java:seq(0, Size - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68469'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

update(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69466'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69466'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69466', animation}, {local, ?MODULE, 'N69466', frame}]] end,
        try
        try
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        StartTime = erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime}),
        Size = array:size(erlang:get({This, 'animationArray_pGDGeographicMap'})),
        erlang:put({local, ?MODULE, 'N69466', animation}, undefined),
        erlang:put({local, ?MODULE, 'N69466', frame}, undefined),
        TiledLayer = (fun(Target_N69838) -> (erlang:get({Target_N69838, '$class'})):getTiledLayer(Target_N69838) end)(((erlang:get({This, '$class'})):getAllBinaryTiledLayer(This))),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69466', animation}, array:get(Index, erlang:get({This, 'animationArray_pGDGeographicMap'}))),
            erlang:put({local, ?MODULE, 'N69466', frame}, (fun(Target_N69967) -> (erlang:get({Target_N69967, '$class'})):get(Target_N69967, array:get(Index, erlang:get({This, 'currentFrameArray_pGDGeographicMap'}))) end)((fun(Target_N69974) -> (erlang:get({Target_N69974, '$class'})):getFrame(Target_N69974) end)(erlang:get({local, ?MODULE, 'N69466', animation})))),
            case ((StartTime - array:get(Index, erlang:get({This, 'startTimeFrameArray_pGDGeographicMap'}))) > (fun(Target_N70071) -> (erlang:get({Target_N70071, '$class'})):getDuration(Target_N70071) end)(erlang:get({local, ?MODULE, 'N69466', frame}))) of
                true ->
                erlang:put({This, 'startTimeFrameArray_pGDGeographicMap'}, array:set(Index, StartTime, erlang:get({This, 'startTimeFrameArray_pGDGeographicMap'}))),
                (erlang:get({TiledLayer, '$class'})):setAnimatedTile(TiledLayer, array:get(Index, erlang:get({This, 'animationTileIndexArray_pGDGeographicMap'})), (fun(Target_N70180) -> (erlang:get({Target_N70180, '$class'})):getTileid(Target_N70180) end)(erlang:get({local, ?MODULE, 'N69466', frame}))),
                case ((array:get(Index, erlang:get({This, 'currentFrameArray_pGDGeographicMap'})) + 1) < (fun(Target_N70238) -> (erlang:get({Target_N70238, '$class'})):size(Target_N70238) end)((fun(Target_N70245) -> (erlang:get({Target_N70245, '$class'})):getFrame(Target_N70245) end)(erlang:get({local, ?MODULE, 'N69466', animation})))) of
                    true ->
                    erlang:put({This, 'currentFrameArray_pGDGeographicMap'}, array:set(Index, array:get(Index, erlang:get({This, 'currentFrameArray_pGDGeographicMap'})) + 1, erlang:get({This, 'currentFrameArray_pGDGeographicMap'})));
                    false ->
                    erlang:put({This, 'currentFrameArray_pGDGeographicMap'}, array:set(Index, 0, erlang:get({This, 'currentFrameArray_pGDGeographicMap'})))
                end;
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69466'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

reset(This) ->
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        LastHeight = (fun(Target_N70503) -> (erlang:get({Target_N70503, '$class'})):getLastHeight(Target_N70503) end)('GameTickDisplayInfoSingleton':getInstance()),
        Y = ((-LastHeight) + (erlang:get({AllBinaryTiledLayer, '$class'})):getHeight(AllBinaryTiledLayer)),
        (erlang:get({AllBinaryTiledLayer, '$class'})):setPosition(AllBinaryTiledLayer, 0, (-Y), (erlang:get({AllBinaryTiledLayer, '$class'})):getZP(AllBinaryTiledLayer)).

% throws Exception
getCellPositionAtXY(This, X, Y) when is_integer(X), is_integer(Y) ->
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        'RaceTrackGeographicMap':getCellPositionAtXY(This, (X + (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)), (Y + (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)));
getCellPositionAtXY(This, Argument1, Argument2) ->
    'RaceTrackGeographicMap':getCellPositionAtXY(This, Argument1, Argument2).

getCellPositionAtXYNoThrow(This, X, Y) when is_integer(X), is_integer(Y) ->
        AllBinaryTiledLayer = (erlang:get({This, '$class'})):getAllBinaryTiledLayer(This),
        'RaceTrackGeographicMap':getCellPositionAtXYNoThrow(This, (X + (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)), (Y + (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)));
getCellPositionAtXYNoThrow(This, Argument1, Argument2) ->
    'RaceTrackGeographicMap':getCellPositionAtXYNoThrow(This, Argument1, Argument2).

