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

mutable struct ScalableBaseProcessor <: JObject
    ScalableBaseProcessor() = new()
end

const ScalableBaseProcessor_instanceValue = Ref{Any}(nothing)
const ScalableBaseProcessor_instanceSet = Ref(false)
function staticGet_instance(::Type{ScalableBaseProcessor})
    if !ScalableBaseProcessor_instanceSet[]
        ScalableBaseProcessor_instanceSet[] = true
        ScalableBaseProcessor_instanceValue[] = AllBinary.newScalableBaseProcessor()
    end
    ScalableBaseProcessor_instanceValue[]
end
function staticSet_instance(::Type{ScalableBaseProcessor}, value)
    ScalableBaseProcessor_instanceSet[] = true
    ScalableBaseProcessor_instanceValue[] = value
end

function initFieldsScalableBaseProcessor(this::ScalableBaseProcessor)
    nothing
end

function initScalableBaseProcessor(this::ScalableBaseProcessor)
    initFieldsScalableBaseProcessor(this)
end

function newScalableBaseProcessor()
    this = ScalableBaseProcessor()
    initScalableBaseProcessor(this)
    this
end


function getInstance(::Type{ScalableBaseProcessor})
        return staticGet_instance(ScalableBaseProcessor)
end


function process(this::ScalableBaseProcessor, gameLayer::jOverloadType(:GDGameLayer), initIndexedAnimationInterface::jOverloadType(:IndexedAnimation))
        nothing
        nothing
end

