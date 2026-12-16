#=
  
 Copyright (c) 2006 All Binary 
 All Rights Reserved. 
 Don't Duplicate or Distributed. 
 Trade Secret Information 
 For Internal Use Only 
 Confidential 
 Unpublished 
  
 Created By: Travis Berthelot 
 Date: August 6, 2006 
  
  
 Modified By         When       ? 
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.map
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.TiledLayer
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.layer.AllBinaryJ2METiledLayer
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
# java-import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.mapeditor.core.Animation
# java-import org.mapeditor.core.Frame
# java-import org.mapeditor.core.Tile
# java-import org.mapeditor.core.TileLayer
# java-import org.mapeditor.core.TileSet
# java-import org.mapeditor.core.TiledMap

# extends RaceTrackGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGeographicMap <: JObject
    map_pGDGeographicMap::Any
    animationTileIndexArray_pGDGeographicMap::Any
    startTimeFrameArray_pGDGeographicMap::Any
    currentFrameArray_pGDGeographicMap::Any
    animationArray_pGDGeographicMap::Any
    GDGeographicMap() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDGeographicMap(this::GDGeographicMap)
    
    
    
    
    
    nothing
end


function initGDGeographicMap(this::GDGeographicMap, tiledLayerFactoryInterface::jOverloadType(:AllBinaryTiledLayerFactoryInterface), tileLayer::jOverloadType(:TileLayer), cellTypeIdToGeographicMapCellType, map::jOverloadType(:TiledMap), tileSetImage::jOverloadType(:Image), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory), foregroundColor::jOverloadType(:BasicColor), backgroundColor::jOverloadType(:BasicColor), debugColor::jOverloadType(:BasicColor), customMapGeneratorBaseFactory::jOverloadType(:CustomMapGeneratorBaseFactory))
        jInitBase(:RaceTrackGeographicMap, this, AllBinary.newRaceTrackInfo(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), AllBinary.getId(tileLayer)), AllBinary.toString(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), AllBinary.getId(tileLayer))), AllBinary.newRaceTrackFrictionProperties((0 % Int32), (0 % Int32)), foregroundColor, backgroundColor, (0 % Int32), (0 % Int32), (0 % Int32)), AllBinary.newRaceTrackData(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32)), AllBinary.getTileWidth(map), AllBinary.getTileHeight(map), jDivide(AllBinary.getTileWidth(map), (4 % Int32)), jDivide(AllBinary.getTileHeight(map), (4 % Int32)), cellTypeIdToGeographicMapCellType, AllBinary.getMapArray(tileLayer)), tiledLayerFactoryInterface, AllBinary.newSimpleGeographicMapCellPositionFactory(), AllBinary.newGeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
        initFieldsGDGeographicMap(this)
        this.map_pGDGeographicMap = map
        local tileList = AllBinary.newBasicArrayListD()
        AllBinary.createAnimationTiles(this, tileList)
        local size::Int32 = AllBinary.size(tileList)
        this.animationTileIndexArray_pGDGeographicMap = jNewArray(Int32, size, Int32(0))
        this.startTimeFrameArray_pGDGeographicMap = jNewArray(Int64, size, Int64(0))
        this.currentFrameArray_pGDGeographicMap = jNewArray(Int32, size, Int32(0))
        this.animationArray_pGDGeographicMap = jNewArray(Any, size, nothing)
        AllBinary.setAnimations(this, tileList)
        nothing
end

function newGDGeographicMap(tiledLayerFactoryInterface::jOverloadType(:AllBinaryTiledLayerFactoryInterface), tileLayer::jOverloadType(:TileLayer), cellTypeIdToGeographicMapCellType, map::jOverloadType(:TiledMap), tileSetImage::jOverloadType(:Image), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory), foregroundColor::jOverloadType(:BasicColor), backgroundColor::jOverloadType(:BasicColor), debugColor::jOverloadType(:BasicColor), customMapGeneratorBaseFactory::jOverloadType(:CustomMapGeneratorBaseFactory))
    initializeJavaClass(GDGeographicMap)
    this = GDGeographicMap()
    initGDGeographicMap(this, tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory)
    this
end


function getMap(this::GDGeographicMap)
        return this.map_pGDGeographicMap
end


