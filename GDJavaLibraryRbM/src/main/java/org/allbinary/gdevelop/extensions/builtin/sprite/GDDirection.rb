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

class GDDirection
    attr_accessor :logUtil, :looping, :timeBetweenFrames, :spriteList

    def jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDDirection
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @looping = false unless instance_variable_defined?(:@looping)
        @timeBetweenFrames = 0 unless instance_variable_defined?(:@timeBetweenFrames)
        @spriteList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def initialize(jsonObject)
        jfields_org_allbinary_gdevelop_extensions_builtin_sprite_GDDirection
        projectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @looping = jsonObject.getBoolean(projectStrings.LOOPING)
        @timeBetweenFrames = jsonObject.getInt(projectStrings.TIME_BETWEEN_FRAMES)
        jsonArray = jsonObject.getJSONArray(projectStrings.SPRITES)
        size = jsonArray.length()
        index = 0
        while index < size
            @spriteList.add(GDSprite.new(jsonArray.getJSONObject(index)))
            index += 1
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDSprite, "org/allbinary/gdevelop/extensions/builtin/sprite/GDSprite" unless const_defined?(:GDSprite, false)

end; end; end; end; end; end

