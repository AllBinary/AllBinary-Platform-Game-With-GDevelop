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
require "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin

class GDForEachEvent < GDStandardEvent
    attr_accessor :objectsToPickExpression, :objectsToPickSelected

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDForEachEvent
        @objectsToPickExpression = nil unless instance_variable_defined?(:@objectsToPickExpression)
        @objectsToPickSelected = false unless instance_variable_defined?(:@objectsToPickSelected)
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDForEachEvent
        @objectsToPickExpression = ::Org::Allbinary::Gdevelop::Json::Event::GDExpression.new(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
        @objectsToPickSelected = false
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDExpression, "org/allbinary/gdevelop/json/event/GDExpression" unless const_defined?(:GDExpression, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end; end

