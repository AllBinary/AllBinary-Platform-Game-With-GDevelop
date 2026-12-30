# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.map

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface"

module ::Org; module Allbinary; module Game; module Map

class GDTiledLayerFactory
    include ::Org::Allbinary::Media::Graphics::Geography::Map::Racetrack::AllBinaryTiledLayerFactoryInterface
    attr_accessor :tileLayer, :map, :tileSetImage, :debugColor, :useAsMiniAllBinaryTiledLayerLateInit

    def jfields_org_allbinary_game_map_GDTiledLayerFactory
        @tileLayer = nil unless instance_variable_defined?(:@tileLayer)
        @map = nil unless instance_variable_defined?(:@map)
        @tileSetImage = nil unless instance_variable_defined?(:@tileSetImage)
        @debugColor = nil unless instance_variable_defined?(:@debugColor)
        @useAsMiniAllBinaryTiledLayerLateInit = nil unless instance_variable_defined?(:@useAsMiniAllBinaryTiledLayerLateInit)
    end
    

    def initialize(tileLayer, cellTypeIdToGeographicMapCellType, map, tileSetImage, debugColor)
        jfields_org_allbinary_game_map_GDTiledLayerFactory
        @tileLayer = tileLayer
        @map = map
        @tileSetImage = tileSetImage
        @debugColor = debugColor
    end
    

    # throws Exception
    def getInstance(raceTrackInfo, raceTrackData)
        @useAsMiniAllBinaryTiledLayerLateInit = ::Org::Allbinary::Game::Layer::PlacementAllBinaryJ2METiledLayer.new(::Org::Allbinary::Logic::MathPackage::SmallIntegerSingletonFactory.getInstance().getAt(-1), ::Javax::Microedition::Lcdui::Game::TiledLayer.new(@map.getWidth(), @map.getHeight(), @tileSetImage, (((@map.getTileWidth())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), (((@map.getTileHeight())).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })), @tileLayer.getMapArray(), @debugColor.to_i)
        return @useAsMiniAllBinaryTiledLayerLateInit
    end
    java_overload :getInstance, 2
    

    # throws Exception
    def getMiniInstance(raceTrackData)
        return @useAsMiniAllBinaryTiledLayerLateInit
    end
    java_overload :getMiniInstance, 1
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Javax; module Microedition; module Lcdui; module Game; autoload :TiledLayer, "javax/microedition/lcdui/game/TiledLayer" unless const_defined?(:TiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryTiledLayer, "org/allbinary/game/layer/AllBinaryTiledLayer" unless const_defined?(:AllBinaryTiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PlacementAllBinaryJ2METiledLayer, "org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer" unless const_defined?(:PlacementAllBinaryJ2METiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :SmallIntegerSingletonFactory, "org/allbinary/logic/math/SmallIntegerSingletonFactory" unless const_defined?(:SmallIntegerSingletonFactory, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :RaceTrackData, "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData" unless const_defined?(:RaceTrackData, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :RaceTrackInfo, "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo" unless const_defined?(:RaceTrackInfo, false); end; end; end; end; end; end; end
module ::Org; module Mapeditor; module Core; autoload :TileLayer, "org/mapeditor/core/TileLayer" unless const_defined?(:TileLayer, false); end; end; end
module ::Org; module Mapeditor; module Core; autoload :TiledMap, "org/mapeditor/core/TiledMap" unless const_defined?(:TiledMap, false); end; end; end

end; end; end; end

