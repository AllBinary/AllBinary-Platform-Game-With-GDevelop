# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.extensions.builtin.sprite

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/gdevelop/json/GDObject"

module ::Org; module Allbinary; module Gdevelop; module Extensions; module Builtin; module Sprite

class GDSpriteObject < ::Org::Allbinary::Gdevelop::Json::GDObject
    attr_accessor :animationList

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDSpriteObject
        @animationList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDSpriteObject
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        jsonArray = jsonObject.getJSONArray(projectStrings.ANIMATIONS)
        size = jsonArray.length()
        index = 0
        while index < size
            @animationList.add(GDAnimation.new(jsonArray.getJSONObject(index)))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDAnimation, "org/allbinary/gdevelop/extensions/builtin/sprite/GDAnimation" unless const_defined?(:GDAnimation, false)

end; end; end; end; end; end

