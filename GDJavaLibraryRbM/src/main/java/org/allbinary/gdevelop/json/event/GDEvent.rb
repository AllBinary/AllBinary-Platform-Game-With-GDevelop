# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.event

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event

class GDEvent
    attr_accessor :type

    def jfields_org_allbinary_gdevelop_json_event_GDEvent
        @type = nil unless instance_variable_defined?(:@type)
    end
    

    def initialize(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_GDEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        @type = type
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_GDEVENT, GDEvent.new(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING, ::Org::Json::JSONObject::NULL_JSONOBJECT))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_GDEVENT].include?(name)
            GDEvent.java_static_fields
            return GDEvent.const_get(name, false) if GDEvent.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end

begin
    GDEvent.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

