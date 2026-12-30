# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.extensions.builtin.sprite

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Sprite

class GDContent
    attr_accessor :tilemapJsonFile, :tilesetJsonFile, :tilemapAtlasImage, :displayMode, :layerIndex, :levelIndex, :animationSpeedScale, :animationFps, :directionList

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDContent
        @tilemapJsonFile = nil unless instance_variable_defined?(:@tilemapJsonFile)
        @tilesetJsonFile = nil unless instance_variable_defined?(:@tilesetJsonFile)
        @tilemapAtlasImage = nil unless instance_variable_defined?(:@tilemapAtlasImage)
        @displayMode = nil unless instance_variable_defined?(:@displayMode)
        @layerIndex = 0 unless instance_variable_defined?(:@layerIndex)
        @levelIndex = 0 unless instance_variable_defined?(:@levelIndex)
        @animationSpeedScale = nil unless instance_variable_defined?(:@animationSpeedScale)
        @animationFps = nil unless instance_variable_defined?(:@animationFps)
        @directionList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDContent
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @tilemapJsonFile = jsonObject.getString(projectStrings.TILEMAP_JSON_FILE)
        @tilesetJsonFile = jsonObject.getString(projectStrings.TILESET_JSON_FILE)
        @tilemapAtlasImage = jsonObject.getString(projectStrings.TILEMAP_ATLAS_IMAGE)
        @displayMode = jsonObject.getString(projectStrings.DISPLAY_MODE)
        @layerIndex = jsonObject.getInt(projectStrings.LAYER_INDEX)
        levelIndex = 0
        if jsonObject.has(projectStrings.LEVEL_INDEX)
            levelIndex = jsonObject.getInt(projectStrings.LEVEL_INDEX)
        end
        @levelIndex = levelIndex
        @animationSpeedScale = (jsonObject.getDouble(projectStrings.ANIMATION_SPEED_SCALE)).java_text
        @animationFps = (jsonObject.getDouble(projectStrings.ANIMATION_FPS)).java_text
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end; end

