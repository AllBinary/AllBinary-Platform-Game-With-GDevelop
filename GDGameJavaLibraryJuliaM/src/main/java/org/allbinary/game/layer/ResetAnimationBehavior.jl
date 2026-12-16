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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.math.FrameUtil
# java-import org.allbinary.string.CommonStrings

mutable struct ResetAnimationBehavior <: JObject
    ResetAnimationBehavior() = new()
end

const ResetAnimationBehavior_instanceValue = Ref{Any}(nothing)
const ResetAnimationBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{ResetAnimationBehavior})
    if !ResetAnimationBehavior_instanceSet[]
        ResetAnimationBehavior_instanceSet[] = true
        ResetAnimationBehavior_instanceValue[] = AllBinary.newResetAnimationBehavior()
    end
    ResetAnimationBehavior_instanceValue[]
end
function staticSet_instance(::Type{ResetAnimationBehavior}, value)
    ResetAnimationBehavior_instanceSet[] = true
    ResetAnimationBehavior_instanceValue[] = value
end

function initFieldsResetAnimationBehavior(this::ResetAnimationBehavior)
    nothing
end

function initResetAnimationBehavior(this::ResetAnimationBehavior)
    initFieldsResetAnimationBehavior(this)
end

function newResetAnimationBehavior()
    this = ResetAnimationBehavior()
    initResetAnimationBehavior(this)
    this
end


function getInstance(::Type{ResetAnimationBehavior})
        return staticGet_instance(ResetAnimationBehavior)
end


function resetAnimation(this::ResetAnimationBehavior, indexedAnimationInterfaceArray, animationIndex)
        AllBinary.setFrame(indexedAnimationInterfaceArray[animationIndex + 1], (0 % Int32))
        nothing
end

