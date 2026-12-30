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

class GDEventTypeFactory
    attr_accessor :COMMENT, :FOR_EACH, :FOR_EACH_CHILD, :GROUP, :LINK, :REPEAT, :STANDARD, :WHILE

    def jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory
        @COMMENT = "BuiltinCommonInstructions::Comment"
        @FOR_EACH = "BuiltinCommonInstructions::ForEach"
        @FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"
        @GROUP = "BuiltinCommonInstructions::Group"
        @LINK = "BuiltinCommonInstructions::Link"
        @REPEAT = "BuiltinCommonInstructions::Repeat"
        @STANDARD = "BuiltinCommonInstructions::Standard"
        @WHILE = "BuiltinCommonInstructions::While"
    end

    def initialize
        jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory_instance
    end
    

    def get(type)
        if (type <=> @COMMENT) == 0
            return @COMMENT
        elsif (type <=> @FOR_EACH) == 0
            return @FOR_EACH
        elsif (@FOR_EACH_CHILD == type) || ("BuiltinCommonInstructions::ForEachChildVariable" == type)
            return @FOR_EACH_CHILD
        elsif (type <=> @GROUP) == 0
            return @GROUP
        elsif (type <=> @LINK) == 0
            return @LINK
        elsif (type <=> @REPEAT) == 0
            return @REPEAT
        elsif (type <=> @STANDARD) == 0
            return @STANDARD
        elsif (type <=> @WHILE) == 0
            return @WHILE
        end
        return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
    end

    def self.instance()
        GDEventTypeFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory_instance) ? @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory_instance : nil
    end

    def self.instance=(value)
        GDEventTypeFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_json_event_builtin_GDEventTypeFactory_instance = GDEventTypeFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDEventTypeFactory.java_static_fields
            return GDEventTypeFactory.const_get(name, false) if GDEventTypeFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

begin
    GDEventTypeFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

