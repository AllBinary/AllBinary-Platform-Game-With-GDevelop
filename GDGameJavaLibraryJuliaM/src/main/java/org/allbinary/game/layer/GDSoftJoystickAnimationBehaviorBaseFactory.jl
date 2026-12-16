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
mutable struct GDSoftJoystickAnimationBehaviorBaseFactory <: JObject
    GDSoftJoystickAnimationBehaviorBaseFactory() = new()
end

const GDSoftJoystickAnimationBehaviorBaseFactory_instanceValue = Ref{Any}(nothing)
const GDSoftJoystickAnimationBehaviorBaseFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDSoftJoystickAnimationBehaviorBaseFactory})
    if !GDSoftJoystickAnimationBehaviorBaseFactory_instanceSet[]
        GDSoftJoystickAnimationBehaviorBaseFactory_instanceSet[] = true
        GDSoftJoystickAnimationBehaviorBaseFactory_instanceValue[] = AllBinary.newGDSoftJoystickAnimationBehaviorBaseFactory()
    end
    GDSoftJoystickAnimationBehaviorBaseFactory_instanceValue[]
end
function staticSet_instance(::Type{GDSoftJoystickAnimationBehaviorBaseFactory}, value)
    GDSoftJoystickAnimationBehaviorBaseFactory_instanceSet[] = true
    GDSoftJoystickAnimationBehaviorBaseFactory_instanceValue[] = value
end

function initFieldsGDSoftJoystickAnimationBehaviorBaseFactory(this::GDSoftJoystickAnimationBehaviorBaseFactory)
    nothing
end

function initGDSoftJoystickAnimationBehaviorBaseFactory(this::GDSoftJoystickAnimationBehaviorBaseFactory)
    jInitBase(:GDAnimationBehaviorBaseFactory, this)
    initFieldsGDSoftJoystickAnimationBehaviorBaseFactory(this)
end

function newGDSoftJoystickAnimationBehaviorBaseFactory()
    this = GDSoftJoystickAnimationBehaviorBaseFactory()
    initGDSoftJoystickAnimationBehaviorBaseFactory(this)
    this
end


function getInstance(::Type{GDSoftJoystickAnimationBehaviorBaseFactory})
        return staticGet_instance(GDSoftJoystickAnimationBehaviorBaseFactory)
end


function create(this::GDSoftJoystickAnimationBehaviorBaseFactory)
        return AllBinary.newGDSoftJoystickAnimationBehavior()
end

