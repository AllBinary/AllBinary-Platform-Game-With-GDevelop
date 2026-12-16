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
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.NullRotationAnimationFactory
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.graphics.GraphicsStrings
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.math.FrameUtil

# extends GDAnimationBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDRotationBehavior <: JObject
    frameUtil::Any
    rotationAnimationInterfaceArrayP::Any
    GDRotationBehavior() = new(nothing, nothing)
end


function initFieldsGDRotationBehavior(this::GDRotationBehavior)
    this.frameUtil = AllBinary.getInstance(FrameUtil)
    this.rotationAnimationInterfaceArrayP = AllBinary.getFactoryInstance(NullRotationAnimationFactory).NULL_ROTATION_ANIMATION_ARRAY
    nothing
end

function initGDRotationBehavior(this::GDRotationBehavior)
    jInitBase(:GDAnimationBehaviorBase, this)
    initFieldsGDRotationBehavior(this)
end

function newGDRotationBehavior()
    this = GDRotationBehavior()
    initGDRotationBehavior(this)
    this
end


function init(this::GDRotationBehavior, gdObject::jOverloadType(:GDObject), animationInterfaceFactoryInterfaceArray)
        local size::Int32 = jArrayLength(animationInterfaceFactoryInterfaceArray)
        local initIndexedAnimationInterfaceArray = jNewArray(Any, size, nothing)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            try
                initIndexedAnimationInterfaceArray[index + 1] = (AllBinary.getInstance(animationInterfaceFactoryInterfaceArray[index + 1], (0 % Int32)))
            catch e
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.toString(animationInterfaceFactoryInterfaceArray[index + 1])), " index: "), index)), this, commonStrings.CONSTRUCTOR, e)
                AllBinary.put(this.logUtil, AllBinary.toString(gdObject), this, commonStrings.CONSTRUCTOR, e)
            end
            finally
                index += Int32(1)
            end
            end
        end
        this.rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray
end


function setAnimationArray(this::GDRotationBehavior, rotationAnimationInterfaceArray)
        this.rotationAnimationInterfaceArrayP = (rotationAnimationInterfaceArray)
        nothing
end


function getRotationAnimationInterfaceArray(this::GDRotationBehavior)
        return this.rotationAnimationInterfaceArrayP
end


function set(this::GDRotationBehavior, gameLayer::jOverloadType(:GDGameLayer), gdObject::jOverloadType(:GDObject))
        local size::Int32 = jArrayLength(this.rotationAnimationInterfaceArrayP)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.setFrame(this.rotationAnimationInterfaceArrayP[index + 1], AllBinary.getFrameForAngle(this.frameUtil, jNarrow(Int16, (0 % Int32)), (1 % Int32)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function setRotation(this::GDRotationBehavior, gameLayer::jOverloadType(:GDGameLayer), angleAdjustment::Int16)
        local gdObject = gameLayer.gdObject
        local rotationAnimation = nothing
        rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation + 1]
        if jNarrow(Int32, angleAdjustment) > (0 % Int32)
            value = angleAdjustment
            while jNarrow(Int32, value) > (0 % Int32)
                AllBinary.nextRotation(rotationAnimation)
                value -= Int16(1)
            end
        else
            local value::Int16 = angleAdjustment
            while jNarrow(Int32, value) < (0 % Int32)
                AllBinary.previousRotation(rotationAnimation)
                value += Int16(1)
            end
        end
        nothing
end


function toString(this::GDRotationBehavior, gdObject::jOverloadType(:GDObject), stringBuffer::jOverloadType(:StringMaker))
        local rotationAnimation = this.rotationAnimationInterfaceArrayP[gdObject.animation + 1]
        AllBinary.appendint(AllBinary.append(stringBuffer, AllBinary.getInstance(GraphicsStrings).ANGLE), jNarrow(Int32, AllBinary.getAngle(AllBinary.getAngleInfoP(rotationAnimation))))
        nothing
end

