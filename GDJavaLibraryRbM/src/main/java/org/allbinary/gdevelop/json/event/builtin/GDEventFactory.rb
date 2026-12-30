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

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin

class GDEventFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventFactory_instance
    end
    

    def create(jsonObject)
        gdProjectStrings = ::Org::Allbinary::Gdevelop::Json::GDProjectStrings.getInstance()
        eventTypeFactory = GDEventTypeFactory.getInstance()
        type = jsonObject.getString(gdProjectStrings.TYPE)
        if ("BuiltinCommonInstructions::JsCode" == type)
            return ::Org::Allbinary::Gdevelop::Json::Event::GDEvent.new(type, jsonObject)
        end
        type = eventTypeFactory.get(type)
        if type == eventTypeFactory.COMMENT
            return GDCommentEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.FOR_EACH
            return GDForEachEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.FOR_EACH_CHILD
            return GDForEachChildVariableEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.GROUP
            return GDGroupEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.LINK
            return GDLinkEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.REPEAT
            return GDRepeatEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.STANDARD
            return GDStandardEvent.new(type, jsonObject)
        elsif type == eventTypeFactory.WHILE
            return GDWhileEvent.new(type, jsonObject)
        end
        return ::Org::Allbinary::Gdevelop::Json::Event::GDEvent::NULL_GDEVENT
    end

    def self.instance()
        GDEventFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventFactory_instance) ? @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventFactory_instance : nil
    end

    def self.instance=(value)
        GDEventFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventFactory_instance = GDEventFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDEventFactory.java_static_fields
            return GDEventFactory.const_get(name, false) if GDEventFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Gdevelop; module Json; autoload :GDProjectStrings, "org/allbinary/gdevelop/json/GDProjectStrings" unless const_defined?(:GDProjectStrings, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Json; module Event; autoload :GDEvent, "org/allbinary/gdevelop/json/event/GDEvent" unless const_defined?(:GDEvent, false); end; end; end; end; end
module ::Org; module Json; autoload :JSONObject, "org/json/JSONObject" unless const_defined?(:JSONObject, false); end; end
autoload :GDCommentEvent, "org/allbinary/gdevelop/json/event/builtin/GDCommentEvent" unless const_defined?(:GDCommentEvent, false)
autoload :GDEventTypeFactory, "org/allbinary/gdevelop/json/event/builtin/GDEventTypeFactory" unless const_defined?(:GDEventTypeFactory, false)
autoload :GDForEachChildVariableEvent, "org/allbinary/gdevelop/json/event/builtin/GDForEachChildVariableEvent" unless const_defined?(:GDForEachChildVariableEvent, false)
autoload :GDForEachEvent, "org/allbinary/gdevelop/json/event/builtin/GDForEachEvent" unless const_defined?(:GDForEachEvent, false)
autoload :GDGroupEvent, "org/allbinary/gdevelop/json/event/builtin/GDGroupEvent" unless const_defined?(:GDGroupEvent, false)
autoload :GDLinkEvent, "org/allbinary/gdevelop/json/event/builtin/GDLinkEvent" unless const_defined?(:GDLinkEvent, false)
autoload :GDRepeatEvent, "org/allbinary/gdevelop/json/event/builtin/GDRepeatEvent" unless const_defined?(:GDRepeatEvent, false)
autoload :GDStandardEvent, "org/allbinary/gdevelop/json/event/builtin/GDStandardEvent" unless const_defined?(:GDStandardEvent, false)
autoload :GDWhileEvent, "org/allbinary/gdevelop/json/event/builtin/GDWhileEvent" unless const_defined?(:GDWhileEvent, false)

begin
    GDEventFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

