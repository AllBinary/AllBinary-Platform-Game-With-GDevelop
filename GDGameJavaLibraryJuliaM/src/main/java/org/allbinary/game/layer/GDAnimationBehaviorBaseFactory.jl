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

mutable struct GDAnimationBehaviorBaseFactory <: JObject
    GDAnimationBehaviorBaseFactory() = new()
end

const GDAnimationBehaviorBaseFactory_instanceValue = Ref{Any}(nothing)
const GDAnimationBehaviorBaseFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDAnimationBehaviorBaseFactory})
    if !GDAnimationBehaviorBaseFactory_instanceSet[]
        GDAnimationBehaviorBaseFactory_instanceSet[] = true
        GDAnimationBehaviorBaseFactory_instanceValue[] = AllBinary.newGDAnimationBehaviorBaseFactory()
    end
    GDAnimationBehaviorBaseFactory_instanceValue[]
end
function staticSet_instance(::Type{GDAnimationBehaviorBaseFactory}, value)
    GDAnimationBehaviorBaseFactory_instanceSet[] = true
    GDAnimationBehaviorBaseFactory_instanceValue[] = value
end

function initFieldsGDAnimationBehaviorBaseFactory(this::GDAnimationBehaviorBaseFactory)
    nothing
end

function initGDAnimationBehaviorBaseFactory(this::GDAnimationBehaviorBaseFactory)
    initFieldsGDAnimationBehaviorBaseFactory(this)
end

function newGDAnimationBehaviorBaseFactory()
    this = GDAnimationBehaviorBaseFactory()
    initGDAnimationBehaviorBaseFactory(this)
    this
end


function getInstance(::Type{GDAnimationBehaviorBaseFactory})
        return staticGet_instance(GDAnimationBehaviorBaseFactory)
end


function create(this::GDAnimationBehaviorBaseFactory)
        return AllBinary.getInstance(GDAnimationBehaviorBase)
end

