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
# package org.allbinary.game.layer
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.IndexedAnimationBehavior
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.string.CommonStrings

# extends GDAnimationBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDIndividualAnimationBehavior <: JObject
    GDIndividualAnimationBehavior() = new()
end

const GDIndividualAnimationBehavior_instanceValue = Ref{Any}(nothing)
const GDIndividualAnimationBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{GDIndividualAnimationBehavior})
    if !GDIndividualAnimationBehavior_instanceSet[]
        GDIndividualAnimationBehavior_instanceSet[] = true
        GDIndividualAnimationBehavior_instanceValue[] = AllBinary.newGDIndividualAnimationBehavior()
    end
    GDIndividualAnimationBehavior_instanceValue[]
end
function staticSet_instance(::Type{GDIndividualAnimationBehavior}, value)
    GDIndividualAnimationBehavior_instanceSet[] = true
    GDIndividualAnimationBehavior_instanceValue[] = value
end

function initFieldsGDIndividualAnimationBehavior(this::GDIndividualAnimationBehavior)
    nothing
end

function initGDIndividualAnimationBehavior(this::GDIndividualAnimationBehavior)
    jInitBase(:GDAnimationBehaviorBase, this)
    initFieldsGDIndividualAnimationBehavior(this)
end

function newGDIndividualAnimationBehavior()
    this = GDIndividualAnimationBehavior()
    initGDIndividualAnimationBehavior(this)
    this
end


function getInstance(::Type{GDIndividualAnimationBehavior})
        return staticGet_instance(GDIndividualAnimationBehavior)
end


function animate(this::GDIndividualAnimationBehavior, gdObject::jOverloadType(:GDObject), initIndexedAnimationInterfaceArray, timeDelta)
        try
            local indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation + 1]
            local indexedAnimationBehavior = (AllBinary.getAnimationBehavior(indexedAnimation))
            if indexedAnimationBehavior.loopTotal < (0 % Int32) || !AllBinary.isLastFrame(indexedAnimation)
                indexedAnimationBehavior.elapsedTime += timeDelta
                if indexedAnimationBehavior.elapsedTime > (jDivide(indexedAnimationBehavior.frameDelayTime, Base.abs(gdObject.timeScale)))
                    indexedAnimationBehavior.elapsedTime = (0 % Int32)
                    if gdObject.timeScale > (0 % Int32)
                        AllBinary.nextFrame(indexedAnimation)
                    else
                        AllBinary.previousFrame(indexedAnimation)
                    end
                end
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "animate", e)
        end
        nothing
end

