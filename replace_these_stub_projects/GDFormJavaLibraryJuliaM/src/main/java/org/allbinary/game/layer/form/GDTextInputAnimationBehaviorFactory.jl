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
mutable struct GDTextInputAnimationBehaviorFactory <: JObject
    GDTextInputAnimationBehaviorFactory() = new()
end

const GDTextInputAnimationBehaviorFactory_instanceValue = Ref{Any}(nothing)
const GDTextInputAnimationBehaviorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDTextInputAnimationBehaviorFactory})
    if !GDTextInputAnimationBehaviorFactory_instanceSet[]
        GDTextInputAnimationBehaviorFactory_instanceSet[] = true
        GDTextInputAnimationBehaviorFactory_instanceValue[] = AllBinary.newGDTextInputAnimationBehaviorFactory()
    end
    GDTextInputAnimationBehaviorFactory_instanceValue[]
end
function staticSet_instance(::Type{GDTextInputAnimationBehaviorFactory}, value)
    GDTextInputAnimationBehaviorFactory_instanceSet[] = true
    GDTextInputAnimationBehaviorFactory_instanceValue[] = value
end

function initFieldsGDTextInputAnimationBehaviorFactory(this::GDTextInputAnimationBehaviorFactory)
    nothing
end

function initGDTextInputAnimationBehaviorFactory(this::GDTextInputAnimationBehaviorFactory)
    jInitBase(:GDAnimationBehaviorBaseFactory, this)
    initFieldsGDTextInputAnimationBehaviorFactory(this)
end

function newGDTextInputAnimationBehaviorFactory()
    this = GDTextInputAnimationBehaviorFactory()
    initGDTextInputAnimationBehaviorFactory(this)
    this
end


function getInstance(::Type{GDTextInputAnimationBehaviorFactory})
        return staticGet_instance(GDTextInputAnimationBehaviorFactory)
end


function create(this::GDTextInputAnimationBehaviorFactory)
        return AllBinary.newGDTextInputAnimationBehavior()
end

