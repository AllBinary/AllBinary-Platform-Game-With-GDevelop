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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.map

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/javax/microedition/lcdui/game/TiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryTiledLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/logic/math/SmallIntegerSingletonFactory.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.dart';
import 'package:allbinary/org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.dart';
import 'package:allbinary/org/mapeditor/core/TileLayer.dart';
import 'package:allbinary/org/mapeditor/core/TiledMap.dart';

class GDTiledLayerFactory implements AllBinaryTiledLayerFactoryInterface {
    late TileLayer tileLayer;
    late TiledMap map;
    late Image tileSetImage;
    late BasicColor debugColor;
    late AllBinaryTiledLayer useAsMiniAllBinaryTiledLayerLateInit;

    // Java field initializers run after the base constructor
    void initFieldsGDTiledLayerFactory() {
    
    
    
    
    
    }
    

    GDTiledLayerFactory(TileLayer tileLayer, List<int> cellTypeIdToGeographicMapCellType, TiledMap map, Image tileSetImage, BasicColor debugColor) {
        this.initFieldsGDTiledLayerFactory();
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
    }
    

    @override
    AllBinaryTiledLayer getInstance2(covariant RaceTrackInfo raceTrackInfo, covariant RaceTrackData raceTrackData) {
        this.useAsMiniAllBinaryTiledLayerLateInit = PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), TiledLayer(this.map.getWidth(), this.map.getHeight(), this.tileSetImage, (this.map.getTileWidth()), (this.map.getTileHeight())), this.tileLayer.getMapArray(), this.debugColor.intValue());
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
    

    @override
    AllBinaryTiledLayer getMiniInstance(covariant RaceTrackData raceTrackData) {
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
}

