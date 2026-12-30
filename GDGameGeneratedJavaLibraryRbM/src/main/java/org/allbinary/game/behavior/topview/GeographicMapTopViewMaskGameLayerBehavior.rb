# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.behavior.topview

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior"

module ::Org; module Allbinary; module Game; module Behavior; module Topview

class GeographicMapTopViewMaskGameLayerBehavior < GeographicMapTopViewLayerBehavior
    attr_accessor :logUtil, :gravityUtil, :geographicMapBehavior, :unsafeGeographicMapCellPositionList, :unsafePossibleGeographicMapCellPositionList, :autoStepBlocks

    def jfields_org_allbinary_game_behavior_topview_GeographicMapTopViewMaskGameLayerBehavior
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @gravityUtil = ::Org::Allbinary::Game::Physics::Acceleration::GravityUtil.getInstance()
        @geographicMapBehavior = ::Org::Allbinary::Media::Graphics::Geography::Map::MultiGeographicMapBehavior.new()
        @unsafeGeographicMapCellPositionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @unsafePossibleGeographicMapCellPositionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @autoStepBlocks = false unless instance_variable_defined?(:@autoStepBlocks)
    end
    

    def initialize(maxGravityActionIndex, autoStepBlocks, offsetY)
        super(maxGravityActionIndex)
        jfields_org_allbinary_game_behavior_topview_GeographicMapTopViewMaskGameLayerBehavior
        @autoStepBlocks = autoStepBlocks
    end
    

    # throws Exception
    def gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        if geographicMapCellPosition != ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            @geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            hasSolidBlock = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if !(hasSolidBlock)
                @gravityUtil.process(velocityProperties, @gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                self.gravity()
            else
            end
        end
    end
    java_overload :gravity, 4, -> { [::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, nil, nil, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    # throws Exception
    def get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        customGameLayer = layer
        frame = customGameLayer.getIndexedAnimationInterface().getFrame()
        maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        maskPoint = maskRectangle.getPoint()
        viewPosition = customGameLayer.getViewPosition()
        viewX = viewPosition.getX()
        viewY = viewPosition.getY()
        xCellPosition = viewX + maskPoint.getX() + ((((-x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        yCellPosition = viewY + maskPoint.getY() + ((((-y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        x2CellPosition = viewX + maskPoint.getX() + ((((-x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getWidth()
        y2CellPosition = viewY + maskPoint.getY() + ((((-y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
    end
    java_overload :get, 5, -> { [nil, ::Org::Allbinary::Util::BasicArrayList, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Util::BasicArrayList)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
    

    # throws Exception
    def getLeftPosition(geographicMapInterfaceArray, layer)
        customGameLayer = layer
        frame = customGameLayer.getIndexedAnimationInterface().getFrame()
        maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        maskPoint = maskRectangle.getPoint()
        viewPosition = customGameLayer.getViewPosition()
        viewX = viewPosition.getX()
        viewY = viewPosition.getY()
        xCellPosition = viewX + maskPoint.getX()
        yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    end
    java_overload :getLeftPosition, 2, -> { [nil, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def getRightPosition(geographicMapInterfaceArray, layer)
        customGameLayer = layer
        frame = customGameLayer.getIndexedAnimationInterface().getFrame()
        maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        maskPoint = maskRectangle.getPoint()
        viewPosition = customGameLayer.getViewPosition()
        viewX = viewPosition.getX()
        viewY = viewPosition.getY()
        xCellPosition = viewX + maskPoint.getX() + maskRectangle.getWidth()
        yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    end
    java_overload :getRightPosition, 2, -> { [nil, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        geographicMapCellPositionList = @unsafeGeographicMapCellPositionList
        self.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        geographicMapCellPosition = self.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if geographicMapCellPosition == ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            return ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
        else
        end
        return geographicMapCellPosition
    end
    java_overload :getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, 6, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) end
    

    # throws Exception
    def getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        @unsafePossibleGeographicMapCellPositionList.clear()
        if geographicMapCellPositionList.size() > 0
            size = geographicMapCellPositionList.size()
            index = 0
            while index < size
                possibleStepGeographicMapCellPosition = geographicMapCellPositionList.get(index)
                tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer()
                if possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()
                    @geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    hasSolidBlock = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    hasOffMap = self.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if hasSolidBlock || hasOffMap
                        return ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    else
                        @unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition)
                    end
                end
                index += 1
            end
            if @unsafePossibleGeographicMapCellPositionList.size() > 0
                return @unsafePossibleGeographicMapCellPositionList.get(0)
            end
        else
        end
        return ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    end
    java_overload :getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap, 5, -> { [nil, nil, ::Org::Allbinary::Util::BasicArrayList, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Util::BasicArrayList)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[4].nil? || java_overload_args[4].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition != ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            topViewCharacterInterface = (layer)
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else
        end
    end
    java_overload :moveAndLand, 7, -> { [nil, nil, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[4].nil? || java_overload_args[4].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[5].is_a?(::Integer) && java_overload_args[6].is_a?(::Integer) end
    

    # throws Exception
    def move(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        geographicMapCellPosition = self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        self.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition == ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            return false
        else
            return true
        end
    end
    java_overload :move, 6, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) end
    

    # throws Exception
    def left(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        geographicMapCellPosition = self.getLeftPosition(geographicMapInterfaceArray, layer)
        if geographicMapCellPosition != ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1)
            @geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            hasSolidBlock = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            topViewCharacterInterface = (layer)
            if hasSolidBlock
                if @autoStepBlocks
                    topViewCharacterInterface.leftp()
                else
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                end
            else
                topViewCharacterInterface.leftp()
            end
        end
    end
    java_overload :left, 4, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def right(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        geographicMapCellPosition = self.getRightPosition(geographicMapInterfaceArray, layer)
        if geographicMapCellPosition != ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
            possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1)
            @geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            hasSolidBlock = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            topViewCharacterInterface = (layer)
            if hasSolidBlock
                if @autoStepBlocks
                    topViewCharacterInterface.rightp()
                else
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                end
            else
                topViewCharacterInterface.rightp()
            end
        end
    end
    java_overload :right, 4, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
end

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :MultiGeographicMapBehavior, "org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior" unless const_defined?(:MultiGeographicMapBehavior, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryTiledLayer, "org/allbinary/game/layer/AllBinaryTiledLayer" unless const_defined?(:AllBinaryTiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDCustomGameLayer, "org/allbinary/game/layer/GDCustomGameLayer" unless const_defined?(:GDCustomGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Acceleration; autoload :GravityUtil, "org/allbinary/game/physics/acceleration/GravityUtil" unless const_defined?(:GravityUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellType, "org/allbinary/media/graphics/geography/map/GeographicMapCellType" unless const_defined?(:GeographicMapCellType, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :SimpleGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" unless const_defined?(:SimpleGeographicMapCellPositionFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPositionBase, "org/allbinary/view/ViewPositionBase" unless const_defined?(:ViewPositionBase, false); end; end; end
autoload :TopViewCharacterInterface, "org/allbinary/game/behavior/topview/TopViewCharacterInterface" unless const_defined?(:TopViewCharacterInterface, false)

end; end; end; end; end

