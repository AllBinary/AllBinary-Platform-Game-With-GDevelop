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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.media.ScaleProperties
# java-interfaces GDPrimitiveDrawingAnimationFactory AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface

mutable struct GDPrimitiveDrawingAnimationFactory <: JObject
    GDPrimitiveDrawingAnimationFactory() = new()
end


function initFieldsGDPrimitiveDrawingAnimationFactory(this::GDPrimitiveDrawingAnimationFactory)
    nothing
end

function initGDPrimitiveDrawingAnimationFactory(this::GDPrimitiveDrawingAnimationFactory)
    initFieldsGDPrimitiveDrawingAnimationFactory(this)
end

function newGDPrimitiveDrawingAnimationFactory()
    this = GDPrimitiveDrawingAnimationFactory()
    initGDPrimitiveDrawingAnimationFactory(this)
    this
end


function getInstance(this::GDPrimitiveDrawingAnimationFactory, instanceId)
        return AllBinary.newGDPrimitiveDrawing()
end


function getInstanceAnimation(this::GDPrimitiveDrawingAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.newGDPrimitiveDrawing()
end


function setInitialScale(this::GDPrimitiveDrawingAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

