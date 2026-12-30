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

class GDSprite
    attr_accessor :hasCustomCollisionMask, :imageAsString, :pointList, :originPoint, :centerPoint, :polygon2dList

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDSprite
        @hasCustomCollisionMask = false unless instance_variable_defined?(:@hasCustomCollisionMask)
        @imageAsString = nil unless instance_variable_defined?(:@imageAsString)
        @pointList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @originPoint = nil unless instance_variable_defined?(:@originPoint)
        @centerPoint = nil unless instance_variable_defined?(:@centerPoint)
        @polygon2dList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDSprite
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @hasCustomCollisionMask = jsonObject.getBoolean(projectStrings.HAS_CUSTOM_COLLISION_MASK)
        @imageAsString = jsonObject.getString(projectStrings.IMAGE)
        jsonArray = jsonObject.getJSONArray(projectStrings.POINTS)
        size = jsonArray.length()
        index = 0
        while index < size
            @pointList.add(GDPoint.new(jsonArray.getJSONObject(index)))
            index += 1
        end
        @originPoint = GDPoint.new(jsonObject.getJSONObject(projectStrings.ORIGIN_POINTS))
        @centerPoint = GDPoint.new(jsonObject.getJSONObject(projectStrings.CENTER_POINTS))
        polygon2dJSONArray = jsonObject.getJSONArray(projectStrings.CUSTOM_COLLISION_MASK)
        size2 = polygon2dJSONArray.length()
        index = 0
        while index < size2
            @polygon2dList.add(GDPolygon2d.new(polygon2dJSONArray.getJSONArray(index)))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDPoint, "org/allbinary/gdevelop/extensions/builtin/sprite/GDPoint" unless const_defined?(:GDPoint, false)
autoload :GDPolygon2d, "org/allbinary/gdevelop/extensions/builtin/sprite/GDPolygon2d" unless const_defined?(:GDPolygon2d, false)

end; end; end; end; end; end

