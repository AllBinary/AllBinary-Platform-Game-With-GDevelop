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
# package org.allbinary.game.layout

mutable struct GDObjectStrings <: JObject
    GDOBJECT::Any
    NAME::Any
    GD_GAME_LAYER_WAS_NULL::Any
    CALLING_GDNODE::Any
    GDObjectStrings() = new(nothing, nothing, nothing, nothing)
end

const GDObjectStrings_instanceValue = Ref{Any}(nothing)
const GDObjectStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{GDObjectStrings})
    if !GDObjectStrings_instanceSet[]
        GDObjectStrings_instanceSet[] = true
        GDObjectStrings_instanceValue[] = AllBinary.newGDObjectStrings()
    end
    GDObjectStrings_instanceValue[]
end
function staticSet_instance(::Type{GDObjectStrings}, value)
    GDObjectStrings_instanceSet[] = true
    GDObjectStrings_instanceValue[] = value
end

function initFieldsGDObjectStrings(this::GDObjectStrings)
    this.GDOBJECT = "GDObject"
    this.NAME = "name"
    this.GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null"
    this.CALLING_GDNODE = " calling GDNode: "
    nothing
end

function initGDObjectStrings(this::GDObjectStrings)
    initFieldsGDObjectStrings(this)
end

function newGDObjectStrings()
    this = GDObjectStrings()
    initGDObjectStrings(this)
    this
end


function getInstance(::Type{GDObjectStrings})
        return staticGet_instance(GDObjectStrings)
end

