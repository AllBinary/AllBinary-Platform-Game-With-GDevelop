#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface"
require "org/allbinary/game/layer/AllBinaryGameLayerManager"

module ::Org; module Allbinary; module Game; module Layer

class GDGameLayerManager < AllBinaryGameLayerManager
    include ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCompositeInterface
    attr_accessor :geographicMapInterfaceArray, :geographicMapCellTypeArray, :layout

    def jfields_org_allbinary_game_layer_GDGameLayerManager
        @geographicMapInterfaceArray = ::Org::Allbinary::Media::Graphics::Geography::Map::BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        @geographicMapCellTypeArray = ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
        @layout = 0
    end
    

    def initialize(backgroundBasicColor, foregroundBasicColor, gameInfo)
        super(backgroundBasicColor, foregroundBasicColor, gameInfo)
        jfields_org_allbinary_game_layer_GDGameLayerManager
    end
    

    # throws Exception
    def remove(layerInterface)
        if layerInterface == nil
            @logUtil.putF("Remove: null", self, "remove")
            return
        end
        GDGameLayerManager.superclass.java_super_method(:remove, 1).bind(self).call(layerInterface)
    end
    java_overload :remove, 1, -> { [::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    def getGeographicMapInterface()
        return @geographicMapInterfaceArray
    end
    java_overload :getGeographicMapInterface, 0
    

    def setGeographicMapInterface(geographicMapInterfaceArray)
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @logUtil.putF(commonStrings.START + self, self, commonStrings.PROCESS)
        @geographicMapInterfaceArray = geographicMapInterfaceArray
        @geographicMapCellTypeArray = Array.new(@geographicMapInterfaceArray.length, nil)
        geographicMapEventHandler = ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapEventHandler.getInstance()
        geographicMapEventHandler.fireEvent()
        geographicMapEventHandler.removeAllListeners()
    end
    java_overload :setGeographicMapInterface, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def geographicMapCellTypeArray()
        return @geographicMapCellTypeArray
    end
    java_overload :geographicMapCellTypeArray, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:MAX_LEVEL, 7)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:MAX_LEVEL].include?(name)
            GDGameLayerManager.java_static_fields
            return GDGameLayerManager.const_get(name, false) if GDGameLayerManager.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; autoload :GameInfo, "org/allbinary/game/GameInfo" unless const_defined?(:GameInfo, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellType, "org/allbinary/media/graphics/geography/map/GeographicMapCellType" unless const_defined?(:GeographicMapCellType, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapEventHandler, "org/allbinary/media/graphics/geography/map/GeographicMapEventHandler" unless const_defined?(:GeographicMapEventHandler, false); end; end; end; end; end; end

begin
    GDGameLayerManager.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

