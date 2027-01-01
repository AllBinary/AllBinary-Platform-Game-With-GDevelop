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
    initializeJavaClass(GDIndividualAnimationBehavior)
    if !GDIndividualAnimationBehavior_instanceSet[]
        GDIndividualAnimationBehavior_instanceSet[] = true
        GDIndividualAnimationBehavior_instanceValue[] = AllBinary.newGDIndividualAnimationBehavior()
    end
    GDIndividualAnimationBehavior_instanceValue[]
end
function staticSet_instance(::Type{GDIndividualAnimationBehavior}, value)
    initializeJavaClass(GDIndividualAnimationBehavior)
    GDIndividualAnimationBehavior_instanceSet[] = true
    GDIndividualAnimationBehavior_instanceValue[] = value
end
const GDIndividualAnimationBehavior_javaInit = JClassInit()
function initializeJavaClass(::Type{GDIndividualAnimationBehavior})
    GDIndividualAnimationBehavior_javaInit.state[] == 2 && return nothing
    jInitialize!(GDIndividualAnimationBehavior_javaInit, GDIndividualAnimationBehavior) do
        GDIndividualAnimationBehavior_instanceValue[] = nothing
        GDIndividualAnimationBehavior_instanceSet[] = true
        initializeJavaClass(GDAnimationBehaviorBase)
        GDIndividualAnimationBehavior_instanceValue[] = AllBinary.newGDIndividualAnimationBehavior()
    end
    nothing
end


function initFieldsGDIndividualAnimationBehavior(this::GDIndividualAnimationBehavior)
    nothing
end

function initGDIndividualAnimationBehavior(this::GDIndividualAnimationBehavior)
    jInitBase(:GDAnimationBehaviorBase, this)
    initFieldsGDIndividualAnimationBehavior(this)
end

function newGDIndividualAnimationBehavior()
    initializeJavaClass(GDIndividualAnimationBehavior)
    this = GDIndividualAnimationBehavior()
    initGDIndividualAnimationBehavior(this)
    this
end


function getInstance(::Type{GDIndividualAnimationBehavior})
        initializeJavaClass(GDIndividualAnimationBehavior)
        return staticGet_instance(GDIndividualAnimationBehavior)
end


function hasAnimationEnded(::Type{GDIndividualAnimationBehavior}, current::jOverloadType(:IndexedAnimation))
        initializeJavaClass(GDIndividualAnimationBehavior)
        if !AllBinary.isLastFrame(current) || !(Base.isa(AllBinary.getAnimationBehavior(current), IndexedAnimationBehavior))
            return false
        end
        local behavior = (AllBinary.getAnimationBehavior(current))
        return behavior.loopTotal >= (0 % Int32) && behavior.elapsedTime >= behavior.frameDelayTime
end


function animate(this::GDIndividualAnimationBehavior, gdObject::jOverloadType(:GDObject), initIndexedAnimationInterfaceArray, timeDelta)
        timeDelta = jAs(Int64, timeDelta)
        try
            if timeDelta <= Int64(0) || gdObject.timeScale == (0 % Int32)
                return
            end
            local indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation + 1]
            local expected::Int32 = AllBinary.animationFrameCount(gdObject)
            if expected > (0 % Int32) && expected != AllBinary.getSize(indexedAnimation)
                return
            end
            local timing = (AllBinary.getAnimationBehavior(indexedAnimation))
            local forward::Bool = gdObject.timeScale > (0 % Int32)
            local looping::Bool = timing.loopTotal < (0 % Int32)
            local delay::Int64 = timing.frameDelayTime
            local scaledDelta::Int64 = jMath_round(jMul(timeDelta, Base.abs(Float64(gdObject.timeScale))))
            local elapsed::Int64 = jAdd(Base.min(timing.elapsedTime, staticGet_MAX_VALUE(Long) - scaledDelta), scaledDelta)
            local steps::Int64 = (delay > Int64(0) ? jDivide(elapsed, delay) : Int64(1))
            timing.elapsedTime = (delay > Int64(0) ? elapsed % delay : Int64(0))
            local size::Int32 = AllBinary.getSize(indexedAnimation)
            if looping && size > (0 % Int32)
                steps %= jNarrow(Int64, size)
            else
                steps = Base.min(steps, Base.max((1 % Int32), size))
            end
            while steps > Int64(0)
                if !looping && forward && AllBinary.isLastFrame(indexedAnimation)
                    timing.elapsedTime = delay
                    break
                end
                if forward
                    AllBinary.nextFrame(indexedAnimation)
                else
                    AllBinary.previousFrame(indexedAnimation)
                end
                steps -= 1
            end
        catch jError
            local e = jCaught(jError)
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "animate", e)
        end
        nothing
end

