% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.map
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
% import org.mapeditor.core.TileLayer
% import org.mapeditor.core.TiledMap

-module('GDTiledLayerFactory').
-allbinary_package('org.allbinary.game.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinaryTiledLayerFactoryInterface
-allbinary_implements(['AllBinaryTiledLayerFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, 'tileLayer_pGDTiledLayerFactory', undefined),
    allbinary_java:init_field(This, 'map_pGDTiledLayerFactory', undefined),
    allbinary_java:init_field(This, 'tileSetImage_pGDTiledLayerFactory', undefined),
    allbinary_java:init_field(This, 'debugColor_pGDTiledLayerFactory', undefined),
    allbinary_java:init_field(This, 'useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory', undefined),
    ok.


new(TileLayer, CellTypeIdToGeographicMapCellType, Map, TileSetImage, DebugColor) when (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TileLayer, CellTypeIdToGeographicMapCellType, Map, TileSetImage, DebugColor),
    This.

'$init'(This, TileLayer, CellTypeIdToGeographicMapCellType, Map, TileSetImage, DebugColor) when (is_tuple(CellTypeIdToGeographicMapCellType) orelse CellTypeIdToGeographicMapCellType =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'tileLayer_pGDTiledLayerFactory'}, TileLayer),
        erlang:put({This, 'map_pGDTiledLayerFactory'}, Map),
        erlang:put({This, 'tileSetImage_pGDTiledLayerFactory'}, TileSetImage),
        erlang:put({This, 'debugColor_pGDTiledLayerFactory'}, DebugColor).

% throws Exception
getInstance(This, RaceTrackInfo, RaceTrackData) ->
        erlang:put({This, 'useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory'}, 'PlacementAllBinaryJ2METiledLayer':new((fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):getAt(Target_N66424, (-1)) end)('SmallIntegerSingletonFactory':getInstance()), 'TiledLayer':new((fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):getWidth(Target_N66473) end)(erlang:get({This, 'map_pGDTiledLayerFactory'})), (fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):getHeight(Target_N66492) end)(erlang:get({This, 'map_pGDTiledLayerFactory'})), erlang:get({This, 'tileSetImage_pGDTiledLayerFactory'}), trunc(((fun(Target_N66528) -> (erlang:get({Target_N66528, '$class'})):getTileWidth(Target_N66528) end)(erlang:get({This, 'map_pGDTiledLayerFactory'})))), trunc(((fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):getTileHeight(Target_N66559) end)(erlang:get({This, 'map_pGDTiledLayerFactory'}))))), (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):getMapArray(Target_N66586) end)(erlang:get({This, 'tileLayer_pGDTiledLayerFactory'})), (fun(Target_N66605) -> (erlang:get({Target_N66605, '$class'})):intValue(Target_N66605) end)(erlang:get({This, 'debugColor_pGDTiledLayerFactory'})))),
        erlang:get({This, 'useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory'}).

% throws Exception
getMiniInstance(This, RaceTrackData) ->
        erlang:get({This, 'useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory'}).

