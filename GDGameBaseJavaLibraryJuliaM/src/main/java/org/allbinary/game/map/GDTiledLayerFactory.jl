#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.map
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.TiledLayer
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
# java-import org.mapeditor.core.TileLayer
# java-import org.mapeditor.core.TiledMap
# java-interfaces GDTiledLayerFactory AllBinaryTiledLayerFactoryInterface

mutable struct GDTiledLayerFactory <: JObject
    tileLayer_pGDTiledLayerFactory::Any
    map_pGDTiledLayerFactory::Any
    tileSetImage_pGDTiledLayerFactory::Any
    debugColor_pGDTiledLayerFactory::Any
    useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory::Any
    GDTiledLayerFactory() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDTiledLayerFactory(this::GDTiledLayerFactory)
    
    
    
    
    
    nothing
end


function initGDTiledLayerFactory(this::GDTiledLayerFactory, tileLayer::jOverloadType(:TileLayer), cellTypeIdToGeographicMapCellType, map::jOverloadType(:TiledMap), tileSetImage::jOverloadType(:Image), debugColor::jOverloadType(:BasicColor))
        initFieldsGDTiledLayerFactory(this)
        this.tileLayer_pGDTiledLayerFactory = tileLayer
        this.map_pGDTiledLayerFactory = map
        this.tileSetImage_pGDTiledLayerFactory = tileSetImage
        this.debugColor_pGDTiledLayerFactory = debugColor
        nothing
end

function newGDTiledLayerFactory(tileLayer::jOverloadType(:TileLayer), cellTypeIdToGeographicMapCellType, map::jOverloadType(:TiledMap), tileSetImage::jOverloadType(:Image), debugColor::jOverloadType(:BasicColor))
    initializeJavaClass(GDTiledLayerFactory)
    this = GDTiledLayerFactory()
    initGDTiledLayerFactory(this, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor)
    this
end


function getInstance(this::GDTiledLayerFactory, raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData))
        this.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory = AllBinary.newPlacementAllBinaryJ2METiledLayer(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), -(1 % Int32)), AllBinary.newTiledLayer(AllBinary.getWidth(this.map_pGDTiledLayerFactory), AllBinary.getHeight(this.map_pGDTiledLayerFactory), this.tileSetImage_pGDTiledLayerFactory, jNarrow(Int32, (AllBinary.getTileWidth(this.map_pGDTiledLayerFactory))), jNarrow(Int32, (AllBinary.getTileHeight(this.map_pGDTiledLayerFactory)))), AllBinary.getMapArray(this.tileLayer_pGDTiledLayerFactory), AllBinary.intValue(this.debugColor_pGDTiledLayerFactory))
        return this.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory
end


function getMiniInstance(this::GDTiledLayerFactory, raceTrackData::jOverloadType(:RaceTrackData))
        return this.useAsMiniAllBinaryTiledLayerLateInit_pGDTiledLayerFactory
end

