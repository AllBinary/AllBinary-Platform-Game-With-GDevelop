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

class GDTileMapObject < ::Org::Allbinary::Gdevelop::Json::GDObject
    attr_accessor :content

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDTileMapObject
        @content = nil unless instance_variable_defined?(:@content)
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDTileMapObject
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        contentJSONObject = jsonObject.getJSONObject(projectStrings.CONTENT)
        @content = GDContent.new(contentJSONObject)
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDContent, "org/allbinary/gdevelop/extensions/builtin/sprite/GDContent" unless const_defined?(:GDContent, false)

end; end; end; end; end; end

