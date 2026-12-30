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

class GDEffect
    attr_accessor :name, :effectType, :doubleParameterMap, :stringParameterMap, :booleanParameterMap

    def jfields_org_allbinary_gdevelop_json_GDEffect
        @name = nil unless instance_variable_defined?(:@name)
        @effectType = nil unless instance_variable_defined?(:@effectType)
        @doubleParameterMap = ::Org::Allbinary::Util::ABHashMap.new()
        @stringParameterMap = ::Org::Allbinary::Util::ABHashMap.new()
        @booleanParameterMap = ::Org::Allbinary::Util::ABHashMap.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDEffect
        gdProjectStrings = GDProjectStrings.getInstance()
        @name = jsonObject.getString(gdProjectStrings.NAME)
        @effectType = jsonObject.getString(gdProjectStrings.EFFECT_TYPE)
    end
end

module ::Org; module Allbinary; module Util; autoload :ABHashMap, "org/allbinary/util/ABHashMap" unless const_defined?(:ABHashMap, false); end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

