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

class GDVariable
    attr_accessor :type, :string, :value, :boolValue, :childVariableMap, :childVariableList

    def jfields_org_allbinary_gdevelop_json_GDVariable
        @type = nil unless instance_variable_defined?(:@type)
        @string = nil unless instance_variable_defined?(:@string)
        @value = 0.0 unless instance_variable_defined?(:@value)
        @boolValue = false unless instance_variable_defined?(:@boolValue)
        @childVariableMap = ::Org::Allbinary::Util::ABHashMap.new()
        @childVariableList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDVariable
        gdProjectStrings = GDProjectStrings.getInstance()
        typeFactory = GDTypeFactory.getInstance()
        @type = typeFactory.get(jsonObject.getString(gdProjectStrings.TYPE))
        string = nil
        value = 0.0
        boolValue = false
        if typeFactory.isPrimitive(@type)
            if @type == typeFactory.STRING
                string = jsonObject.getString(gdProjectStrings.VALUE)
                value = 0.0
                boolValue = false
            elsif @type == typeFactory.NUMBER
                string = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
                value = jsonObject.getDouble(gdProjectStrings.VALUE)
                boolValue = false
            elsif @type == typeFactory.BOOLEAN
                string = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
                value = 0.0
                boolValue = jsonObject.getBoolean(gdProjectStrings.VALUE)
            else
                string = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
                value = 0.0
                boolValue = false
            end
        else
            string = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
            value = 0.0
            boolValue = false
            if jsonObject.has(gdProjectStrings.CHILDREN)
                variableJSONArray = jsonObject.getJSONArray(gdProjectStrings.CHILDREN)
                size = variableJSONArray.length()
                childJSONObject = nil
                index = 0
                while index < size
                    childJSONObject = variableJSONArray.getJSONObject(index)
                    if @type == typeFactory.STRUCTURE
                        @childVariableMap.put(childJSONObject.getString(gdProjectStrings.NAME), GDVariable.new(childJSONObject))
                    elsif @type == typeFactory.ARRAY
                        @childVariableList.add(GDVariable.new(childJSONObject))
                    end
                    index += 1
                end
            end
        end
        @string = string
        @value = value
        @boolValue = boolValue
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashMap, "org/allbinary/util/ABHashMap" unless const_defined?(:ABHashMap, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)
autoload :GDTypeFactory, "org/allbinary/gdevelop/json/GDTypeFactory" unless const_defined?(:GDTypeFactory, false)

end; end; end; end

