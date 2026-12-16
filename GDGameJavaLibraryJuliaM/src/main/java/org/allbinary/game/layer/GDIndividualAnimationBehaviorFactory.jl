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
mutable struct GDIndividualAnimationBehaviorFactory <: JObject
    GDIndividualAnimationBehaviorFactory() = new()
end

const GDIndividualAnimationBehaviorFactory_instanceValue = Ref{Any}(nothing)
const GDIndividualAnimationBehaviorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDIndividualAnimationBehaviorFactory})
    if !GDIndividualAnimationBehaviorFactory_instanceSet[]
        GDIndividualAnimationBehaviorFactory_instanceSet[] = true
        GDIndividualAnimationBehaviorFactory_instanceValue[] = AllBinary.newGDIndividualAnimationBehaviorFactory()
    end
    GDIndividualAnimationBehaviorFactory_instanceValue[]
end
function staticSet_instance(::Type{GDIndividualAnimationBehaviorFactory}, value)
    GDIndividualAnimationBehaviorFactory_instanceSet[] = true
    GDIndividualAnimationBehaviorFactory_instanceValue[] = value
end

function initFieldsGDIndividualAnimationBehaviorFactory(this::GDIndividualAnimationBehaviorFactory)
    nothing
end

function initGDIndividualAnimationBehaviorFactory(this::GDIndividualAnimationBehaviorFactory)
    jInitBase(:GDAnimationBehaviorBaseFactory, this)
    initFieldsGDIndividualAnimationBehaviorFactory(this)
end

function newGDIndividualAnimationBehaviorFactory()
    this = GDIndividualAnimationBehaviorFactory()
    initGDIndividualAnimationBehaviorFactory(this)
    this
end


function getInstance(::Type{GDIndividualAnimationBehaviorFactory})
        return staticGet_instance(GDIndividualAnimationBehaviorFactory)
end


function create(this::GDIndividualAnimationBehaviorFactory)
        return AllBinary.newGDIndividualAnimationBehavior()
end

