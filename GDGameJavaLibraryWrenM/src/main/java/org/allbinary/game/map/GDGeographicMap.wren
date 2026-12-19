/*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.map

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap" for RaceTrackGeographicMap

class GDGeographicMap is RaceTrackGeographicMap {
  javaClassName { "org.allbinary.game.map.GDGeographicMap" }

  map { _map }
  map=(value) { _map = value }
  animationTileIndexArray { _animationTileIndexArray }
  animationTileIndexArray=(value) { _animationTileIndexArray = value }
  startTimeFrameArray { _startTimeFrameArray }
  startTimeFrameArray=(value) { _startTimeFrameArray = value }
  currentFrameArray { _currentFrameArray }
  currentFrameArray=(value) { _currentFrameArray = value }
  animationArray { _animationArray }
  animationArray=(value) { _animationArray = value }

  initZeroes_GDGeographicMap() {
    _map = null
    _animationTileIndexArray = null
    _startTimeFrameArray = null
    _currentFrameArray = null
    _animationArray = null
  }
  initFields_GDGeographicMap() {
        
        
        
        
        
  }
    
    construct new(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory) {
    initZeroes_GDGeographicMap()
        super(RaceTrackInfo.new(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), JR.objectString(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId())), RaceTrackFrictionProperties.new(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData.new(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), (map.getTileWidth() / 4), (map.getTileHeight() / 4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory.new(), GeographicMapCellPositionBaseFactory.new(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
        initFields_GDGeographicMap()
        _map = map
        var tileList = BasicArrayListD.new()
        this.createAnimationTiles(tileList)
        var size = tileList.size()
        _animationTileIndexArray = List.filled(size, 0)
        _startTimeFrameArray = List.filled(size, 0)
        _currentFrameArray = List.filled(size, 0)
        _animationArray = List.filled(size, null)
        this.setAnimations(tileList)
    }
    

    getMap() {
        return _map
    }
    

    createAnimationTiles(tileList) {
        var tileSetList = _map.getTileSets()
        var size = tileSetList.size()
        if ((size > 0)) {
            var tileSet = null
            var tile = null
            var animation = null
            var tileCount = 0
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                tileSet = tileSetList.get(index)
                tileCount = tileSet.getTilecount()
                if (true) {
                    var index2 = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            index2 = JR.i32(index2 + 1)
                        }
                        jfirst = false
                        if (!((index2 < tileCount))) break
                    tile = tileSet.getTile(index2)
                    animation = tile.getAnimation()
                    if ((animation != Animation.NULL_ANIMATION)) {
                        tileList.add(tile)
                    }
                    }
                }
                }
            }
        }
    }
    

    setAnimations(tileList) {
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            return
        }
        var size = tileList.size()
        var animationTileIndex = 0
        var CREATING_ANIMATION_TILE = "Creating AnimationTile: "
        var tile = null
        var animation = null
        var allBinaryJ2METiledLayer = this.getAllBinaryTiledLayer()
        var tiledLayer = allBinaryJ2METiledLayer.getTiledLayer()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            tile = tileList.get(index)
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId())
            this.logUtil.putF(JR.str(CREATING_ANIMATION_TILE) + JR.str(animationTileIndex), this, this.commonStrings.PROCESS)
            animation = tile.getAnimation()
            _animationArray[index] = animation
            _animationTileIndexArray[index] = animationTileIndex
            allBinaryJ2METiledLayer.updateCells((_map.getLayer(0)).getMapArray(), (animation.getFrame().get(0)).getTileid(), animationTileIndex)
            }
        }
    }
    

    update() {
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            return
        }
        var startTime = GameTickTimeDelayHelperFactory.getInstance().startTime
        var size = _animationArray.count
        var animation = null
        var frame = null
        var tiledLayer = (this.getAllBinaryTiledLayer()).getTiledLayer()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            animation = _animationArray[index]
            frame = animation.getFrame().get(_currentFrameArray[index])
            if ((JR.i32(startTime - _startTimeFrameArray[index]) > frame.getDuration())) {
                _startTimeFrameArray[index] = startTime
                tiledLayer.setAnimatedTile(_animationTileIndexArray[index], frame.getTileid())
                if ((JR.i32(_currentFrameArray[index] + 1) < animation.getFrame().size())) {
                    _currentFrameArray[index] = JR.i32(_currentFrameArray[index] + 1)
                } else {
                    _currentFrameArray[index] = 0
                }
            }
            }
        }
    }
    

    reset() {
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        var lastHeight = GameTickDisplayInfoSingleton.getInstance().getLastHeight()
        var y = (-lastHeight + allBinaryTiledLayer.getHeight())
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP())
    }
    

    getCellPositionAtXY(x, y) {
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        return super.getCellPositionAtXY((x + allBinaryTiledLayer.getXP()), (y + allBinaryTiledLayer.getYP()))
    }
    

    getCellPositionAtXYNoThrow(x, y) {
        var allBinaryTiledLayer = this.getAllBinaryTiledLayer()
        return super.getCellPositionAtXYNoThrow((x + allBinaryTiledLayer.getXP()), (y + allBinaryTiledLayer.getYP()))
    }
}

import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" for GameTickDisplayInfoSingleton
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" for GeographicMapCellPositionBaseFactory
import "../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData" for RaceTrackData
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties" for RaceTrackFrictionProperties
import "../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo" for RaceTrackInfo
import "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" for GameTickTimeDelayHelperFactory
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
import "../../../../org/mapeditor/core/Animation" for Animation

