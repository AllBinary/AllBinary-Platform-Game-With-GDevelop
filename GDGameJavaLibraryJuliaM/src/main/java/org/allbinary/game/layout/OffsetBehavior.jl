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

# extends BaseOffsetBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OffsetBehavior <: JObject
    OffsetBehavior() = new()
end

const OffsetBehavior_instanceValue = Ref{Any}(nothing)
const OffsetBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{OffsetBehavior})
    if !OffsetBehavior_instanceSet[]
        OffsetBehavior_instanceSet[] = true
        OffsetBehavior_instanceValue[] = AllBinary.newOffsetBehavior()
    end
    OffsetBehavior_instanceValue[]
end
function staticSet_instance(::Type{OffsetBehavior}, value)
    OffsetBehavior_instanceSet[] = true
    OffsetBehavior_instanceValue[] = value
end

function initFieldsOffsetBehavior(this::OffsetBehavior)
    nothing
end

function initOffsetBehavior(this::OffsetBehavior)
    jInitBase(:BaseOffsetBehavior, this)
    initFieldsOffsetBehavior(this)
end

function newOffsetBehavior()
    this = OffsetBehavior()
    initOffsetBehavior(this)
    this
end


function getInstance(::Type{OffsetBehavior})
        return staticGet_instance(OffsetBehavior)
end


function PointX(this::OffsetBehavior, value)
        return value
end


function PointY(this::OffsetBehavior, value)
        return value
end

