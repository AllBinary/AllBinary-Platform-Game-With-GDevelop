# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json

class GDLayer
    attr_accessor :name, :isVisible, :isLightingLayer, :followBaseLayerCamera, :ambientLightBasicColor, :cameraList, :effectsList

    def jfields_org_allbinary_gdevelop_json_GDLayer
        @name = nil unless instance_variable_defined?(:@name)
        @isVisible = false unless instance_variable_defined?(:@isVisible)
        @isLightingLayer = false unless instance_variable_defined?(:@isLightingLayer)
        @followBaseLayerCamera = false unless instance_variable_defined?(:@followBaseLayerCamera)
        @ambientLightBasicColor = nil unless instance_variable_defined?(:@ambientLightBasicColor)
        @cameraList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @effectsList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDLayer
        gdProjectStrings = GDProjectStrings.getInstance()
        name = nil
        if jsonObject.has(gdProjectStrings.NAME)
            name = jsonObject.getString(gdProjectStrings.NAME)
        else
            name = ((self.hashCode()) & 0xFFFFFFFF).to_s(16)
        end
        @name = name
        isVisible = false
        if jsonObject.has(gdProjectStrings.VISIBILITY)
            isVisible = jsonObject.getBoolean(gdProjectStrings.VISIBILITY)
        else
            isVisible = false
        end
        @isVisible = isVisible
        isLightingLayer = false
        if jsonObject.has(gdProjectStrings.IS_LIGHTING_LAYER)
            isLightingLayer = jsonObject.getBoolean(gdProjectStrings.IS_LIGHTING_LAYER)
        else
            isLightingLayer = false
        end
        @isLightingLayer = isLightingLayer
        followBaseLayerCamera = false
        if jsonObject.has(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
            followBaseLayerCamera = jsonObject.getBoolean(gdProjectStrings.FOLLOW_BASE_LAYER_CAMERA)
        else
            followBaseLayerCamera = false
        end
        @followBaseLayerCamera = followBaseLayerCamera
        ambientLightBasicColor = nil
        if jsonObject.has(gdProjectStrings.AMBIENT_LIGHT_COLOR_R)
            ambientLightBasicColor = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().createInstanceARGB(::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_R), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_G), jsonObject.getInt(gdProjectStrings.AMBIENT_LIGHT_COLOR_B), @name)
        else
            ambientLightBasicColor = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().BLACK
        end
        @ambientLightBasicColor = ambientLightBasicColor
        if jsonObject.has(gdProjectStrings.CAMERAS)
            camerasJSONArray = jsonObject.getJSONArray(gdProjectStrings.CAMERAS)
            size = camerasJSONArray.length()
            nextJSONObject = nil
            index = 0
            while index < size
                nextJSONObject = camerasJSONArray.getJSONObject(index)
                @cameraList.add(GDLayer.new(nextJSONObject))
                index += 1
            end
        end
    end
end

module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

