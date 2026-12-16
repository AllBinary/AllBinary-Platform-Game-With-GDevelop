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
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDPrimitiveDrawingLinesOnly <: JObject
    logUtil::Any
    pointFactory_pGDPrimitiveDrawingLinesOnly::Any
    NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly::Any
    colorAnimation_pGDPrimitiveDrawingLinesOnly::Any
    linePathAnimation_pGDPrimitiveDrawingLinesOnly::Any
    pointList_pGDPrimitiveDrawingLinesOnly::Any
    GDPrimitiveDrawingLinesOnly() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDPrimitiveDrawingLinesOnly(this::GDPrimitiveDrawingLinesOnly)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.pointFactory_pGDPrimitiveDrawingLinesOnly = AllBinary.getInstance(PointFactory)
    this.NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly = staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
    this.colorAnimation_pGDPrimitiveDrawingLinesOnly = AllBinary.newAnimation()
    this.linePathAnimation_pGDPrimitiveDrawingLinesOnly = AllBinary.newLinePathAnimation()
    this.pointList_pGDPrimitiveDrawingLinesOnly = AllBinary.newBasicArrayListD()
    nothing
end

function initGDPrimitiveDrawingLinesOnly(this::GDPrimitiveDrawingLinesOnly)
    jInitBase(:Animation, this)
    initFieldsGDPrimitiveDrawingLinesOnly(this)
end

function newGDPrimitiveDrawingLinesOnly()
    this = GDPrimitiveDrawingLinesOnly()
    initGDPrimitiveDrawingLinesOnly(this)
    this
end


function nextFrame(this::GDPrimitiveDrawingLinesOnly)
        nothing
        nothing
end


function clear(this::GDPrimitiveDrawingLinesOnly)
        AllBinary.clear(this.pointList_pGDPrimitiveDrawingLinesOnly)
        nothing
end


function addFillColor(this::GDPrimitiveDrawingLinesOnly, basicColor::jOverloadType(:BasicColor))
        AllBinary.setBasicColorP(this.colorAnimation_pGDPrimitiveDrawingLinesOnly, basicColor)
        nothing
end


function addLineV2(this::GDPrimitiveDrawingLinesOnly, x, y, x2, y2, thickness)
        AllBinary.add(this.pointList_pGDPrimitiveDrawingLinesOnly, AllBinary.createXY(this.pointFactory_pGDPrimitiveDrawingLinesOnly, x, y))
        AllBinary.add(this.pointList_pGDPrimitiveDrawingLinesOnly, AllBinary.createXY(this.pointFactory_pGDPrimitiveDrawingLinesOnly, x2, y2))
        nothing
end


function paintXY(this::GDPrimitiveDrawingLinesOnly, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.paintXY(this.colorAnimation_pGDPrimitiveDrawingLinesOnly, graphics, x, y)
        local size::Int32 = AllBinary.size(this.pointList_pGDPrimitiveDrawingLinesOnly)
        local point = nothing
        local nextPoint = nothing
        let
            local index::Int32 = (1 % Int32)
            while index < size
            try
            point = (AllBinary.get(this.pointList_pGDPrimitiveDrawingLinesOnly, index - (1 % Int32)))
            nextPoint = (AllBinary.get(this.pointList_pGDPrimitiveDrawingLinesOnly, index))
            AllBinary.paint(this.linePathAnimation_pGDPrimitiveDrawingLinesOnly, graphics, point, nextPoint, this.NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly)
            finally
                index += (2 % Int32)
            end
            end
        end
        nothing
end


function paintThreedXYZ(this::GDPrimitiveDrawingLinesOnly, graphics::jOverloadType(:Graphics), x, y, z)
        nothing
        nothing
end

