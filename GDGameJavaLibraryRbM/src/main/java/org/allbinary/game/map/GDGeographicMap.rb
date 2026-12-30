# 
#Copyright (c) 2006 All Binary 
#All Rights Reserved. 
#Don't Duplicate or Distributed. 
#Trade Secret Information 
#For Internal Use Only 
#Confidential 
#Unpublished 
# 
#Created By: Travis Berthelot 
#Date: August 6, 2006 
# 
# 
#Modified By         When       ? 
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.map

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap"

module ::Org; module Allbinary; module Game; module Map

class GDGeographicMap < ::Org::Allbinary::Media::Graphics::Geography::Map::Racetrack::RaceTrackGeographicMap
    attr_accessor :map, :animationTileIndexArray, :startTimeFrameArray, :currentFrameArray, :animationArray

    def jfields_org_allbinary_game_map_GDGeographicMap
        @map = nil unless instance_variable_defined?(:@map)
        @animationTileIndexArray = nil unless instance_variable_defined?(:@animationTileIndexArray)
        @startTimeFrameArray = nil unless instance_variable_defined?(:@startTimeFrameArray)
        @currentFrameArray = nil unless instance_variable_defined?(:@currentFrameArray)
        @animationArray = nil unless instance_variable_defined?(:@animationArray)
    end
    

    def initialize(tiledLayerFactoryInterface, tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, geographicMapCellTypeFactory, foregroundColor, backgroundColor, debugColor, customMapGeneratorBaseFactory)
        super(::Org::Allbinary::Media::Graphics::Geography::Map::Racetrack::RaceTrackInfo.new(::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), ::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()).to_s, ::Org::Allbinary::Media::Graphics::Geography::Map::Racetrack::RaceTrackFrictionProperties.new(0, 0), foregroundColor, backgroundColor, 0, 0, 0), ::Org::Allbinary::Media::Graphics::Geography::Map::Racetrack::RaceTrackData.new(::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), (map.getTileWidth()).java_div(4), (map.getTileHeight()).java_div(4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory.new(), ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPositionBaseFactory.new(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
        jfields_org_allbinary_game_map_GDGeographicMap
        @map = map
        tileList = ::Org::Allbinary::Util::BasicArrayListD.new()
        self.createAnimationTiles(tileList)
        size = tileList.size()
        @animationTileIndexArray = (Array.new(size, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @startTimeFrameArray = (Array.new(size, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }
        @currentFrameArray = (Array.new(size, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @animationArray = Array.new(size, nil)
        self.setAnimations(tileList)
    end
    

    def getMap()
        return @map
    end
    java_overload :getMap, 0
    

    def createAnimationTiles(tileList)
        tileSetList = @map.getTileSets()
        size = tileSetList.size()
        if size > 0
            tileSet = nil
            tile = nil
            animation = nil
            tileCount = 0
            index = 0
            while index < size
                tileSet = tileSetList.get(index)
                tileCount = tileSet.getTilecount()
                index2 = 0
                while index2 < tileCount
                    tile = tileSet.getTile(index2)
                    animation = tile.getAnimation()
                    if animation != ::Org::Mapeditor::Core::Animation::NULL_ANIMATION
                        tileList.add(tile)
                    end
                    index2 += 1
                end
                index += 1
            end
        end
    end
    java_overload :createAnimationTiles, 1, -> { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    

    def setAnimations(tileList)
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        openGLFeatureFactory = ::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)
            return
        end
        size = tileList.size()
        animationTileIndex = 0
        _CREATING_ANIMATION_TILE = "Creating AnimationTile: "
        tile = nil
        animation = nil
        allBinaryJ2METiledLayer = self.getAllBinaryTiledLayer()
        tiledLayer = allBinaryJ2METiledLayer.getTiledLayer()
        index = 0
        while index < size
            tile = tileList.get(index)
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId())
            @logUtil.putF((_CREATING_ANIMATION_TILE).java_text + (animationTileIndex).to_s, self, @commonStrings.PROCESS)
            (java_aN69124 = @animationArray; java_iN69124 = index; java_aN69124[java_iN69124] = (animation = tile.getAnimation()))
            @animationTileIndexArray[index] = animationTileIndex
            allBinaryJ2METiledLayer.updateCells((@map.getLayer(0)).getMapArray(), (animation.getFrame().get(0)).getTileid(), animationTileIndex)
            index += 1
        end
    end
    java_overload :setAnimations, 1, -> { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    

    def update()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        openGLFeatureFactory = ::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)
            return
        end
        startTime = ::Org::Allbinary::TimePackage::GameTickTimeDelayHelperFactory.getInstance().startTime
        size = @animationArray.length
        animation = nil
        frame = nil
        tiledLayer = (self.getAllBinaryTiledLayer()).getTiledLayer()
        index = 0
        while index < size
            animation = @animationArray[index]
            frame = animation.getFrame().get(@currentFrameArray[index])
            if ((jw = (startTime - @startTimeFrameArray[index])) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > frame.getDuration()
                @startTimeFrameArray[index] = startTime
                tiledLayer.setAnimatedTile(@animationTileIndexArray[index], frame.getTileid())
                if ((((@currentFrameArray[index] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < animation.getFrame().size()
                    @currentFrameArray[index] = ((((@currentFrameArray[index] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                else
                    @currentFrameArray[index] = 0
                end
            end
            index += 1
        end
    end
    java_overload :update, 0
    

    def reset()
        allBinaryTiledLayer = self.getAllBinaryTiledLayer()
        lastHeight = ::Org::Allbinary::Graphics::Displayable::GameTickDisplayInfoSingleton.getInstance().getLastHeight()
        y = ((((-lastHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + allBinaryTiledLayer.getHeight()
        allBinaryTiledLayer.setPosition(0, ((((-y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), allBinaryTiledLayer.getZP())
    end
    java_overload :reset, 0
    

    # throws Exception
    def getCellPositionAtXY(x, y)
        allBinaryTiledLayer = self.getAllBinaryTiledLayer()
        return GDGeographicMap.superclass.java_super_method(:getCellPositionAtXY, 2).bind(self).call(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    end
    java_overload :getCellPositionAtXY, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def getCellPositionAtXYNoThrow(x, y)
        allBinaryTiledLayer = self.getAllBinaryTiledLayer()
        return GDGeographicMap.superclass.java_super_method(:getCellPositionAtXYNoThrow, 2).bind(self).call(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    end
    java_overload :getCellPositionAtXYNoThrow, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Javax; module Microedition; module Lcdui; module Game; autoload :TiledLayer, "javax/microedition/lcdui/game/TiledLayer" unless const_defined?(:TiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryJ2METiledLayer, "org/allbinary/game/layer/AllBinaryJ2METiledLayer" unless const_defined?(:AllBinaryJ2METiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryTiledLayer, "org/allbinary/game/layer/AllBinaryTiledLayer" unless const_defined?(:AllBinaryTiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :GameTickDisplayInfoSingleton, "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" unless const_defined?(:GameTickDisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPositionBaseFactory, "org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory" unless const_defined?(:GeographicMapCellPositionBaseFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellTypeFactory, "org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" unless const_defined?(:GeographicMapCellTypeFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :SimpleGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" unless const_defined?(:SimpleGeographicMapCellPositionFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :AllBinaryTiledLayerFactoryInterface, "org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface" unless const_defined?(:AllBinaryTiledLayerFactoryInterface, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :CustomMapGeneratorBaseFactory, "org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory" unless const_defined?(:CustomMapGeneratorBaseFactory, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :RaceTrackData, "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData" unless const_defined?(:RaceTrackData, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :RaceTrackFrictionProperties, "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties" unless const_defined?(:RaceTrackFrictionProperties, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :RaceTrackInfo, "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo" unless const_defined?(:RaceTrackInfo, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module TimePackage; autoload :GameTickTimeDelayHelperFactory, "org/allbinary/time/GameTickTimeDelayHelperFactory" unless const_defined?(:GameTickTimeDelayHelperFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :Animation, "org/mapeditor/core/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :Frame, "org/mapeditor/core/Frame" unless const_defined?(:Frame, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :Tile, "org/mapeditor/core/Tile" unless const_defined?(:Tile, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :TileLayer, "org/mapeditor/core/TileLayer" unless const_defined?(:TileLayer, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :TileSet, "org/mapeditor/core/TileSet" unless const_defined?(:TileSet, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :TiledMap, "org/mapeditor/core/TiledMap" unless const_defined?(:TiledMap, false); end; end; end

end; end; end; end

