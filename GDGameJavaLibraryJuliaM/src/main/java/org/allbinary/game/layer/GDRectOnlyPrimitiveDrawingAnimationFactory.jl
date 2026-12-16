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
# java-interfaces GDRectOnlyPrimitiveDrawingAnimationFactory AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface

mutable struct GDRectOnlyPrimitiveDrawingAnimationFactory <: JObject
    GDRectOnlyPrimitiveDrawingAnimationFactory() = new()
end


function initFieldsGDRectOnlyPrimitiveDrawingAnimationFactory(this::GDRectOnlyPrimitiveDrawingAnimationFactory)
    nothing
end

function initGDRectOnlyPrimitiveDrawingAnimationFactory(this::GDRectOnlyPrimitiveDrawingAnimationFactory)
    initFieldsGDRectOnlyPrimitiveDrawingAnimationFactory(this)
end

function newGDRectOnlyPrimitiveDrawingAnimationFactory()
    this = GDRectOnlyPrimitiveDrawingAnimationFactory()
    initGDRectOnlyPrimitiveDrawingAnimationFactory(this)
    this
end


function getInstance(this::GDRectOnlyPrimitiveDrawingAnimationFactory, instanceId)
        return AllBinary.newGDRectOnlyPrimitiveDrawing()
end


function getInstanceAnimation(this::GDRectOnlyPrimitiveDrawingAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.newGDRectOnlyPrimitiveDrawing()
end


function setInitialScale(this::GDRectOnlyPrimitiveDrawingAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

