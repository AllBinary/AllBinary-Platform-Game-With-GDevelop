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
    clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory::Bool
    absolute_pGDPrimitiveDrawingAnimationFactory::Bool
    filled_pGDPrimitiveDrawingAnimationFactory::Bool
    outlineSize_pGDPrimitiveDrawingAnimationFactory::Int32
    outlineColor_pGDPrimitiveDrawingAnimationFactory::Int32
    fillColor_pGDPrimitiveDrawingAnimationFactory::Int32
    GDPrimitiveDrawingAnimationFactory() = new(false, false, false, Int32(0), Int32(0), Int32(0))
end


function initFieldsGDPrimitiveDrawingAnimationFactory(this::GDPrimitiveDrawingAnimationFactory)
    
    
    
    
    
    
    nothing
end


function initGDPrimitiveDrawingAnimationFactory(this::GDPrimitiveDrawingAnimationFactory)
        jInitBase(:GDPrimitiveDrawingAnimationFactory, this, false, true, (1 % Int32), (0 % Int32), (0xffffff % Int32))
        nothing
end

function newGDPrimitiveDrawingAnimationFactory()
    initializeJavaClass(GDPrimitiveDrawingAnimationFactory)
    this = GDPrimitiveDrawingAnimationFactory()
    initGDPrimitiveDrawingAnimationFactory(this)
    this
end


function initGDPrimitiveDrawingAnimationFactory(this::GDPrimitiveDrawingAnimationFactory, absolute, filled, outlineSize, outlineColor, fillColor)
        outlineSize = jAs(Int32, outlineSize)
        outlineColor = jAs(Int32, outlineColor)
        fillColor = jAs(Int32, fillColor)
        jInitBase(:GDPrimitiveDrawingAnimationFactory, this, absolute, filled, outlineSize, outlineColor, fillColor, true)
        nothing
end

function newGDPrimitiveDrawingAnimationFactory(absolute, filled, outlineSize, outlineColor, fillColor)
    initializeJavaClass(GDPrimitiveDrawingAnimationFactory)
    this = GDPrimitiveDrawingAnimationFactory()
    initGDPrimitiveDrawingAnimationFactory(this, absolute, filled, outlineSize, outlineColor, fillColor)
    this
end


function initGDPrimitiveDrawingAnimationFactory(this::GDPrimitiveDrawingAnimationFactory, absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)
        outlineSize = jAs(Int32, outlineSize)
        initFieldsGDPrimitiveDrawingAnimationFactory(this)
        this.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory = clearBetweenFrames
        this.absolute_pGDPrimitiveDrawingAnimationFactory = absolute
        this.filled_pGDPrimitiveDrawingAnimationFactory = filled
        this.outlineSize_pGDPrimitiveDrawingAnimationFactory = Base.max((0 % Int32), outlineSize)
        this.outlineColor_pGDPrimitiveDrawingAnimationFactory = outlineColor
        this.fillColor_pGDPrimitiveDrawingAnimationFactory = fillColor
        nothing
end

function newGDPrimitiveDrawingAnimationFactory(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)
    initializeJavaClass(GDPrimitiveDrawingAnimationFactory)
    this = GDPrimitiveDrawingAnimationFactory()
    initGDPrimitiveDrawingAnimationFactory(this, absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)
    this
end


function drawing(this::GDPrimitiveDrawingAnimationFactory)
        local drawing = AllBinary.newGDPrimitiveDrawing()
        drawing.clearBetweenFrames = this.clearBetweenFrames_pGDPrimitiveDrawingAnimationFactory
        drawing.absolute = this.absolute_pGDPrimitiveDrawingAnimationFactory
        drawing.filled = this.filled_pGDPrimitiveDrawingAnimationFactory
        drawing.outlineSize = this.outlineSize_pGDPrimitiveDrawingAnimationFactory
        AllBinary.color(drawing, false, this.outlineColor_pGDPrimitiveDrawingAnimationFactory)
        AllBinary.color(drawing, true, this.fillColor_pGDPrimitiveDrawingAnimationFactory)
        return drawing
end


function getInstance(this::GDPrimitiveDrawingAnimationFactory, instanceId)
        return AllBinary.drawing(this)
end


function getInstanceAnimation(this::GDPrimitiveDrawingAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.drawing(this)
end


function setInitialScale(this::GDPrimitiveDrawingAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

