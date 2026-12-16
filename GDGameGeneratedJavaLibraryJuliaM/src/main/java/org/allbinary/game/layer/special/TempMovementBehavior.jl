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

mutable struct TempMovementBehavior <: JObject
    TempMovementBehavior() = new()
end

const TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORValue = Ref{Any}(nothing)
const TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORSet = Ref(false)
function staticGet_NULL_TEMP_MOVEMENT_BEHAVIOR(::Type{TempMovementBehavior})
    if !TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORSet[]
        TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORSet[] = true
        TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORValue[] = AllBinary.newTempMovementBehavior()
    end
    TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORValue[]
end
function staticSet_NULL_TEMP_MOVEMENT_BEHAVIOR(::Type{TempMovementBehavior}, value)
    TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORSet[] = true
    TempMovementBehavior_NULL_TEMP_MOVEMENT_BEHAVIORValue[] = value
end

function initFieldsTempMovementBehavior(this::TempMovementBehavior)
    nothing
end

function initTempMovementBehavior(this::TempMovementBehavior)
    initFieldsTempMovementBehavior(this)
end

function newTempMovementBehavior()
    this = TempMovementBehavior()
    initTempMovementBehavior(this)
    this
end

