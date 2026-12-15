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

using System;
using System.Linq;
using Image = javax.microedition.lcdui.Image;
using TiledLayer = javax.microedition.lcdui.game.TiledLayer;
using AllBinaryTiledLayer = org.allbinary.game.layer.AllBinaryTiledLayer;
using PlacementAllBinaryJ2METiledLayer = org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using AllBinaryTiledLayerFactoryInterface = org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface;
using RaceTrackData = org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData;
using RaceTrackInfo = org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo;
using TileLayer = org.mapeditor.core.TileLayer;
using TiledMap = org.mapeditor.core.TiledMap;

namespace org.allbinary.game.map;

public class GDTiledLayerFactory : AllBinaryTiledLayerFactoryInterface
{
    private readonly TileLayer tileLayer;
    private readonly TiledMap map;
    private readonly Image tileSetImage;
    private readonly BasicColor debugColor;
    private AllBinaryTiledLayer useAsMiniAllBinaryTiledLayerLateInit = null;
    public GDTiledLayerFactory(TileLayer tileLayer, int[] cellTypeIdToGeographicMapCellType, TiledMap map, Image tileSetImage, BasicColor debugColor)
    {
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
    }

    // throws Exception
    public virtual AllBinaryTiledLayer getInstance(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
    {
        this.useAsMiniAllBinaryTiledLayerLateInit = new PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), new TiledLayer(this.map.getWidth(), this.map.getHeight(), this.tileSetImage, ((int) (this.map.getTileWidth())), ((int) (this.map.getTileHeight()))), this.tileLayer.getMapArray(), this.debugColor.intValue());
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }

    // throws Exception
    public virtual AllBinaryTiledLayer getMiniInstance(RaceTrackData raceTrackData)
    {
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }

}

