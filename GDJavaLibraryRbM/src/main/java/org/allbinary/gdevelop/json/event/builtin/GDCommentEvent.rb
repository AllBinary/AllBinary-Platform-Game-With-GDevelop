# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.event.builtin

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/gdevelop/json/event/GDEvent"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin

class GDCommentEvent < ::Org::Allbinary::Gdevelop::Json::Event::GDEvent
    attr_accessor :r, :g, :b, :textR, :textG, :textB, :comment1, :comment2

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDCommentEvent
        @r = 0 unless instance_variable_defined?(:@r)
        @g = 0 unless instance_variable_defined?(:@g)
        @b = 0 unless instance_variable_defined?(:@b)
        @textR = 0 unless instance_variable_defined?(:@textR)
        @textG = 0 unless instance_variable_defined?(:@textG)
        @textB = 0 unless instance_variable_defined?(:@textB)
        @comment1 = nil unless instance_variable_defined?(:@comment1)
        @comment2 = nil unless instance_variable_defined?(:@comment2)
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDCommentEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        colorJSONObject = jsonObject.getJSONObject(gdProjectStrings.COLOR)
        @r = colorJSONObject.getInt(gdProjectStrings.R)
        @g = colorJSONObject.getInt(gdProjectStrings.G)
        @b = colorJSONObject.getInt(gdProjectStrings.B)
        @textR = colorJSONObject.getInt(gdProjectStrings.TEXT_R)
        @textG = colorJSONObject.getInt(gdProjectStrings.TEXT_G)
        @textB = colorJSONObject.getInt(gdProjectStrings.TEXT_B)
        @comment1 = jsonObject.getString(gdProjectStrings.COMMENT)
        if jsonObject.has(gdProjectStrings.COMMENT2)
            @comment2 = jsonObject.getString(gdProjectStrings.COMMENT2)
        else
            @comment2 = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end; end

