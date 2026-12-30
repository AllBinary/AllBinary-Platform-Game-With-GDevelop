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

::GDTiledLayerFactory <- class(::JObject) {
    static jclassname = "GDTiledLayerFactory";
    static jpackage = "org.allbinary.game.map";
    static jinterfaces = " AllBinaryTiledLayerFactoryInterface ";
    tileLayer = null;
    map = null;
    tileSetImage = null;
    debugColor = null;
    useAsMiniAllBinaryTiledLayerLateInit = null;

    function initFields_GDTiledLayerFactory() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GDTiledLayerFactory_5(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDTiledLayerFactory();
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
        return this;
    }
    

    function getInstance_2(raceTrackInfo, raceTrackData) {
        this.useAsMiniAllBinaryTiledLayerLateInit = ::PlacementAllBinaryJ2METiledLayer().jinit_PlacementAllBinaryJ2METiledLayer_4(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(::jint(-1)), ::TiledLayer().jinit_TiledLayer_5(this.map.getWidth_0(), this.map.getHeight_0(), this.tileSetImage, ::jint((this.map.getTileWidth_0())), ::jint((this.map.getTileHeight_0()))), this.tileLayer.getMapArray_0(), ::jcall(this.debugColor, "intValue_0"));
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
    

    function getMiniInstance_1(raceTrackData) {
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
}


