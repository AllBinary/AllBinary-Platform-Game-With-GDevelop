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
// package org.allbinary.game.map

class GDTiledLayerFactory : JObjectBase, AllBinaryTiledLayerFactoryInterface
{
    TileLayer@ tileLayer_GDTiledLayerFactory;
    TiledMap@ map_GDTiledLayerFactory;
    Image@ tileSetImage_GDTiledLayerFactory;
    BasicColor@ debugColor_GDTiledLayerFactory;
    AllBinaryTiledLayer@ useAsMiniAllBinaryTiledLayerLateInit_GDTiledLayerFactory;
    

    GDTiledLayerFactory@ jinit_GDTiledLayerFactory(TileLayer@ tileLayer, int[]@ cellTypeIdToGeographicMapCellType, TiledMap@ map, Image@ tileSetImage, BasicColor@ debugColor)
    {
        @this.tileLayer_GDTiledLayerFactory = tileLayer;
        @this.map_GDTiledLayerFactory = map;
        @this.tileSetImage_GDTiledLayerFactory = tileSetImage;
        @this.debugColor_GDTiledLayerFactory = debugColor;
        return this;
    }
    

    AllBinaryTiledLayer@ getInstance(RaceTrackInfo@ raceTrackInfo, RaceTrackData@ raceTrackData)
    {
        auto jo1 = SmallIntegerSingletonFactory::getInstance().getAt(-1); auto jo2 = TiledLayer().jinit_TiledLayer(this.map_GDTiledLayerFactory.getWidth(), this.map_GDTiledLayerFactory.getHeight(), this.tileSetImage_GDTiledLayerFactory, (this.map_GDTiledLayerFactory.getTileWidth()), (this.map_GDTiledLayerFactory.getTileHeight())); @this.useAsMiniAllBinaryTiledLayerLateInit_GDTiledLayerFactory = PlacementAllBinaryJ2METiledLayer().jinit_PlacementAllBinaryJ2METiledLayer(jo1, jo2, this.tileLayer_GDTiledLayerFactory.getMapArray(), this.debugColor_GDTiledLayerFactory.intValue());
        return this.useAsMiniAllBinaryTiledLayerLateInit_GDTiledLayerFactory;
    }
    

    AllBinaryTiledLayer@ getMiniInstance(RaceTrackData@ raceTrackData)
    {
        return this.useAsMiniAllBinaryTiledLayerLateInit_GDTiledLayerFactory;
    }
}

