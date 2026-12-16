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
mutable struct GDRotationBehaviorFactory <: JObject
    GDRotationBehaviorFactory() = new()
end

const GDRotationBehaviorFactory_instanceValue = Ref{Any}(nothing)
const GDRotationBehaviorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDRotationBehaviorFactory})
    if !GDRotationBehaviorFactory_instanceSet[]
        GDRotationBehaviorFactory_instanceSet[] = true
        GDRotationBehaviorFactory_instanceValue[] = AllBinary.newGDRotationBehaviorFactory()
    end
    GDRotationBehaviorFactory_instanceValue[]
end
function staticSet_instance(::Type{GDRotationBehaviorFactory}, value)
    GDRotationBehaviorFactory_instanceSet[] = true
    GDRotationBehaviorFactory_instanceValue[] = value
end

function initFieldsGDRotationBehaviorFactory(this::GDRotationBehaviorFactory)
    nothing
end

function initGDRotationBehaviorFactory(this::GDRotationBehaviorFactory)
    jInitBase(:GDAnimationBehaviorBaseFactory, this)
    initFieldsGDRotationBehaviorFactory(this)
end

function newGDRotationBehaviorFactory()
    this = GDRotationBehaviorFactory()
    initGDRotationBehaviorFactory(this)
    this
end


function getInstance(::Type{GDRotationBehaviorFactory})
        return staticGet_instance(GDRotationBehaviorFactory)
end


function create(this::GDRotationBehaviorFactory)
        return AllBinary.newGDRotationBehavior()
end

