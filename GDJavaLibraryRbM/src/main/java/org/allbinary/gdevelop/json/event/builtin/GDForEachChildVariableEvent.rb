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

class GDForEachChildVariableEvent < GDStandardEvent
    attr_accessor :valueIteratorVariableName, :keyIteratorVariableName, :iterableVariableName

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDForEachChildVariableEvent
        @valueIteratorVariableName = nil unless instance_variable_defined?(:@valueIteratorVariableName)
        @keyIteratorVariableName = nil unless instance_variable_defined?(:@keyIteratorVariableName)
        @iterableVariableName = nil unless instance_variable_defined?(:@iterableVariableName)
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDForEachChildVariableEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @valueIteratorVariableName = jsonObject.getString(gdProjectStrings.VALUE_ITERATOR_VARIABLE_NAME)
        @keyIteratorVariableName = jsonObject.getString(gdProjectStrings.KEY_ITERATOR_VARIABLE_NAME)
        @iterableVariableName = jsonObject.getString(gdProjectStrings.ITERABLE_VARIABLE_NAME)
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDEvent, "org/allbinary/gdevelop/json/event/GDEvent" unless const_defined?(:GDEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Json; autoload :JSONArray, "org/json/JSONArray" unless const_defined?(:JSONArray, false); end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

end; end; end; end; end; end

