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
package org.allbinary.game.map;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData;
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo;
import org.mapeditor.core.TileLayer;
import org.mapeditor.core.TiledMap;

class GDTiledLayerFactory implements AllBinaryTiledLayerFactoryInterface {
    private final tileLayer : TileLayer;
    private final map : TiledMap;
    private final tileSetImage : Image;
    private final debugColor : BasicColor;
    private var useAsMiniAllBinaryTiledLayerLateInit : AllBinaryTiledLayer = null;
    public function new(tileLayer : TileLayer, cellTypeIdToGeographicMapCellType : haxe.ds.Vector<Int>, map : TiledMap, tileSetImage : Image, debugColor : BasicColor) {
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
    }

    // throws Exception
    public function getInstanceFor(raceTrackInfo : RaceTrackInfo, raceTrackData : RaceTrackData) : AllBinaryTiledLayer {
        this.useAsMiniAllBinaryTiledLayerLateInit = new PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), new TiledLayer(this.map.getWidth(), this.map.getHeight(), this.tileSetImage, jre.lang.JavaNumber.toInt((this.map.getTileWidth())), jre.lang.JavaNumber.toInt((this.map.getTileHeight()))), this.tileLayer.getMapArray(), jre.lang.JavaObject.intValue(this.debugColor));
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }

    // throws Exception
    public function getMiniInstance(raceTrackData : RaceTrackData) : AllBinaryTiledLayer {
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }

}

