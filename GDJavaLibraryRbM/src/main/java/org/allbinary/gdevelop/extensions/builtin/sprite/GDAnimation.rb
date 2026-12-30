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

class GDAnimation
    attr_accessor :name, :useMultipleDirections, :directionList

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDAnimation
        @name = nil unless instance_variable_defined?(:@name)
        @useMultipleDirections = false unless instance_variable_defined?(:@useMultipleDirections)
        @directionList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDAnimation
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @name = jsonObject.getString(projectStrings.NAME)
        @useMultipleDirections = jsonObject.getBoolean(projectStrings.USE_MULTIPLE_DIRECTIONS)
        jsonArray = jsonObject.getJSONArray(projectStrings.DIRECTIONS)
        size = jsonArray.length()
        index = 0
        while index < size
            @directionList.add(GDDirection.new(jsonArray.getJSONObject(index)))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDDirection, "org/allbinary/gdevelop/extensions/builtin/sprite/GDDirection" unless const_defined?(:GDDirection, false)

end; end; end; end; end; end

