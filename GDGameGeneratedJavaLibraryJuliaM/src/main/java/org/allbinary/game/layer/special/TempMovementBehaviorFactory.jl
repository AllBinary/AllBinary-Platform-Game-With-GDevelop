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

mutable struct TempMovementBehaviorFactory <: JObject
    movementBehavior::Any
    TempMovementBehaviorFactory() = new(nothing)
end

const TempMovementBehaviorFactory_instanceValue = Ref{Any}(nothing)
const TempMovementBehaviorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{TempMovementBehaviorFactory})
    if !TempMovementBehaviorFactory_instanceSet[]
        TempMovementBehaviorFactory_instanceSet[] = true
        TempMovementBehaviorFactory_instanceValue[] = AllBinary.newTempMovementBehaviorFactory()
    end
    TempMovementBehaviorFactory_instanceValue[]
end
function staticSet_instance(::Type{TempMovementBehaviorFactory}, value)
    TempMovementBehaviorFactory_instanceSet[] = true
    TempMovementBehaviorFactory_instanceValue[] = value
end

function initFieldsTempMovementBehaviorFactory(this::TempMovementBehaviorFactory)
    this.movementBehavior = staticGet_NULL_TEMP_MOVEMENT_BEHAVIOR(TempMovementBehavior)
    nothing
end

function initTempMovementBehaviorFactory(this::TempMovementBehaviorFactory)
    initFieldsTempMovementBehaviorFactory(this)
end

function newTempMovementBehaviorFactory()
    this = TempMovementBehaviorFactory()
    initTempMovementBehaviorFactory(this)
    this
end


function getInstance(::Type{TempMovementBehaviorFactory})
        return staticGet_instance(TempMovementBehaviorFactory)
end

