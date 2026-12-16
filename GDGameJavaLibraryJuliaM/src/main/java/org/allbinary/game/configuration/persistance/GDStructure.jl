#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

mutable struct GDStructure <: JObject
    Size::Int32
    GDStructure() = new(Int32(0))
end

const GDStructure_instanceValue = Ref{Any}(nothing)
const GDStructure_instanceSet = Ref(false)
function staticGet_instance(::Type{GDStructure})
    if !GDStructure_instanceSet[]
        GDStructure_instanceSet[] = true
        GDStructure_instanceValue[] = AllBinary.newGDStructure()
    end
    GDStructure_instanceValue[]
end
function staticSet_instance(::Type{GDStructure}, value)
    GDStructure_instanceSet[] = true
    GDStructure_instanceValue[] = value
end

function initFieldsGDStructure(this::GDStructure)
    this.Size = -(1 % Int32)
    nothing
end

function initGDStructure(this::GDStructure)
    initFieldsGDStructure(this)
end

function newGDStructure()
    this = GDStructure()
    initGDStructure(this)
    this
end


function getInstance(::Type{GDStructure})
        return staticGet_instance(GDStructure)
end


function getJSONType(this::GDStructure)
        throw(jNewException("RuntimeException", ""))
end


function toJSONAsString(this::GDStructure)
        throw(jNewException("RuntimeException", ""))
end

