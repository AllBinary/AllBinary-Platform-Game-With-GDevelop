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
# package org.allbinary.graphics.threed.min3d

mutable struct PlatformAppShaderResources <: JObject
    PlatformAppShaderResources() = new()
end

const PlatformAppShaderResources_instanceValue = Ref{Any}(nothing)
const PlatformAppShaderResources_instanceSet = Ref(false)
function staticGet_instance(::Type{PlatformAppShaderResources})
    if !PlatformAppShaderResources_instanceSet[]
        PlatformAppShaderResources_instanceSet[] = true
        PlatformAppShaderResources_instanceValue[] = AllBinary.newPlatformAppShaderResources()
    end
    PlatformAppShaderResources_instanceValue[]
end
function staticSet_instance(::Type{PlatformAppShaderResources}, value)
    PlatformAppShaderResources_instanceSet[] = true
    PlatformAppShaderResources_instanceValue[] = value
end

function initFieldsPlatformAppShaderResources(this::PlatformAppShaderResources)
    nothing
end

function initPlatformAppShaderResources(this::PlatformAppShaderResources)
    initFieldsPlatformAppShaderResources(this)
end

function newPlatformAppShaderResources()
    this = PlatformAppShaderResources()
    initPlatformAppShaderResources(this)
    this
end


function getInstance(::Type{PlatformAppShaderResources})
        return staticGet_instance(PlatformAppShaderResources)
end


function add(this::PlatformAppShaderResources)
        nothing
        nothing
end

