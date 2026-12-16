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
# package org.allbinary.game.layer
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.math.FrameUtil

# extends ResetAnimationBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ResetRotationAnimationBehavior <: JObject
    frameUtil_pResetRotationAnimationBehavior::Any
    ResetRotationAnimationBehavior() = new(nothing)
end

const ResetRotationAnimationBehavior_instanceValue = Ref{Any}(nothing)
const ResetRotationAnimationBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{ResetRotationAnimationBehavior})
    if !ResetRotationAnimationBehavior_instanceSet[]
        ResetRotationAnimationBehavior_instanceSet[] = true
        ResetRotationAnimationBehavior_instanceValue[] = AllBinary.newResetRotationAnimationBehavior()
    end
    ResetRotationAnimationBehavior_instanceValue[]
end
function staticSet_instance(::Type{ResetRotationAnimationBehavior}, value)
    ResetRotationAnimationBehavior_instanceSet[] = true
    ResetRotationAnimationBehavior_instanceValue[] = value
end

function initFieldsResetRotationAnimationBehavior(this::ResetRotationAnimationBehavior)
    this.frameUtil_pResetRotationAnimationBehavior = AllBinary.getInstance(FrameUtil)
    nothing
end

function initResetRotationAnimationBehavior(this::ResetRotationAnimationBehavior)
    jInitBase(:ResetAnimationBehavior, this)
    initFieldsResetRotationAnimationBehavior(this)
end

function newResetRotationAnimationBehavior()
    this = ResetRotationAnimationBehavior()
    initResetRotationAnimationBehavior(this)
    this
end


function getInstance(::Type{ResetRotationAnimationBehavior})
        return staticGet_instance(ResetRotationAnimationBehavior)
end


function resetAnimation(this::ResetRotationAnimationBehavior, indexedAnimationInterfaceArray, animationIndex)
        AllBinary.setFrame(indexedAnimationInterfaceArray[animationIndex + 1], AllBinary.getFrameForAngle(this.frameUtil_pResetRotationAnimationBehavior, jNarrow(Int16, (0 % Int32)), (1 % Int32)))
        nothing
end

