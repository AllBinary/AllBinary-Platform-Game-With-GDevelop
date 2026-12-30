# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.gdevelop.project

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Gdevelop; module Project

class GDProjectBehaviorsSharedData
    attr_accessor :type

    def jfields_org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData
        @type = nil unless instance_variable_defined?(:@type)
    end
    

    def initialize(type)
        jfields_org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData
        @type = type
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_GDBEHAVIORSHAREDDATA, GDProjectBehaviorsSharedData.new(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_GDBEHAVIORSHAREDDATA].include?(name)
            GDProjectBehaviorsSharedData.java_static_fields
            return GDProjectBehaviorsSharedData.const_get(name, false) if GDProjectBehaviorsSharedData.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

begin
    GDProjectBehaviorsSharedData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

