# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json

class GDProject
    attr_accessor :logUtil, :LOAD, :OBJECTS, :VARIABLES, :LAYOUTS, :EXTERNAL_LAYOUT, :gdIde, :packageName, :name, :version, :gameResolutionSize, :maxFPS, :minFPS, :verticalSyncActivatedByDefault, :scaleMode, :adaptGameResolutionAtRuntime, :sizeOnStartupMode, :projectUuid, :resourcesManager, :objectList, :variableList, :layoutList, :externalLayoutList

    def jfields_org_allbinary_gdevelop_json_GDProject
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @LOAD = "load"
        @OBJECTS = "GDObjects: "
        @VARIABLES = "GDVariables: "
        @LAYOUTS = "GDLayouts: "
        @EXTERNAL_LAYOUT = "GDExternalLayouts: "
        @gdIde = GDIde.new()
        @packageName = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @name = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @version = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @gameResolutionSize = ::Org::Allbinary::Graphics::RectangleFactory::SINGLETON
        @maxFPS = 0 unless instance_variable_defined?(:@maxFPS)
        @minFPS = 0 unless instance_variable_defined?(:@minFPS)
        @verticalSyncActivatedByDefault = false unless instance_variable_defined?(:@verticalSyncActivatedByDefault)
        @scaleMode = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @adaptGameResolutionAtRuntime = false unless instance_variable_defined?(:@adaptGameResolutionAtRuntime)
        @sizeOnStartupMode = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @projectUuid = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        @resourcesManager = GDResourcesManager::NULL_GDRESOURCEMANAGER
        @objectList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @variableList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @layoutList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @externalLayoutList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        jfields_org_allbinary_gdevelop_json_GDProject
    end
    

    # throws JSONException
    def load(gameAsConfiguration)
        gdProjectStrings = GDProjectStrings.getInstance()
        @gdIde.load(gameAsConfiguration)
        properties = gameAsConfiguration.getJSONObject(gdProjectStrings.PROPERTIES)
        @packageName = properties.getString(gdProjectStrings.PACKAGE_NAME)
        @name = properties.getString(gdProjectStrings.NAME)
        @version = properties.getString(gdProjectStrings.VERSION)
        width = properties.getInt(gdProjectStrings.WINDOW_WIDTH)
        height = properties.getInt(gdProjectStrings.WINDOW_HEIGHT)
        @gameResolutionSize = ::Org::Allbinary::Graphics::Rectangle.new(::Org::Allbinary::Graphics::PointFactory.getInstance().ZERO_ZERO, width, height)
        @maxFPS = properties.getInt(gdProjectStrings.MAX_FPS)
        @minFPS = properties.getInt(gdProjectStrings.MIN_FPS)
        @verticalSyncActivatedByDefault = properties.getBoolean(gdProjectStrings.VERTICAL_SYNC)
        @scaleMode = properties.getString(gdProjectStrings.SCALE_MODE)
        @adaptGameResolutionAtRuntime = properties.has(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME) && properties.getBoolean(gdProjectStrings.ADAPT_GAME_RESOLUTION_AT_RUNTIME)
        @sizeOnStartupMode = properties.getString(gdProjectStrings.SIZE_ON_STARTUP_MODE)
        @projectUuid = (properties.has(gdProjectStrings.PROJECT_UUID) ? properties.getString(gdProjectStrings.PROJECT_UUID) : ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
        resourceJSONObject = gameAsConfiguration.getJSONObject(gdProjectStrings.RESOURCES)
        @resourcesManager = GDResourcesManager.new(resourceJSONObject)
        objectFactory = GDObjectFactory.getInstance()
        objectJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.OBJECTS)
        size = objectJSONArray.length()
        objectJSONObject = nil
        index = 0
        while index < size
            objectJSONObject = objectJSONArray.getJSONObject(index)
            @objectList.add(objectFactory.create(objectJSONObject))
            index += 1
        end
        @logUtil.putF((@OBJECTS).java_text + (@objectList.size()).to_s, self, @LOAD)
        variableJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray.length()
        index = 0
        while index < size
            @variableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            index += 1
        end
        @logUtil.putF((@VARIABLES).java_text + (@variableList.size()).to_s, self, @LOAD)
        layoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.LAYOUTS)
        size = layoutsJSONArray.length()
        index = 0
        while index < size
            objectJSONObject = layoutsJSONArray.getJSONObject(index)
            @layoutList.add(GDLayout.new(objectJSONObject))
            index += 1
        end
        @logUtil.putF((@LAYOUTS).java_text + (@layoutList.size()).to_s, self, @LOAD)
        externalLayoutsJSONArray = gameAsConfiguration.getJSONArray(gdProjectStrings.EXTERNAL_LAYOUTS)
        size = externalLayoutsJSONArray.length()
        index = 0
        while index < size
            objectJSONObject = externalLayoutsJSONArray.getJSONObject(index)
            @externalLayoutList.add(GDExternalLayout.new(objectJSONObject))
            index += 1
        end
        @logUtil.putF((@EXTERNAL_LAYOUT).java_text + (@externalLayoutList.size()).to_s, self, @LOAD)
    end
end

module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :RectangleFactory, "org/allbinary/graphics/RectangleFactory" unless const_defined?(:RectangleFactory, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONException, "org/json/JSONException" unless const_defined?(:JSONException, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDExternalLayout, "org/allbinary/gdevelop/json/GDExternalLayout" unless const_defined?(:GDExternalLayout, false)
autoload :GDIde, "org/allbinary/gdevelop/json/GDIde" unless const_defined?(:GDIde, false)
autoload :GDLayout, "org/allbinary/gdevelop/json/GDLayout" unless const_defined?(:GDLayout, false)
autoload :GDObjectFactory, "org/allbinary/gdevelop/json/GDObjectFactory" unless const_defined?(:GDObjectFactory, false)
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)
autoload :GDResourcesManager, "org/allbinary/gdevelop/json/GDResourcesManager" unless const_defined?(:GDResourcesManager, false)
autoload :GDVariable, "org/allbinary/gdevelop/json/GDVariable" unless const_defined?(:GDVariable, false)

end; end; end; end

