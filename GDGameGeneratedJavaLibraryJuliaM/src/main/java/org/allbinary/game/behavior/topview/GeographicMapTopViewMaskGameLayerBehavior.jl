#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
# java-import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.layer.GDCustomGameLayer
# java-import org.allbinary.game.physics.acceleration.GravityUtil
# java-import org.allbinary.game.physics.velocity.VelocityProperties
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.view.ViewPositionBase

# extends GeographicMapTopViewLayerBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapTopViewMaskGameLayerBehavior <: JObject
    logUtil::Any
    gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior::Any
    geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior::Any
    unsafeGeographicMapCellPositionList::Any
    unsafePossibleGeographicMapCellPositionList::Any
    autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior::Bool
    GeographicMapTopViewMaskGameLayerBehavior() = new(nothing, nothing, nothing, nothing, nothing, false)
end


function initFieldsGeographicMapTopViewMaskGameLayerBehavior(this::GeographicMapTopViewMaskGameLayerBehavior)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior = AllBinary.getInstance(GravityUtil)
    this.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior = AllBinary.newMultiGeographicMapBehavior()
    this.unsafeGeographicMapCellPositionList = AllBinary.newBasicArrayListD()
    this.unsafePossibleGeographicMapCellPositionList = AllBinary.newBasicArrayListD()
    
    nothing
end


function initGeographicMapTopViewMaskGameLayerBehavior(this::GeographicMapTopViewMaskGameLayerBehavior, maxGravityActionIndex, autoStepBlocks, offsetY)
        jInitBase(:GeographicMapTopViewLayerBehavior, this, maxGravityActionIndex)
        initFieldsGeographicMapTopViewMaskGameLayerBehavior(this)
        this.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior = autoStepBlocks
        nothing
end

function newGeographicMapTopViewMaskGameLayerBehavior(maxGravityActionIndex, autoStepBlocks, offsetY)
    initializeJavaClass(GeographicMapTopViewMaskGameLayerBehavior)
    this = GeographicMapTopViewMaskGameLayerBehavior()
    initGeographicMapTopViewMaskGameLayerBehavior(this, maxGravityActionIndex, autoStepBlocks, offsetY)
    this
end


function gravity(this::GeographicMapTopViewMaskGameLayerBehavior, velocityProperties::jOverloadType(:VelocityProperties), geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            AllBinary.getCellTypeAt(this.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            if !hasSolidBlock
                AllBinary.process(this.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior, velocityProperties, this.gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior.GAME_GRAVITY_VELOCITY)
                AllBinary.limitXYToForwardAndReverseMaxVelocity(velocityProperties)
                AllBinary.gravity(this)
            else
                nothing
            end
        end
        nothing
end


function get(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellPositionList::jOverloadType(:BasicArrayList), layer::jOverloadType(:AllBinaryLayer), x, y)
        local customGameLayer = (layer)
        local frame::Int32 = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(customGameLayer))
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
        local maskPoint = AllBinary.getPoint(maskRectangle)
        local viewPosition = AllBinary.getViewPosition(customGameLayer)
        local viewX::Int32 = AllBinary.getX(viewPosition)
        local viewY::Int32 = AllBinary.getY(viewPosition)
        local xCellPosition::Int32 = jAdd(jAdd(viewX, AllBinary.getX(maskPoint)), -x)
        local yCellPosition::Int32 = jAdd(jAdd(viewY, AllBinary.getY(maskPoint)), -y)
        local x2CellPosition::Int32 = jAdd(jAdd(jAdd(viewX, AllBinary.getX(maskPoint)), -x), AllBinary.getWidth(maskRectangle))
        local y2CellPosition::Int32 = jAdd(jAdd(jAdd(viewY, AllBinary.getY(maskPoint)), -y), AllBinary.getHeight(maskRectangle))
        return AllBinary.getCellPositionAtNoThrow(geographicMapInterfaceArray[(0 % Int32) + 1], xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
end


function getLeftPosition(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, layer::jOverloadType(:AllBinaryLayer))
        local customGameLayer = (layer)
        local frame::Int32 = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(customGameLayer))
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
        local maskPoint = AllBinary.getPoint(maskRectangle)
        local viewPosition = AllBinary.getViewPosition(customGameLayer)
        local viewX::Int32 = AllBinary.getX(viewPosition)
        local viewY::Int32 = AllBinary.getY(viewPosition)
        local xCellPosition::Int32 = jAdd(viewX, AllBinary.getX(maskPoint))
        local yCellPosition::Int32 = jAdd(jAdd(viewY, AllBinary.getY(maskPoint)), AllBinary.getHeight(maskRectangle))
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[(0 % Int32) + 1], xCellPosition, yCellPosition)
end


