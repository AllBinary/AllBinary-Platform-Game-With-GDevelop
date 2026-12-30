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

class GDObject
    attr_accessor :jsonObject, :type, :name, :tags, :variableList, :effectsList, :behaviorContentList

    def jfields_org_allbinary_gdevelop_json_GDObject
        @jsonObject = nil unless instance_variable_defined?(:@jsonObject)
        @type = nil unless instance_variable_defined?(:@type)
        @name = nil unless instance_variable_defined?(:@name)
        @tags = nil unless instance_variable_defined?(:@tags)
        @variableList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @effectsList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @behaviorContentList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_GDObject
        @jsonObject = jsonObject
        gdProjectStrings = GDProjectStrings.getInstance()
        @type = type
        @name = jsonObject.getString(gdProjectStrings.NAME)
        if jsonObject.has(gdProjectStrings.TAGS)
            @tags = jsonObject.getString(gdProjectStrings.TAGS)
        else
            @tags = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
        end
        variableJSONArray = (jsonObject.has(gdProjectStrings.VARIABLES) ? jsonObject.getJSONArray(gdProjectStrings.VARIABLES) : ::Org::Json::JSONArray.new())
        size = variableJSONArray.length()
        index = 0
        while index < size
            @variableList.add(GDVariable.new(variableJSONArray.getJSONObject(index)))
            index += 1
        end
        if jsonObject.has(gdProjectStrings.EFFECTS)
            effectsJSONArray = jsonObject.getJSONArray(gdProjectStrings.EFFECTS)
            size = effectsJSONArray.length()
            index = 0
            while index < size
                @effectsList.add(GDEffect.new(effectsJSONArray.getJSONObject(index)))
                index += 1
            end
        end
        behaviorsJSONArray = (jsonObject.has(gdProjectStrings.BEHAVIORS) ? jsonObject.getJSONArray(gdProjectStrings.BEHAVIORS) : ::Org::Json::JSONArray.new())
        size = behaviorsJSONArray.length()
        index = 0
        while index < size
            @behaviorContentList.add(GDBehavior.new(behaviorsJSONArray.getJSONObject(index)))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDBehavior, "org/allbinary/gdevelop/json/GDBehavior" unless const_defined?(:GDBehavior, false)
autoload :GDEffect, "org/allbinary/gdevelop/json/GDEffect" unless const_defined?(:GDEffect, false)
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)
autoload :GDVariable, "org/allbinary/gdevelop/json/GDVariable" unless const_defined?(:GDVariable, false)

end; end; end; end

