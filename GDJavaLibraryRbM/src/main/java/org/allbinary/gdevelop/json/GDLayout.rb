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

class GDLayout
    attr_accessor :logUtil, :name, :basicColor, :title, :standardSortMethod, :stopSoundsOnStartup, :disableInputWhenNotFocused, :objectList, :initialInstanceList, :layerList, :variableList, :behaviorContentList, :eventList

    def jfields_org_allbinary_gdevelop_json_GDLayout
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @name = nil unless instance_variable_defined?(:@name)
        @basicColor = nil unless instance_variable_defined?(:@basicColor)
        @title = nil unless instance_variable_defined?(:@title)
        @standardSortMethod = false unless instance_variable_defined?(:@standardSortMethod)
        @stopSoundsOnStartup = false unless instance_variable_defined?(:@stopSoundsOnStartup)
        @disableInputWhenNotFocused = false unless instance_variable_defined?(:@disableInputWhenNotFocused)
        @objectList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @initialInstanceList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @layerList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @variableList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @behaviorContentList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @eventList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDLayout
        gdProjectStrings = GDProjectStrings.getInstance()
        @name = jsonObject.getString(gdProjectStrings.NAME)
        @basicColor = ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().createInstanceARGB(::Org::Allbinary::Graphics::Color::BasicColorUtil.getInstance().ALPHA, jsonObject.getInt(gdProjectStrings.R), jsonObject.getInt(gdProjectStrings.G_V), jsonObject.getInt(gdProjectStrings.B), @name)
        if jsonObject.has(gdProjectStrings.TITLE)
            @title = jsonObject.getString(gdProjectStrings.TITLE)
        else
            @title = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        end
        @standardSortMethod = jsonObject.getBoolean(gdProjectStrings.STANDARD_SORT_METHOD)
        @stopSoundsOnStartup = jsonObject.getBoolean(gdProjectStrings.STOP_SOUNDS_ON_STARTUP)
        @disableInputWhenNotFocused = jsonObject.getBoolean(gdProjectStrings.DISABLE_INPUT_WHEN_NOT_FOCUSED)
        objectFactory = GDObjectFactory.getInstance()
        objectJSONArray = jsonObject.getJSONArray(gdProjectStrings.OBJECTS)
        size = objectJSONArray.length()
        nextJSONObject = nil
        index = 0
        while index < size
            nextJSONObject = objectJSONArray.getJSONObject(index)
            @objectList.add(objectFactory.create(nextJSONObject))
            index += 1
        end
        initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size = initialInstancesJSONArray.length()
        index = 0
        while index < size
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
            @initialInstanceList.add(GDInitialInstance.new(nextJSONObject))
            index += 1
        end
        variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.VARIABLES)
        size = variableJSONArray.length()
        index = 0
        while index < size
            @variableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            index += 1
        end
        layersJSONArray = jsonObject.getJSONArray(gdProjectStrings.LAYERS)
        size = layersJSONArray.length()
        index = 0
        while index < size
            nextJSONObject = layersJSONArray.getJSONObject(index)
            @layerList.add(GDLayer.new(nextJSONObject))
            index += 1
        end
        behaviorsJSONArray = jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS_SHARED_DATA)
        size = behaviorsJSONArray.length()
        index = 0
        while index < size
            nextJSONObject = behaviorsJSONArray.getJSONObject(index)
            @behaviorContentList.add(GDBehavior.new(nextJSONObject))
            index += 1
        end
        eventFactory = ::Org::Allbinary::Gdevelop::Json::Event::Builtin::GDEventFactory.getInstance()
        eventJSONArray = jsonObject.getJSONArray(gdProjectStrings.EVENTS)
        size = eventJSONArray.length()
        event = nil
        index = 0
        while index < size
            event = eventFactory.create(eventJSONArray.getJSONObject(index))
            if event != ::Org::Allbinary::Gdevelop::Json::Event::GDEvent::NULL_GDEVENT
                @eventList.add(event)
            else
                commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                @logUtil.put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, StandardError.new())
            end
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDEvent, "org/allbinary/gdevelop/json/event/GDEvent" unless const_defined?(:GDEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin; autoload :GDEventFactory, "org/allbinary/gdevelop/json/event/builtin/GDEventFactory" unless const_defined?(:GDEventFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorUtil, "org/allbinary/graphics/color/BasicColorUtil" unless const_defined?(:BasicColorUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDBehavior, "org/allbinary/gdevelop/json/GDBehavior" unless const_defined?(:GDBehavior, false)
autoload :GDInitialInstance, "org/allbinary/gdevelop/json/GDInitialInstance" unless const_defined?(:GDInitialInstance, false)
autoload :GDLayer, "org/allbinary/gdevelop/json/GDLayer" unless const_defined?(:GDLayer, false)
autoload :GDObjectFactory, "org/allbinary/gdevelop/json/GDObjectFactory" unless const_defined?(:GDObjectFactory, false)
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)
autoload :GDVariable, "org/allbinary/gdevelop/json/GDVariable" unless const_defined?(:GDVariable, false)

end; end; end; end