function getRightPosition(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, layer::jOverloadType(:AllBinaryLayer))
        local customGameLayer = (layer)
        local frame::Int32 = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(customGameLayer))
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation + 1][frame + 1]
        local maskPoint = AllBinary.getPoint(maskRectangle)
        local viewPosition = AllBinary.getViewPosition(customGameLayer)
        local viewX::Int32 = AllBinary.getX(viewPosition)
        local viewY::Int32 = AllBinary.getY(viewPosition)
        local xCellPosition::Int32 = jAdd(jAdd(viewX, AllBinary.getX(maskPoint)), AllBinary.getWidth(maskRectangle))
        local yCellPosition::Int32 = jAdd(jAdd(viewY, AllBinary.getY(maskPoint)), AllBinary.getHeight(maskRectangle))
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[(0 % Int32) + 1], xCellPosition, yCellPosition)
end


function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties::jOverloadType(:VelocityProperties), layer::jOverloadType(:AllBinaryLayer), x, y)
        local geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList
        AllBinary.get(this, geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        local geographicMapCellPosition = AllBinary.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        else
            nothing
        end
        return geographicMapCellPosition
end


function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList::jOverloadType(:BasicArrayList), velocityProperties::jOverloadType(:VelocityProperties), layer::jOverloadType(:AllBinaryLayer))
        AllBinary.clear(this.unsafePossibleGeographicMapCellPositionList)
        if AllBinary.size(geographicMapCellPositionList) > (0 % Int32)
            local size::Int32 = AllBinary.size(geographicMapCellPositionList)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                local possibleStepGeographicMapCellPosition = (AllBinary.get(geographicMapCellPositionList, index))
                local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterfaceArray[(0 % Int32) + 1])
                if AllBinary.getColumn(possibleStepGeographicMapCellPosition) > (0 % Int32) && AllBinary.getRow(possibleStepGeographicMapCellPosition) > (0 % Int32) && AllBinary.getColumn(possibleStepGeographicMapCellPosition) < AllBinary.getColumns(tiledLayer) && AllBinary.getRow(possibleStepGeographicMapCellPosition) < AllBinary.getRows(tiledLayer)
                    AllBinary.getCellTypeAt(this.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
                    local hasOffMap::Bool = AllBinary.isOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if hasSolidBlock || hasOffMap
                        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                    else
                        AllBinary.add(this.unsafePossibleGeographicMapCellPositionList, possibleStepGeographicMapCellPosition)
                    end
                end
                finally
                    index += Int32(1)
                end
                end
            end
            if AllBinary.size(this.unsafePossibleGeographicMapCellPositionList) > (0 % Int32)
                return (AllBinary.get(this.unsafePossibleGeographicMapCellPositionList, (0 % Int32)))
            end
        else
            nothing
        end
        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
end


function moveAndLand(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), velocityProperties::jOverloadType(:VelocityProperties), layer::jOverloadType(:AllBinaryLayer), x, y)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local topViewCharacterInterface = ((layer))
            AllBinary.terrainMove(topViewCharacterInterface, geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else
            nothing
        end
        nothing
end


function move(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties::jOverloadType(:VelocityProperties), layer::jOverloadType(:AllBinaryLayer), x, y)
        local geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        AllBinary.moveAndLand(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return false
        else
            return true
        end
end


function left(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties::jOverloadType(:VelocityProperties), layer::jOverloadType(:AllBinaryLayer))
        local geographicMapCellPosition = AllBinary.getLeftPosition(this, geographicMapInterfaceArray, layer)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local possibleStepGeographicMapCellPosition = AllBinary.getAt(AllBinary.getGeographicMapCellPositionFactory(geographicMapInterfaceArray[(0 % Int32) + 1]), AllBinary.getColumn(geographicMapCellPosition), AllBinary.getRow(geographicMapCellPosition) - (1 % Int32))
            AllBinary.getCellTypeAt(this.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            local topViewCharacterInterface = ((layer))
            if hasSolidBlock
                if this.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior
                    AllBinary.leftp(topViewCharacterInterface)
                else
                    AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), (0 % Int32))
                end
            else
                AllBinary.leftp(topViewCharacterInterface)
            end
        end
        nothing
end


function right(this::GeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties::jOverloadType(:VelocityProperties), layer::jOverloadType(:AllBinaryLayer))
        local geographicMapCellPosition = AllBinary.getRightPosition(this, geographicMapInterfaceArray, layer)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local possibleStepGeographicMapCellPosition = AllBinary.getAt(AllBinary.getGeographicMapCellPositionFactory(geographicMapInterfaceArray[(0 % Int32) + 1]), AllBinary.getColumn(geographicMapCellPosition), AllBinary.getRow(geographicMapCellPosition) - (1 % Int32))
            AllBinary.getCellTypeAt(this.geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            local topViewCharacterInterface = ((layer))
            if hasSolidBlock
                if this.autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior
                    AllBinary.rightp(topViewCharacterInterface)
                else
                    AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), (0 % Int32))
                end
            else
                AllBinary.rightp(topViewCharacterInterface)
            end
        end
        nothing
end

