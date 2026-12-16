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
# package org.allbinary.game.layer.form
# java-import org.allbinary.game.layer.GDAnimationBehaviorBase
# java-import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory

# extends GDAnimationBehaviorBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSliderAnimationBehaviorFactory <: JObject
    GDSliderAnimationBehaviorFactory() = new()
end

const GDSliderAnimationBehaviorFactory_instanceValue = Ref{Any}(nothing)
const GDSliderAnimationBehaviorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDSliderAnimationBehaviorFactory})
    if !GDSliderAnimationBehaviorFactory_instanceSet[]
        GDSliderAnimationBehaviorFactory_instanceSet[] = true
        GDSliderAnimationBehaviorFactory_instanceValue[] = AllBinary.newGDSliderAnimationBehaviorFactory()
    end
    GDSliderAnimationBehaviorFactory_instanceValue[]
end
function staticSet_instance(::Type{GDSliderAnimationBehaviorFactory}, value)
    GDSliderAnimationBehaviorFactory_instanceSet[] = true
    GDSliderAnimationBehaviorFactory_instanceValue[] = value
end

function initFieldsGDSliderAnimationBehaviorFactory(this::GDSliderAnimationBehaviorFactory)
    nothing
end

function initGDSliderAnimationBehaviorFactory(this::GDSliderAnimationBehaviorFactory)
    jInitBase(:GDAnimationBehaviorBaseFactory, this)
    initFieldsGDSliderAnimationBehaviorFactory(this)
end

function newGDSliderAnimationBehaviorFactory()
    this = GDSliderAnimationBehaviorFactory()
    initGDSliderAnimationBehaviorFactory(this)
    this
end


function getInstance(::Type{GDSliderAnimationBehaviorFactory})
        return staticGet_instance(GDSliderAnimationBehaviorFactory)
end


function create(this::GDSliderAnimationBehaviorFactory)
        return AllBinary.newGDSliderAnimationBehavior()
end

