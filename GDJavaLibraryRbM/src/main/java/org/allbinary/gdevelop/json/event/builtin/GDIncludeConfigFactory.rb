# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.json.event.builtin

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Json; module Event; module Builtin

class GDIncludeConfigFactory
    attr_accessor :INCLUDE_ALL, :INCLUDE_EVENTS_GROUP

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory
        @INCLUDE_ALL = 0
        @INCLUDE_EVENTS_GROUP = 1
    end

    def initialize
        jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory_instance
    end

    def self.instance()
        GDIncludeConfigFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory_instance) ? @@jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory_instance : nil
    end

    def self.instance=(value)
        GDIncludeConfigFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_json_event_builtin_GDIncludeConfigFactory_instance = GDIncludeConfigFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDIncludeConfigFactory.java_static_fields
            return GDIncludeConfigFactory.const_get(name, false) if GDIncludeConfigFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDIncludeConfigFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

