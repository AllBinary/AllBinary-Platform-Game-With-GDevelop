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
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.CircularIndexUtil

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDPrimitiveDrawing <: JObject
    logUtil::Any
    animationListArray::Any
    circularIndexUtil_pGDPrimitiveDrawing::Any
    colorAnimationInUseList::Any
    colorAnimationCacheList::Any
    aRetangleFilledAnimationInUseList::Any
    aRetangleFilledAnimationCacheList::Any
    animationList::Any
    GDPrimitiveDrawing() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDPrimitiveDrawing(this::GDPrimitiveDrawing)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.animationListArray = Any[AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD()]
    this.circularIndexUtil_pGDPrimitiveDrawing = AllBinary.createInstance(CircularIndexUtil, jArrayLength(this.animationListArray))
    this.colorAnimationInUseList = AllBinary.newBasicArrayListD()
    this.colorAnimationCacheList = AllBinary.newBasicArrayListD()
    this.aRetangleFilledAnimationInUseList = AllBinary.newBasicArrayListD()
    this.aRetangleFilledAnimationCacheList = AllBinary.newBasicArrayListD()
    this.animationList = this.animationListArray[jArrayLength(this.animationListArray) - (1 % Int32) + 1]
    nothing
end

function initGDPrimitiveDrawing(this::GDPrimitiveDrawing)
    jInitBase(:Animation, this)
    initFieldsGDPrimitiveDrawing(this)
end

function newGDPrimitiveDrawing()
    this = GDPrimitiveDrawing()
    initGDPrimitiveDrawing(this)
    this
end


function nextFrame(this::GDPrimitiveDrawing)
        this.animationList = this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1]
        AllBinary.next(this.circularIndexUtil_pGDPrimitiveDrawing)
        AllBinary.clear(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1])
        AllBinary.addAllList(this.colorAnimationCacheList, this.colorAnimationInUseList)
        AllBinary.clear(this.colorAnimationInUseList)
        AllBinary.addAllList(this.aRetangleFilledAnimationCacheList, this.aRetangleFilledAnimationInUseList)
        AllBinary.clear(this.aRetangleFilledAnimationInUseList)
        nothing
end


function addFillColor(this::GDPrimitiveDrawing, basicColor::jOverloadType(:BasicColor))
        if AllBinary.size(this.colorAnimationCacheList) == (0 % Int32)
            colorAnimation = AllBinary.newAnimation()
            AllBinary.setBasicColorP(colorAnimation, basicColor)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], colorAnimation)
            AllBinary.add(this.colorAnimationInUseList, colorAnimation)
        else
            local colorAnimation = (AllBinary.removeAt(this.colorAnimationCacheList, AllBinary.size(this.colorAnimationCacheList) - (1 % Int32)))
            AllBinary.setBasicColorP(colorAnimation, basicColor)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], colorAnimation)
            AllBinary.add(this.colorAnimationInUseList, colorAnimation)
        end
        nothing
end


function addFillRectangle(this::GDPrimitiveDrawing, x, y, x2, y2)
        if AllBinary.size(this.aRetangleFilledAnimationCacheList) == (0 % Int32)
            rectangleFilledAnimation = AllBinary.newARectangleFilledAnimation()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            AllBinary.setWidth(rectangleFilledAnimation, x2 - x)
            AllBinary.setHeight(rectangleFilledAnimation, y2 - y)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], rectangleFilledAnimation)
            AllBinary.add(this.aRetangleFilledAnimationInUseList, rectangleFilledAnimation)
        else
            local rectangleFilledAnimation = (AllBinary.removeAt(this.aRetangleFilledAnimationCacheList, AllBinary.size(this.aRetangleFilledAnimationCacheList) - (1 % Int32)))
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            AllBinary.setWidth(rectangleFilledAnimation, x2 - x)
            AllBinary.setHeight(rectangleFilledAnimation, y2 - y)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], rectangleFilledAnimation)
            AllBinary.add(this.aRetangleFilledAnimationInUseList, rectangleFilledAnimation)
        end
        nothing
end


function paintXY(this::GDPrimitiveDrawing, graphics::jOverloadType(:Graphics), x, y)
        local animationList = this.animationList
        local size::Int32 = AllBinary.size(animationList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.paintXY(((AllBinary.get(animationList, index))), graphics, x, y)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function paintThreedXYZ(this::GDPrimitiveDrawing, graphics::jOverloadType(:Graphics), x, y, z)
        local animationList = this.animationList
        local size::Int32 = AllBinary.size(animationList)
        local animation = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            animation = (AllBinary.get(animationList, index))
            AllBinary.paintThreedXYZ(animation, graphics, x, y, z)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

