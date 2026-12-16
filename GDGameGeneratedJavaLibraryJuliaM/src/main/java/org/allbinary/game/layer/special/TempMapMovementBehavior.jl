#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.special

# extends TempMovementBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TempMapMovementBehavior <: JObject
    TempMapMovementBehavior() = new()
end

const TempMapMovementBehavior_instanceValue = Ref{Any}(nothing)
const TempMapMovementBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{TempMapMovementBehavior})
    if !TempMapMovementBehavior_instanceSet[]
        TempMapMovementBehavior_instanceSet[] = true
        TempMapMovementBehavior_instanceValue[] = AllBinary.newTempMapMovementBehavior()
    end
    TempMapMovementBehavior_instanceValue[]
end
function staticSet_instance(::Type{TempMapMovementBehavior}, value)
    TempMapMovementBehavior_instanceSet[] = true
    TempMapMovementBehavior_instanceValue[] = value
end

function initFieldsTempMapMovementBehavior(this::TempMapMovementBehavior)
    nothing
end

function initTempMapMovementBehavior(this::TempMapMovementBehavior)
    jInitBase(:TempMovementBehavior, this)
    initFieldsTempMapMovementBehavior(this)
end

function newTempMapMovementBehavior()
    this = TempMapMovementBehavior()
    initTempMapMovementBehavior(this)
    this
end


function getInstance(::Type{TempMapMovementBehavior})
        return staticGet_instance(TempMapMovementBehavior)
end

