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

class GDPoint
    attr_accessor :logUtil, :name, :automatic, :x, :y

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDPoint
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @name = nil unless instance_variable_defined?(:@name)
        @automatic = false unless instance_variable_defined?(:@automatic)
        @x = 0 unless instance_variable_defined?(:@x)
        @y = 0 unless instance_variable_defined?(:@y)
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDPoint
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @name = jsonObject.getString(projectStrings.NAME)
        automatic = false
        if jsonObject.has(projectStrings.AUTOMATIC)
            automatic = jsonObject.getBoolean(projectStrings.AUTOMATIC)
        end
        @automatic = automatic
        @x = jsonObject.getInt(projectStrings.X)
        @y = jsonObject.getInt(projectStrings.Y)
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end; end

