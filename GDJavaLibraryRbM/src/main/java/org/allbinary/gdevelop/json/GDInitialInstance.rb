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

class GDInitialInstance
    attr_accessor :numberPropertiesMap, :stringPropertiesMap, :name, :x, :y, :angle, :zOrder, :layer, :personalizedSize, :width, :height, :initialVariableList, :persistentUuid

    def jfields_org_allbinary_gdevelop_json_GDInitialInstance
        @numberPropertiesMap = ::Org::Allbinary::Util::ABHashMap.new()
        @stringPropertiesMap = ::Org::Allbinary::Util::ABHashMap.new()
        @name = nil unless instance_variable_defined?(:@name)
        @x = 0.0 unless instance_variable_defined?(:@x)
        @y = 0.0 unless instance_variable_defined?(:@y)
        @angle = 0.0 unless instance_variable_defined?(:@angle)
        @zOrder = 0 unless instance_variable_defined?(:@zOrder)
        @layer = nil unless instance_variable_defined?(:@layer)
        @personalizedSize = false unless instance_variable_defined?(:@personalizedSize)
        @width = 0.0 unless instance_variable_defined?(:@width)
        @height = 0.0 unless instance_variable_defined?(:@height)
        @initialVariableList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @persistentUuid = nil unless instance_variable_defined?(:@persistentUuid)
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDInitialInstance
        gdProjectStrings = GDProjectStrings.getInstance()
        @name = jsonObject.getString(gdProjectStrings.NAME)
        @x = jsonObject.getDouble(gdProjectStrings.X)
        @y = jsonObject.getDouble(gdProjectStrings.Y)
        @angle = jsonObject.getDouble(gdProjectStrings.ANGLE)
        @zOrder = jsonObject.getInt(gdProjectStrings.Z_ORDER)
        @personalizedSize = jsonObject.getBoolean(gdProjectStrings.CUSTOM_SIZE)
        @layer = jsonObject.getString(gdProjectStrings.LAYER)
        @width = (@personalizedSize || jsonObject.has(gdProjectStrings.WIDTH) ? jsonObject.getDouble(gdProjectStrings.WIDTH) : 0)
        @height = (@personalizedSize || jsonObject.has(gdProjectStrings.HEIGHT) ? jsonObject.getDouble(gdProjectStrings.HEIGHT) : 0)
        @persistentUuid = (jsonObject.has(gdProjectStrings.PERSISTED_UUID) ? jsonObject.getString(gdProjectStrings.PERSISTED_UUID) : "")
        numberPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.NUMBER_PROPERTIES)
        size = numberPropertiesJSONArray.length()
        nextJSONObject = nil
        name = nil
        valueAsDouble = nil
        index = 0
        while index < size
            nextJSONObject = numberPropertiesJSONArray.getJSONObject(index)
            name = nextJSONObject.getString(gdProjectStrings.NAME)
            valueAsDouble = nextJSONObject.getDouble(gdProjectStrings.VALUE)
            @numberPropertiesMap.put(name, valueAsDouble)
            index += 1
        end
        stringPropertiesJSONArray = jsonObject.getJSONArray(gdProjectStrings.STRING_PROPERTIES)
        size = stringPropertiesJSONArray.length()
        value = nil
        index = 0
        while index < size
            nextJSONObject = stringPropertiesJSONArray.getJSONObject(index)
            name = nextJSONObject.getString(gdProjectStrings.NAME)
            value = nextJSONObject.getString(gdProjectStrings.VALUE)
            @stringPropertiesMap.put(name, value)
            index += 1
        end
        variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.INITIAL_VARIABLE)
        size = variableJSONArray.length()
        index = 0
        while index < size
            @initialVariableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Util; autoload :ABHashMap, "org/allbinary/util/ABHashMap" unless const_defined?(:ABHashMap, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)
autoload :GDVariable, "org/allbinary/gdevelop/json/GDVariable" unless const_defined?(:GDVariable, false)

end; end; end; end

