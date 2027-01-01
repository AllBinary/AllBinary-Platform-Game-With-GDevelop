/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
module org_allbinary_game_map_GDTiledLayerFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import javax_microedition_lcdui_game_TiledLayer;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_PlacementAllBinaryJ2METiledLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData;
static import org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo;
static import org_mapeditor_core_TileLayer;
static import org_mapeditor_core_TiledMap;

class GDTiledLayerFactory : JObjectBase, org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias TiledLayer = javax_microedition_lcdui_game_TiledLayer.TiledLayer;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias PlacementAllBinaryJ2METiledLayer = org_allbinary_game_layer_PlacementAllBinaryJ2METiledLayer.PlacementAllBinaryJ2METiledLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias AllBinaryTiledLayerFactoryInterface = org_allbinary_media_graphics_geography_map_racetrack_AllBinaryTiledLayerFactoryInterface.AllBinaryTiledLayerFactoryInterface;
    alias RaceTrackData = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackData.RaceTrackData;
    alias RaceTrackInfo = org_allbinary_media_graphics_geography_map_racetrack_RaceTrackInfo.RaceTrackInfo;
    alias TileLayer = org_mapeditor_core_TileLayer.TileLayer;
    alias TiledMap = org_mapeditor_core_TiledMap.TiledMap;
    private TileLayer tileLayer; alias tileLayer_jfield = tileLayer;
    private TiledMap map; alias map_jfield = map;
    private Image tileSetImage; alias tileSetImage_jfield = tileSetImage;
    private BasicColor debugColor; alias debugColor_jfield = debugColor;
    private AllBinaryTiledLayer useAsMiniAllBinaryTiledLayerLateInit; alias useAsMiniAllBinaryTiledLayerLateInit_jfield = useAsMiniAllBinaryTiledLayerLateInit;
    

    this(TileLayer tileLayer, int[] cellTypeIdToGeographicMapCellType, TiledMap map, Image tileSetImage, BasicColor debugColor)
    {
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
    }
    

    AllBinaryTiledLayer getInstance(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
    {
        this.useAsMiniAllBinaryTiledLayerLateInit = new PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), new TiledLayer(this.map.getWidth(), this.map.getHeight(), this.tileSetImage, (this.map.getTileWidth()), (this.map.getTileHeight())), this.tileLayer.getMapArray(), this.debugColor.intValue());
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
    

    AllBinaryTiledLayer getMiniInstance(RaceTrackData raceTrackData)
    {
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
}

