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

class GDLinkEvent < ::Org::Allbinary::Gdevelop::Json::Event::GDEvent
    attr_accessor :logUtil, :target, :includeConfig, :eventsGroupName, :includeStart, :includeEnd, :linkWasInvalid

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDLinkEvent
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @target = nil unless instance_variable_defined?(:@target)
        @includeConfig = 0 unless instance_variable_defined?(:@includeConfig)
        @eventsGroupName = nil unless instance_variable_defined?(:@eventsGroupName)
        @includeStart = 0 unless instance_variable_defined?(:@includeStart)
        @includeEnd = 0 unless instance_variable_defined?(:@includeEnd)
        @linkWasInvalid = false unless instance_variable_defined?(:@linkWasInvalid)
    end
    

    def initialize(type, jsonObject)
        super(type, jsonObject)
        jfields_org_allbinary_gdevelop_json_event_builtin_GDLinkEvent
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        includeConfigFactory = GDIncludeConfigFactory.getInstance()
        includeJSONObject = jsonObject.getJSONObject(gdProjectStrings.INCLUDE)
        @includeConfig = includeJSONObject.getInt(gdProjectStrings.INCLUDE_CONFIG)
        @target = jsonObject.getString(gdProjectStrings.TARGET)
        if @includeConfig == includeConfigFactory.INCLUDE_ALL
            @eventsGroupName = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        elsif @includeConfig == includeConfigFactory.INCLUDE_EVENTS_GROUP
            @eventsGroupName = includeJSONObject.getString(gdProjectStrings.EVENTS_GROUP)
        else
            @eventsGroupName = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, StandardError.new())
        end
        @includeStart = 0
        @includeEnd = 0
        @linkWasInvalid = false
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDIncludeConfigFactory, "org/allbinary/gdevelop/json/event/builtin/GDIncludeConfigFactory" unless const_defined?(:GDIncludeConfigFactory, false)

end; end; end; end; end; end

