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
# package org.allbinary.game.gd.layer.resources

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Gd; module Layer; module Resources

class AppShaderResources
    attr_accessor :LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER, :LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER, :VERTEX_ARRAY, :FRAGMENT_ARRAY

    def jfields_org_allbinary_game_gd_layer_resources_AppShaderResources
        @LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
        @LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
        @VERTEX_ARRAY = [@LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]
        @FRAGMENT_ARRAY = [@LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]
    end

    def initialize
        jfields_org_allbinary_game_gd_layer_resources_AppShaderResources
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_gd_layer_resources_AppShaderResources_instance
    end
    

    def getVertexShader(shaderIndex)
        return @VERTEX_ARRAY[shaderIndex]
    end
    

    def getFragmentShader(shaderIndex)
        return @FRAGMENT_ARRAY[shaderIndex]
    end

    def self.instance()
        AppShaderResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_gd_layer_resources_AppShaderResources_instance) ? @@jfields_org_allbinary_game_gd_layer_resources_AppShaderResources_instance : nil
    end

    def self.instance=(value)
        AppShaderResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_gd_layer_resources_AppShaderResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_gd_layer_resources_AppShaderResources_instance = AppShaderResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AppShaderResources.java_static_fields
            return AppShaderResources.const_get(name, false) if AppShaderResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    AppShaderResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

