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
# java-interfaces GDPrimitiveDrawingLinesOnlyAnimationFactory AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface

mutable struct GDPrimitiveDrawingLinesOnlyAnimationFactory <: JObject
    GDPrimitiveDrawingLinesOnlyAnimationFactory() = new()
end


function initFieldsGDPrimitiveDrawingLinesOnlyAnimationFactory(this::GDPrimitiveDrawingLinesOnlyAnimationFactory)
    nothing
end

function initGDPrimitiveDrawingLinesOnlyAnimationFactory(this::GDPrimitiveDrawingLinesOnlyAnimationFactory)
    initFieldsGDPrimitiveDrawingLinesOnlyAnimationFactory(this)
end

function newGDPrimitiveDrawingLinesOnlyAnimationFactory()
    this = GDPrimitiveDrawingLinesOnlyAnimationFactory()
    initGDPrimitiveDrawingLinesOnlyAnimationFactory(this)
    this
end


function getInstance(this::GDPrimitiveDrawingLinesOnlyAnimationFactory, instanceId)
        return AllBinary.newGDPrimitiveDrawingLinesOnly()
end


function getInstanceAnimation(this::GDPrimitiveDrawingLinesOnlyAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.newGDPrimitiveDrawingLinesOnly()
end


function setInitialScale(this::GDPrimitiveDrawingLinesOnlyAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

