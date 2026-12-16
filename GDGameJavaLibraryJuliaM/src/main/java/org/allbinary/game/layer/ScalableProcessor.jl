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

# extends ScalableBaseProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScalableProcessor <: JObject
    ScalableProcessor() = new()
end

const ScalableProcessor_instanceValue = Ref{Any}(nothing)
const ScalableProcessor_instanceSet = Ref(false)
function staticGet_instance(::Type{ScalableProcessor})
    if !ScalableProcessor_instanceSet[]
        ScalableProcessor_instanceSet[] = true
        ScalableProcessor_instanceValue[] = AllBinary.newScalableProcessor()
    end
    ScalableProcessor_instanceValue[]
end
function staticSet_instance(::Type{ScalableProcessor}, value)
    ScalableProcessor_instanceSet[] = true
    ScalableProcessor_instanceValue[] = value
end

function initFieldsScalableProcessor(this::ScalableProcessor)
    nothing
end

function initScalableProcessor(this::ScalableProcessor)
    jInitBase(:ScalableBaseProcessor, this)
    initFieldsScalableProcessor(this)
end

function newScalableProcessor()
    this = ScalableProcessor()
    initScalableProcessor(this)
    this
end


function getInstance(::Type{ScalableProcessor})
        return staticGet_instance(ScalableProcessor)
end


function process(this::ScalableProcessor, gameLayer::jOverloadType(:GDGameLayer), initIndexedAnimationInterface::jOverloadType(:IndexedAnimation))
        local gdObject = gameLayer.gdObject
        AllBinary.setScale(initIndexedAnimationInterface, gdObject.scaleX, gdObject.scaleY)
        nothing
end

