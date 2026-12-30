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

class GDExternalLayout
    attr_accessor :name, :initialInstanceList, :associatedLayout

    def jfields_org_allbinary_gdevelop_json_GDExternalLayout
        @name = nil unless instance_variable_defined?(:@name)
        @initialInstanceList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @associatedLayout = nil unless instance_variable_defined?(:@associatedLayout)
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_json_GDExternalLayout
        gdProjectStrings = GDProjectStrings.getInstance()
        @name = jsonObject.getString(gdProjectStrings.NAME)
        initialInstancesJSONArray = jsonObject.getJSONArray(gdProjectStrings.INSTANCES)
        size = initialInstancesJSONArray.length()
        nextJSONObject = nil
        index = 0
        while index < size
            nextJSONObject = initialInstancesJSONArray.getJSONObject(index)
            @initialInstanceList.add(GDInitialInstance.new(nextJSONObject))
            index += 1
        end
        @associatedLayout = jsonObject.getString(gdProjectStrings.ASSOCIATED_LAYOUT)
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDInitialInstance, "org/allbinary/gdevelop/json/GDInitialInstance" unless const_defined?(:GDInitialInstance, false)
autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false)

end; end; end; end

