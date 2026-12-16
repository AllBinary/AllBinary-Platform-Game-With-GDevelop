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

# extends GDAnimationBehaviorBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSingleAnimationBehaviorFactory <: JObject
    GDSingleAnimationBehaviorFactory() = new()
end

const GDSingleAnimationBehaviorFactory_instanceValue = Ref{Any}(nothing)
const GDSingleAnimationBehaviorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDSingleAnimationBehaviorFactory})
    if !GDSingleAnimationBehaviorFactory_instanceSet[]
        GDSingleAnimationBehaviorFactory_instanceSet[] = true
        GDSingleAnimationBehaviorFactory_instanceValue[] = AllBinary.newGDSingleAnimationBehaviorFactory()
    end
    GDSingleAnimationBehaviorFactory_instanceValue[]
end
function staticSet_instance(::Type{GDSingleAnimationBehaviorFactory}, value)
    GDSingleAnimationBehaviorFactory_instanceSet[] = true
    GDSingleAnimationBehaviorFactory_instanceValue[] = value
end

function initFieldsGDSingleAnimationBehaviorFactory(this::GDSingleAnimationBehaviorFactory)
    nothing
end

function initGDSingleAnimationBehaviorFactory(this::GDSingleAnimationBehaviorFactory)
    jInitBase(:GDAnimationBehaviorBaseFactory, this)
    initFieldsGDSingleAnimationBehaviorFactory(this)
end

function newGDSingleAnimationBehaviorFactory()
    this = GDSingleAnimationBehaviorFactory()
    initGDSingleAnimationBehaviorFactory(this)
    this
end


function getInstance(::Type{GDSingleAnimationBehaviorFactory})
        return staticGet_instance(GDSingleAnimationBehaviorFactory)
end


function create(this::GDSingleAnimationBehaviorFactory)
        return AllBinary.newGDSingleAnimationBehavior()
end

