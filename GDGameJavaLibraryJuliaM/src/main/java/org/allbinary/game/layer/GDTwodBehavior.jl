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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker

mutable struct GDTwodBehavior <: JObject
    animationBehavior_pGDTwodBehavior::Any
    rotationRemainder_pGDTwodBehavior::Float32
    GDTwodBehavior() = new(nothing, 0.0f0)
end


function initFieldsGDTwodBehavior(this::GDTwodBehavior)
    
    
    nothing
end


function initGDTwodBehavior(this::GDTwodBehavior, animationBehavior::jOverloadType(:GDAnimationBehaviorBase))
        initFieldsGDTwodBehavior(this)
        this.animationBehavior_pGDTwodBehavior = animationBehavior
        nothing
end

function newGDTwodBehavior(animationBehavior::jOverloadType(:GDAnimationBehaviorBase))
    initializeJavaClass(GDTwodBehavior)
    this = GDTwodBehavior()
    initGDTwodBehavior(this, animationBehavior)
    this
end


function process(this::GDTwodBehavior, gdObject::jOverloadType(:GDObject), rotationAnimation::jOverloadType(:RotationAnimation))
        nothing
        nothing
end


function reset(this::GDTwodBehavior, gameLayer::jOverloadType(:GDGameLayer), gdObject::jOverloadType(:GDObject))
        this.rotationRemainder_pGDTwodBehavior = 0.0f0
        AllBinary.set(this.animationBehavior_pGDTwodBehavior, gameLayer, gdObject)
        nothing
end


function updateRotation(this::GDTwodBehavior, gameLayer::jOverloadType(:GDGameLayer), timeDelta)
        local gdObject = gameLayer.gdObject
        local newPortion::Float32 = (jDivide(gdObject.rotationP * timeDelta, 1000.0f0))
        this.rotationRemainder_pGDTwodBehavior = jAdd(this.rotationRemainder_pGDTwodBehavior, newPortion)
        local angleAdjustment::Int16 = (jToInt32(this.rotationRemainder_pGDTwodBehavior) % Int16)
        if jNarrow(Int32, angleAdjustment) != (0 % Int32)
            local adjustedAngle2::Int32 = jAdd(gdObject.angleP, angleAdjustment)
            while adjustedAngle2 > (359 % Int32)
                adjustedAngle2 -= (360 % Int32)
            end
            while adjustedAngle2 < (0 % Int32)
                adjustedAngle2 += (360 % Int32)
            end
            AllBinary.setAngle(gdObject, jNarrow(Int16, adjustedAngle2))
            gdObject.angleP = jNarrow(Int16, adjustedAngle2)
            AllBinary.setRotation(AllBinary.getAnimationBehavior(this), gameLayer, angleAdjustment)
            this.rotationRemainder_pGDTwodBehavior -= Float32(angleAdjustment)
        else
            nothing
        end
        nothing
end


function getAnimationBehavior(this::GDTwodBehavior)
        return this.animationBehavior_pGDTwodBehavior
end

