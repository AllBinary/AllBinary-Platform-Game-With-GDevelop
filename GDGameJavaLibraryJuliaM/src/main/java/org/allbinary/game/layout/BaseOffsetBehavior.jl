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

mutable struct BaseOffsetBehavior <: JObject
    BaseOffsetBehavior() = new()
end

const BaseOffsetBehavior_instanceValue = Ref{Any}(nothing)
const BaseOffsetBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{BaseOffsetBehavior})
    if !BaseOffsetBehavior_instanceSet[]
        BaseOffsetBehavior_instanceSet[] = true
        BaseOffsetBehavior_instanceValue[] = AllBinary.newBaseOffsetBehavior()
    end
    BaseOffsetBehavior_instanceValue[]
end
function staticSet_instance(::Type{BaseOffsetBehavior}, value)
    BaseOffsetBehavior_instanceSet[] = true
    BaseOffsetBehavior_instanceValue[] = value
end

function initFieldsBaseOffsetBehavior(this::BaseOffsetBehavior)
    nothing
end

function initBaseOffsetBehavior(this::BaseOffsetBehavior)
    initFieldsBaseOffsetBehavior(this)
end

function newBaseOffsetBehavior()
    this = BaseOffsetBehavior()
    initBaseOffsetBehavior(this)
    this
end


function getInstance(::Type{BaseOffsetBehavior})
        return staticGet_instance(BaseOffsetBehavior)
end


function PointX(this::BaseOffsetBehavior, value)
        return (0 % Int32)
end


function PointY(this::BaseOffsetBehavior, value)
        return (0 % Int32)
end

