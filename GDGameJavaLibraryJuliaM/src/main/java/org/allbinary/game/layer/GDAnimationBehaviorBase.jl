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
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogUtil

mutable struct GDAnimationBehaviorBase <: JObject
    logUtil::Any
    GDAnimationBehaviorBase() = new(nothing)
end

const GDAnimationBehaviorBase_instanceValue = Ref{Any}(nothing)
const GDAnimationBehaviorBase_instanceSet = Ref(false)
function staticGet_instance(::Type{GDAnimationBehaviorBase})
    if !GDAnimationBehaviorBase_instanceSet[]
        GDAnimationBehaviorBase_instanceSet[] = true
        GDAnimationBehaviorBase_instanceValue[] = AllBinary.newGDAnimationBehaviorBase()
    end
    GDAnimationBehaviorBase_instanceValue[]
end
function staticSet_instance(::Type{GDAnimationBehaviorBase}, value)
    GDAnimationBehaviorBase_instanceSet[] = true
    GDAnimationBehaviorBase_instanceValue[] = value
end

function initFieldsGDAnimationBehaviorBase(this::GDAnimationBehaviorBase)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initGDAnimationBehaviorBase(this::GDAnimationBehaviorBase)
    initFieldsGDAnimationBehaviorBase(this)
end

function newGDAnimationBehaviorBase()
    this = GDAnimationBehaviorBase()
    initGDAnimationBehaviorBase(this)
    this
end


function getInstance(::Type{GDAnimationBehaviorBase})
        return staticGet_instance(GDAnimationBehaviorBase)
end


function init(this::GDAnimationBehaviorBase, gdObject::jOverloadType(:GDObject), animationInterfaceFactoryInterfaceArray)
        local size::Int32 = jArrayLength(animationInterfaceFactoryInterfaceArray)
        local initIndexedAnimationInterfaceArray = jNewArray(Any, size, nothing)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            try
                initIndexedAnimationInterfaceArray[index + 1] = (AllBinary.getInstance(animationInterfaceFactoryInterfaceArray[index + 1], AllBinary.hashCode(gdObject)))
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
        return initIndexedAnimationInterfaceArray
end


function setAnimationArray(this::GDAnimationBehaviorBase, rotationAnimationInterfaceArray)
        nothing
        nothing
end


function add(this::GDAnimationBehaviorBase, gameLayer::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function set(this::GDAnimationBehaviorBase, gameLayer::jOverloadType(:GDGameLayer), gdObject::jOverloadType(:GDObject))
        nothing
        nothing
end


function setRotation(this::GDAnimationBehaviorBase, gameLayer::jOverloadType(:GDGameLayer), angleAdjustment::Int16)
        nothing
        nothing
end


function animate(this::GDAnimationBehaviorBase, gdObject::jOverloadType(:GDObject), initIndexedAnimationInterfaceArray, timeDelta)
        nothing
        nothing
end


function toString(this::GDAnimationBehaviorBase, gdObject::jOverloadType(:GDObject), stringBuffer::jOverloadType(:StringMaker))
        nothing
        nothing
end

