# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.extensions

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata"

module ::Org; module Allbinary; module Gdevelop; module Extensions

class GDPlatformExtension < ::Org::Allbinary::Gdevelop::Extensions::Builtin::Metadata::GDBehaviorMetadata
    attr_accessor :NAMESPACE_SEP

    def jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension
        @NAMESPACE_SEP = "::"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension_instance
    end
    

    def initialize()
        super(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING, ::Org::Allbinary::Gdevelop::Project::GDProjectBehavior::NULL_GDBEHAVIOR, ::Org::Allbinary::Gdevelop::Project::GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA)
        jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension
    end

    def self.instance()
        GDPlatformExtension.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension_instance) ? @@jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension_instance : nil
    end

    def self.instance=(value)
        GDPlatformExtension.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_gdevelop_extensions_GDPlatformExtension_instance = GDPlatformExtension.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDPlatformExtension.java_static_fields
            return GDPlatformExtension.const_get(name, false) if GDPlatformExtension.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Gdevelop; module Project; autoload :GDProjectBehavior, "org/allbinary/gdevelop/project/GDProjectBehavior" unless const_defined?(:GDProjectBehavior, false); end; end; end; end
module ::Org; module Allbinary; module Gdevelop; module Project; autoload :GDProjectBehaviorsSharedData, "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData" unless const_defined?(:GDProjectBehaviorsSharedData, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

begin
    GDPlatformExtension.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

