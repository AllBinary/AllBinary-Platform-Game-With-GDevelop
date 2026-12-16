#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.gd.layer.resources

mutable struct AppShaderResources <: JObject
    LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER::Any
    LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER::Any
    VERTEX_ARRAY_pAppShaderResources::Any
    FRAGMENT_ARRAY_pAppShaderResources::Any
    AppShaderResources() = new(nothing, nothing, nothing, nothing)
end

const AppShaderResources_instanceValue = Ref{Any}(nothing)
const AppShaderResources_instanceSet = Ref(false)
function staticGet_instance(::Type{AppShaderResources})
    if !AppShaderResources_instanceSet[]
        AppShaderResources_instanceSet[] = true
        AppShaderResources_instanceValue[] = AllBinary.newAppShaderResources()
    end
    AppShaderResources_instanceValue[]
end
function staticSet_instance(::Type{AppShaderResources}, value)
    AppShaderResources_instanceSet[] = true
    AppShaderResources_instanceValue[] = value
end

function initFieldsAppShaderResources(this::AppShaderResources)
    this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl"
    this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl"
    this.VERTEX_ARRAY_pAppShaderResources = Any[this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]
    this.FRAGMENT_ARRAY_pAppShaderResources = Any[this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]
    nothing
end

function initAppShaderResources(this::AppShaderResources)
    initFieldsAppShaderResources(this)
end

function newAppShaderResources()
    this = AppShaderResources()
    initAppShaderResources(this)
    this
end


function getInstance(::Type{AppShaderResources})
        return staticGet_instance(AppShaderResources)
end


function getVertexShader(this::AppShaderResources, shaderIndex)
        return this.VERTEX_ARRAY_pAppShaderResources[shaderIndex + 1]
end


function getFragmentShader(this::AppShaderResources, shaderIndex)
        return this.FRAGMENT_ARRAY_pAppShaderResources[shaderIndex + 1]
end

