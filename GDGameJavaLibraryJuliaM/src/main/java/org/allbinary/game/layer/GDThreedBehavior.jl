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
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.logic.string.StringMaker

# extends GDTwodBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDThreedBehavior <: JObject
    rotationAnimationInterfaceArray_pGDThreedBehavior::Any
    rotationRemainderZ_pGDThreedBehavior::Float32
    GDThreedBehavior() = new(nothing, 0.0f0)
end


function initFieldsGDThreedBehavior(this::GDThreedBehavior)
    
    
    nothing
end


function initGDThreedBehavior(this::GDThreedBehavior, animationBehavior::jOverloadType(:GDAnimationBehaviorBase), rotationAnimationInterfaceArray)
        jInitBase(:GDTwodBehavior, this, animationBehavior)
        initFieldsGDThreedBehavior(this)
        this.rotationAnimationInterfaceArray_pGDThreedBehavior = rotationAnimationInterfaceArray
        nothing
end

function newGDThreedBehavior(animationBehavior::jOverloadType(:GDAnimationBehaviorBase), rotationAnimationInterfaceArray)
    initializeJavaClass(GDThreedBehavior)
    this = GDThreedBehavior()
    initGDThreedBehavior(this, animationBehavior, rotationAnimationInterfaceArray)
    this
end


function reset(this::GDThreedBehavior, gameLayer::jOverloadType(:GDGameLayer), gdObject::jOverloadType(:GDObject))
        jSuperInvoke(AllBinary.reset, GDTwodBehavior, this, gameLayer, gdObject)
        this.rotationRemainderZ_pGDThreedBehavior = 0.0f0
        nothing
end


function updateRotation(this::GDThreedBehavior, gameLayer::jOverloadType(:GDGameLayer), timeDelta)
        jSuperInvoke(AllBinary.updateRotation, GDTwodBehavior, this, gameLayer, timeDelta)
        local gdObject = gameLayer.gdObject
        local newPortion::Float32 = (jDivide(gdObject.rotationZP * timeDelta, 1000.0f0))
        this.rotationRemainderZ_pGDThreedBehavior = jAdd(this.rotationRemainderZ_pGDThreedBehavior, newPortion)
        local angleAdjustment::Int16 = (jToInt32(this.rotationRemainderZ_pGDThreedBehavior) % Int16)
        if jNarrow(Int32, angleAdjustment) != (0 % Int32)
            gdObject.angleP = jNarrow(Int16, (jAdd(gdObject.angleP, angleAdjustment)))
            AllBinary.setRotationZ(this, gdObject, angleAdjustment)
            this.rotationRemainderZ_pGDThreedBehavior -= Float32(angleAdjustment)
        else
            nothing
        end
        nothing
end


function setRotationZ(this::GDThreedBehavior, gdObject::jOverloadType(:GDObject), angleAdjustment::Int16)
        local rotationAnimation = this.rotationAnimationInterfaceArray_pGDThreedBehavior[gdObject.animation + 1]
        if jNarrow(Int32, angleAdjustment) > (0 % Int32)
            value = angleAdjustment
            while jNarrow(Int32, value) > (0 % Int32)
                AllBinary.nextRotationZ(rotationAnimation)
                value -= Int16(1)
            end
        else
            local value::Int16 = angleAdjustment
            while jNarrow(Int32, value) < (0 % Int32)
                AllBinary.previousRotationZ(rotationAnimation)
                value += Int16(1)
            end
        end
        nothing
end

