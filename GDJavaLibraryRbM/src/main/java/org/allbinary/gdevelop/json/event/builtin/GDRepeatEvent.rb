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

class GDRepeatEvent < GDStandardEvent
    attr_accessor :repeatNumberExpression, :repeatNumberExpressionSelected

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDRepeatEvent
        @repeatNumberExpression = nil unless instance_variable_defined?(:@repeatNumberExpression)
        @repeatNumberExpressionSelected = false
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDRepeatEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @repeatNumberExpression = ::Org::Allbinary::Gdevelop::Json::Event::GDExpression.new(jsonObject.getString(gdProjectStrings.REPEAT_EXPRESSION))
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDExpression, "org/allbinary/gdevelop/json/event/GDExpression" unless const_defined?(:GDExpression, false); end; end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end; end

