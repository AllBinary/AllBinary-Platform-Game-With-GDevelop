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
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.string.CommonStrings

# extends GDAnimationBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSingleAnimationBehavior <: JObject
    elapsedTime_pGDSingleAnimationBehavior::Int64
    GDSingleAnimationBehavior() = new(Int64(0))
end

const GDSingleAnimationBehavior_instanceValue = Ref{Any}(nothing)
const GDSingleAnimationBehavior_instanceSet = Ref(false)
function staticGet_instance(::Type{GDSingleAnimationBehavior})
    if !GDSingleAnimationBehavior_instanceSet[]
        GDSingleAnimationBehavior_instanceSet[] = true
        GDSingleAnimationBehavior_instanceValue[] = AllBinary.newGDSingleAnimationBehavior()
    end
    GDSingleAnimationBehavior_instanceValue[]
end
function staticSet_instance(::Type{GDSingleAnimationBehavior}, value)
    GDSingleAnimationBehavior_instanceSet[] = true
    GDSingleAnimationBehavior_instanceValue[] = value
end

function initFieldsGDSingleAnimationBehavior(this::GDSingleAnimationBehavior)
    this.elapsedTime_pGDSingleAnimationBehavior = Int64(0)
    nothing
end

function initGDSingleAnimationBehavior(this::GDSingleAnimationBehavior)
    jInitBase(:GDAnimationBehaviorBase, this)
    initFieldsGDSingleAnimationBehavior(this)
end

function newGDSingleAnimationBehavior()
    this = GDSingleAnimationBehavior()
    initGDSingleAnimationBehavior(this)
    this
end


function getInstance(::Type{GDSingleAnimationBehavior})
        return staticGet_instance(GDSingleAnimationBehavior)
end


function animate(this::GDSingleAnimationBehavior, gdObject::jOverloadType(:GDObject), initIndexedAnimationInterfaceArray, timeDelta)
        try
            this.elapsedTime_pGDSingleAnimationBehavior += timeDelta
            if this.elapsedTime_pGDSingleAnimationBehavior > Int64(200)
                this.elapsedTime_pGDSingleAnimationBehavior = this.elapsedTime_pGDSingleAnimationBehavior - Int64(200)
                AllBinary.nextFrame(initIndexedAnimationInterfaceArray[gdObject.animation + 1])
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "animate", e)
        end
        nothing
end

