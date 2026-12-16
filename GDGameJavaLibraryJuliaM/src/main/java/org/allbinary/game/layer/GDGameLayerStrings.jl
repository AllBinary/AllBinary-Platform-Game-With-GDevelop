#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct GDGameLayerStrings <: JObject
    ADD_FORCE_AL::Any
    LENGTH::Any
    MULTIPLE_TIMES::Any
    GDGameLayerStrings() = new(nothing, nothing, nothing)
end

const GDGameLayerStrings_instanceValue = Ref{Any}(nothing)
const GDGameLayerStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGameLayerStrings})
    if !GDGameLayerStrings_instanceSet[]
        GDGameLayerStrings_instanceSet[] = true
        GDGameLayerStrings_instanceValue[] = AllBinary.newGDGameLayerStrings()
    end
    GDGameLayerStrings_instanceValue[]
end
function staticSet_instance(::Type{GDGameLayerStrings}, value)
    GDGameLayerStrings_instanceSet[] = true
    GDGameLayerStrings_instanceValue[] = value
end

function initFieldsGDGameLayerStrings(this::GDGameLayerStrings)
    this.ADD_FORCE_AL = "AddForceUsingPolarCoordinates"
    this.LENGTH = "length: "
    this.MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: "
    nothing
end

function initGDGameLayerStrings(this::GDGameLayerStrings)
    initFieldsGDGameLayerStrings(this)
end

function newGDGameLayerStrings()
    this = GDGameLayerStrings()
    initGDGameLayerStrings(this)
    this
end


function getInstance(::Type{GDGameLayerStrings})
        return staticGet_instance(GDGameLayerStrings)
end

