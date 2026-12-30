# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.threed.min3d

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Threed; module Min3d

class PlatformAppShaderResources
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_threed_min3d_PlatformAppShaderResources_instance
    end
    

    def add()
    end

    def self.instance()
        PlatformAppShaderResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_threed_min3d_PlatformAppShaderResources_instance) ? @@jfields_org_allbinary_graphics_threed_min3d_PlatformAppShaderResources_instance : nil
    end

    def self.instance=(value)
        PlatformAppShaderResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_threed_min3d_PlatformAppShaderResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_threed_min3d_PlatformAppShaderResources_instance = PlatformAppShaderResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PlatformAppShaderResources.java_static_fields
            return PlatformAppShaderResources.const_get(name, false) if PlatformAppShaderResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    PlatformAppShaderResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

