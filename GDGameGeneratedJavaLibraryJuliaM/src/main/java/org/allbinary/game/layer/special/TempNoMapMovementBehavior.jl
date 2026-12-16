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
mutable struct TempNoMapMovementBehavior <: JObject
    TempNoMapMovementBehavior() = new()
end

const TempNoMapMovementBehavior_instanceValue = Ref{Any}(nothing)
const TempNoMapMovementBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{TempNoMapMovementBehavior})
    if !TempNoMapMovementBehavior_instanceSet[]
        TempNoMapMovementBehavior_instanceSet[] = true
        TempNoMapMovementBehavior_instanceValue[] = AllBinary.newTempNoMapMovementBehavior()
    end
    TempNoMapMovementBehavior_instanceValue[]
end
function staticSet_instance(::Type{TempNoMapMovementBehavior}, value)
    TempNoMapMovementBehavior_instanceSet[] = true
    TempNoMapMovementBehavior_instanceValue[] = value
end

function initFieldsTempNoMapMovementBehavior(this::TempNoMapMovementBehavior)
    nothing
end

function initTempNoMapMovementBehavior(this::TempNoMapMovementBehavior)
    jInitBase(:TempMovementBehavior, this)
    initFieldsTempNoMapMovementBehavior(this)
end

function newTempNoMapMovementBehavior()
    this = TempNoMapMovementBehavior()
    initTempNoMapMovementBehavior(this)
    this
end


function getInstance(::Type{TempNoMapMovementBehavior})
        return staticGet_instance(TempNoMapMovementBehavior)
end

