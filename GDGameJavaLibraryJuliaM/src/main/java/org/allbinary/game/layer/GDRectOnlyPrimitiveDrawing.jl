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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.vector.ARectangleFilledAnimation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.logic.communication.log.LogUtil

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDRectOnlyPrimitiveDrawing <: JObject
    logUtil::Any
    rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing::Any
    x::Int32
    y::Int32
    GDRectOnlyPrimitiveDrawing() = new(nothing, nothing, Int32(0), Int32(0))
end


function initFieldsGDRectOnlyPrimitiveDrawing(this::GDRectOnlyPrimitiveDrawing)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing = AllBinary.newARectangleFilledAnimation()
    
    
    nothing
end

function initGDRectOnlyPrimitiveDrawing(this::GDRectOnlyPrimitiveDrawing)
    jInitBase(:Animation, this)
    initFieldsGDRectOnlyPrimitiveDrawing(this)
end

function newGDRectOnlyPrimitiveDrawing()
    this = GDRectOnlyPrimitiveDrawing()
    initGDRectOnlyPrimitiveDrawing(this)
    this
end


function nextFrame(this::GDRectOnlyPrimitiveDrawing)
        nothing
        nothing
end


function addFillColor(this::GDRectOnlyPrimitiveDrawing, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBasicColorP(this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing, basicColor)
        nothing
end


function addFillRectangle(this::GDRectOnlyPrimitiveDrawing, x, y, x2, y2)
        this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.x = x
        this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing.y = y
        AllBinary.setWidth(this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing, x2 - x)
        AllBinary.setHeight(this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing, y2 - y)
        nothing
end


function paintXY(this::GDRectOnlyPrimitiveDrawing, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.paintXY(this.rectangleFilledAnimation_pGDRectOnlyPrimitiveDrawing, graphics, this.x, this.y)
        nothing
end


function paintThreedXYZ(this::GDRectOnlyPrimitiveDrawing, graphics::jOverloadType(:Graphics), x, y, z)
        nothing
        nothing
end