function createAnimationTiles(this::GDGeographicMap, tileList::jOverloadType(:BasicArrayList))
        local tileSetList = AllBinary.getTileSets(this.map_pGDGeographicMap)
        local size::Int32 = AllBinary.size(tileSetList)
        if size > (0 % Int32)
            local tileSet = nothing
            local tile = nothing
            local animation = nothing
            local tileCount::Int32 = Int32(0)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                tileSet = (AllBinary.get(tileSetList, index))
                tileCount = AllBinary.getTilecount(tileSet)
                let
                    local index2::Int32 = (0 % Int32)
                    while index2 < tileCount
                    try
                    tile = AllBinary.getTile(tileSet, index2)
                    animation = AllBinary.getAnimation(tile)
                    if animation !== staticGet_NULL_ANIMATION(Animation)
                        AllBinary.add(tileList, tile)
                    end
                    finally
                        index2 += Int32(1)
                    end
                    end
                end
                finally
                    index += Int32(1)
                end
                end
            end
        end
        nothing
end


function setAnimations(this::GDGeographicMap, tileList::jOverloadType(:BasicArrayList))
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D)
            return
        end
        local size::Int32 = AllBinary.size(tileList)
        local animationTileIndex::Int32 = Int32(0)
        local CREATING_ANIMATION_TILE = "Creating AnimationTile: "
        local tile = nothing
        local animation = nothing
        local allBinaryJ2METiledLayer = (AllBinary.getAllBinaryTiledLayer(this))
        local tiledLayer = AllBinary.getTiledLayer(allBinaryJ2METiledLayer)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            tile = (AllBinary.get(tileList, index))
            animationTileIndex = AllBinary.createAnimatedTile(tiledLayer, AllBinary.getId(tile))
            AllBinary.putF(this.logUtil, jstr(CREATING_ANIMATION_TILE) * jstr(animationTileIndex), this, this.commonStrings.PROCESS)
            animation = AllBinary.getAnimation(tile)
            this.animationArray_pGDGeographicMap[index + 1] = animation
            this.animationTileIndexArray_pGDGeographicMap[index + 1] = animationTileIndex
            AllBinary.updateCells(allBinaryJ2METiledLayer, AllBinary.getMapArray(((AllBinary.getLayer(this.map_pGDGeographicMap, (0 % Int32))))), AllBinary.getTileid(((AllBinary.get(AllBinary.getFrame(animation), (0 % Int32))))), animationTileIndex)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function update(this::GDGeographicMap)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_2D_AND_3D) || AllBinary.isFeature(features, openGLFeatureFactory.OPENGL_3D)
            return
        end
        local startTime::Int64 = AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime
        local size::Int32 = jArrayLength(this.animationArray_pGDGeographicMap)
        local animation = nothing
        local frame = nothing
        local tiledLayer = AllBinary.getTiledLayer(((AllBinary.getAllBinaryTiledLayer(this))))
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            animation = (this.animationArray_pGDGeographicMap[index + 1])
            frame = (AllBinary.get(AllBinary.getFrame(animation), this.currentFrameArray_pGDGeographicMap[index + 1]))
            if startTime - this.startTimeFrameArray_pGDGeographicMap[index + 1] > AllBinary.getDuration(frame)
                this.startTimeFrameArray_pGDGeographicMap[index + 1] = startTime
                AllBinary.setAnimatedTile(tiledLayer, this.animationTileIndexArray_pGDGeographicMap[index + 1], AllBinary.getTileid(frame))
                if this.currentFrameArray_pGDGeographicMap[index + 1] + (1 % Int32) < AllBinary.size(AllBinary.getFrame(animation))
                    this.currentFrameArray_pGDGeographicMap[index + 1] += Int32(1)
                else
                    this.currentFrameArray_pGDGeographicMap[index + 1] = (0 % Int32)
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function reset(this::GDGeographicMap)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local lastHeight::Int32 = AllBinary.getLastHeight(AllBinary.getInstance(GameTickDisplayInfoSingleton))
        local y::Int32 = jAdd(-lastHeight, AllBinary.getHeight(allBinaryTiledLayer))
        AllBinary.setPosition(allBinaryTiledLayer, (0 % Int32), -y, AllBinary.getZP(allBinaryTiledLayer))
        nothing
end


function getCellPositionAtXY(this::GDGeographicMap, x, y)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        return jSuperInvoke(AllBinary.getCellPositionAtXY, RaceTrackGeographicMap, this, jAdd(x, AllBinary.getXP(allBinaryTiledLayer)), jAdd(y, AllBinary.getYP(allBinaryTiledLayer)))
end


function getCellPositionAtXYNoThrow(this::GDGeographicMap, x, y)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        return jSuperInvoke(AllBinary.getCellPositionAtXYNoThrow, RaceTrackGeographicMap, this, jAdd(x, AllBinary.getXP(allBinaryTiledLayer)), jAdd(y, AllBinary.getYP(allBinaryTiledLayer)))
end

