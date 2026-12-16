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
# package org.allbinary.game.layout

mutable struct GDStrings <: JObject
    CANVAS_NEW::Any
    SCENE_NEW::Any
    LONG_RUNNING_WHILE_LOOP::Any
    GDStrings() = new(nothing, nothing, nothing)
end

const GDStrings_instanceValue = Ref{Any}(nothing)
const GDStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{GDStrings})
    if !GDStrings_instanceSet[]
        GDStrings_instanceSet[] = true
        GDStrings_instanceValue[] = AllBinary.newGDStrings()
    end
    GDStrings_instanceValue[]
end
function staticSet_instance(::Type{GDStrings}, value)
    GDStrings_instanceSet[] = true
    GDStrings_instanceValue[] = value
end

function initFieldsGDStrings(this::GDStrings)
    this.CANVAS_NEW = "Canvas is to new to process this action: "
    this.SCENE_NEW = "Scene is to new to process this action: "
    this.LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: "
    nothing
end

function initGDStrings(this::GDStrings)
    initFieldsGDStrings(this)
end

function newGDStrings()
    this = GDStrings()
    initGDStrings(this)
    this
end


function getInstance(::Type{GDStrings})
        return staticGet_instance(GDStrings)
end

