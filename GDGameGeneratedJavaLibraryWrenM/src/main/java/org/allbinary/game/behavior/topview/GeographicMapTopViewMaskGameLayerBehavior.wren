/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GeographicMapTopViewLayerBehavior" for GeographicMapTopViewLayerBehavior

class GeographicMapTopViewMaskGameLayerBehavior is GeographicMapTopViewLayerBehavior {
  javaClassName { "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  gravityUtil { _gravityUtil }
  gravityUtil=(value) { _gravityUtil = value }
  geographicMapBehavior { _geographicMapBehavior }
  geographicMapBehavior=(value) { _geographicMapBehavior = value }
  unsafeGeographicMapCellPositionList { _unsafeGeographicMapCellPositionList }
  unsafeGeographicMapCellPositionList=(value) { _unsafeGeographicMapCellPositionList = value }
  unsafePossibleGeographicMapCellPositionList { _unsafePossibleGeographicMapCellPositionList }
  unsafePossibleGeographicMapCellPositionList=(value) { _unsafePossibleGeographicMapCellPositionList = value }
  autoStepBlocks { _autoStepBlocks }
  autoStepBlocks=(value) { _autoStepBlocks = value }

  initZeroes_GeographicMapTopViewMaskGameLayerBehavior() {
    _logUtil = null
    _gravityUtil = null
    _geographicMapBehavior = null
    _unsafeGeographicMapCellPositionList = null
    _unsafePossibleGeographicMapCellPositionList = null
    _autoStepBlocks = false
  }
  initFields_GeographicMapTopViewMaskGameLayerBehavior() {
        _logUtil = LogUtil.getInstance()
        _gravityUtil = GravityUtil.getInstance()
        _geographicMapBehavior = MultiGeographicMapBehavior.new()
        _unsafeGeographicMapCellPositionList = BasicArrayListD.new()
        _unsafePossibleGeographicMapCellPositionList = BasicArrayListD.new()
        
  }
    
    construct new(maxGravityActionIndex, autoStepBlocks, offsetY) {
    initZeroes_GeographicMapTopViewMaskGameLayerBehavior()
        super(maxGravityActionIndex)
        initFields_GeographicMapTopViewMaskGameLayerBehavior()
        _autoStepBlocks = autoStepBlocks
    }
    

    gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (!hasSolidBlock) {
                _gravityUtil.process(velocityProperties, _gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                this.gravity()
            } else {
            }
        }
    }
    

    get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y) {
        var customGameLayer = layer
        var frame = customGameLayer.getIndexedAnimationInterface().getFrame()
        var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        var maskPoint = maskRectangle.getPoint()
        var viewPosition = customGameLayer.getViewPosition()
        var viewX = viewPosition.getX()
        var viewY = viewPosition.getY()
        var xCellPosition = ((viewX + maskPoint.getX()) + -x)
        var yCellPosition = ((viewY + maskPoint.getY()) + -y)
        var x2CellPosition = (((viewX + maskPoint.getX()) + -x) + maskRectangle.getWidth())
        var y2CellPosition = (((viewY + maskPoint.getY()) + -y) + maskRectangle.getHeight())
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
    }
    

    getLeftPosition(geographicMapInterfaceArray, layer) {
        var customGameLayer = layer
        var frame = customGameLayer.getIndexedAnimationInterface().getFrame()
        var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        var maskPoint = maskRectangle.getPoint()
        var viewPosition = customGameLayer.getViewPosition()
        var viewX = viewPosition.getX()
        var viewY = viewPosition.getY()
        var xCellPosition = (viewX + maskPoint.getX())
        var yCellPosition = ((viewY + maskPoint.getY()) + maskRectangle.getHeight())
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }
    

    getRightPosition(geographicMapInterfaceArray, layer) {
        var customGameLayer = layer
        var frame = customGameLayer.getIndexedAnimationInterface().getFrame()
        var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        var maskPoint = maskRectangle.getPoint()
        var viewPosition = customGameLayer.getViewPosition()
        var viewX = viewPosition.getX()
        var viewY = viewPosition.getY()
        var xCellPosition = ((viewX + maskPoint.getX()) + maskRectangle.getWidth())
        var yCellPosition = ((viewY + maskPoint.getY()) + maskRectangle.getHeight())
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }
    

    getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        var geographicMapCellPositionList = _unsafeGeographicMapCellPositionList
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        var geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        } else {
        }
        return geographicMapCellPosition
    }
    

    getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer) {
        _unsafePossibleGeographicMapCellPositionList.clear()
        if ((geographicMapCellPositionList.size() > 0)) {
            var size = geographicMapCellPositionList.size()
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                var possibleStepGeographicMapCellPosition = geographicMapCellPositionList.get(index)
                var tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer()
                if (((((possibleStepGeographicMapCellPosition.getColumn() > 0) && (possibleStepGeographicMapCellPosition.getRow() > 0)) && (possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns())) && (possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()))) {
                    _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    var hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if ((hasSolidBlock || hasOffMap)) {
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    } else {
                        _unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition)
                    }
                }
                }
            }
            if ((_unsafePossibleGeographicMapCellPositionList.size() > 0)) {
                return _unsafePossibleGeographicMapCellPositionList.get(0)
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }
    

    moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var topViewCharacterInterface = (layer)
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        } else {
        }
    }
    

    move(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        var geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if ((geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            return false
        } else {
            return true
        }
    }
    

    left(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        var geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer)
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1))
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            var topViewCharacterInterface = (layer)
            if (hasSolidBlock) {
                if (_autoStepBlocks) {
                    topViewCharacterInterface.leftp()
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                }
            } else {
                topViewCharacterInterface.leftp()
            }
        }
    }
    

    right(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        var geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer)
        if ((geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            var possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), (geographicMapCellPosition.getRow() - 1))
            _geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            var hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            var topViewCharacterInterface = (layer)
            if (hasSolidBlock) {
                if (_autoStepBlocks) {
                    topViewCharacterInterface.rightp()
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                }
            } else {
                topViewCharacterInterface.rightp()
            }
        }
    }
}

import "../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior" for MultiGeographicMapBehavior
import "../../../../../org/allbinary/game/physics/acceleration/GravityUtil" for GravityUtil
import "../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" for SimpleGeographicMapCellPositionFactory
import "../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

