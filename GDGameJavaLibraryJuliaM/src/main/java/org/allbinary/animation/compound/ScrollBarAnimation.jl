#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.animation.compound
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.logic.math.PrimitiveIntUtil

#Similar to Slider
# extends IndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollBarAnimation <: JObject
    animationInterfaceArray_pScrollBarAnimation::Any
    width_pScrollBarAnimation::Int32
    height_pScrollBarAnimation::Int32
    dy_pScrollBarAnimation::Int32
    value_pScrollBarAnimation::Int32
    hasFocus::Bool
    ScrollBarAnimation() = new(nothing, Int32(0), Int32(0), Int32(0), Int32(0), false)
end


function initFieldsScrollBarAnimation(this::ScrollBarAnimation)
    
    
    
    
    
    
    nothing
end


function initScrollBarAnimation(this::ScrollBarAnimation, animationInterfaceArray, width, height, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:IndexedAnimation, this, animationBehavior)
        initFieldsScrollBarAnimation(this)
        this.animationInterfaceArray_pScrollBarAnimation = animationInterfaceArray
        this.dy_pScrollBarAnimation = AllBinary.getDy(this.animationInterfaceArray_pScrollBarAnimation[(3 % Int32) + 1])
        this.width_pScrollBarAnimation = width
        this.height_pScrollBarAnimation = height
        nothing
end

function newScrollBarAnimation(animationInterfaceArray, width, height, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(ScrollBarAnimation)
    this = ScrollBarAnimation()
    initScrollBarAnimation(this, animationInterfaceArray, width, height, animationBehavior)
    this
end


function dxhack(this::ScrollBarAnimation)
        if AllBinary.isHTML(J2MEUtil)
            return jDivide(this.height_pScrollBarAnimation * (2 % Int32), (3 % Int32))
        else
            return this.height_pScrollBarAnimation
        end
end


function setFrame(this::ScrollBarAnimation, frameIndex)
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray_pScrollBarAnimation)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.setFrame(this.animationInterfaceArray_pScrollBarAnimation[index + 1], frameIndex)
            finally
            end
            end
        end
        nothing
end


function getFrame(this::ScrollBarAnimation)
        return AllBinary.getFrame(this.animationInterfaceArray_pScrollBarAnimation[(0 % Int32) + 1])
end


function getSize(this::ScrollBarAnimation)
        return AllBinary.getSize(this.animationInterfaceArray_pScrollBarAnimation[(0 % Int32) + 1])
end


function previousFrame(this::ScrollBarAnimation)
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray_pScrollBarAnimation)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.previousFrame(this.animationInterfaceArray_pScrollBarAnimation[index + 1])
            finally
            end
            end
        end
        nothing
end


function setSequence(this::ScrollBarAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::ScrollBarAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function nextFrame(this::ScrollBarAnimation)
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray_pScrollBarAnimation)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.nextFrame(this.animationInterfaceArray_pScrollBarAnimation[index + 1])
            finally
            end
            end
        end
        nothing
end


function paintXY(this::ScrollBarAnimation, graphics::jOverloadType(:Graphics), x, y)
        local size::Int32 = jArrayLength(this.animationInterfaceArray_pScrollBarAnimation)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.paintXY(this.animationInterfaceArray_pScrollBarAnimation[index + 1], graphics, x, y)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function paintThreedXYZ(this::ScrollBarAnimation, graphics::jOverloadType(:Graphics), x, y, z)
        local size::Int32 = jArrayLength(this.animationInterfaceArray_pScrollBarAnimation)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.paintThreedXYZ(this.animationInterfaceArray_pScrollBarAnimation[index + 1], graphics, x, y, z)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function getAnimationInterfaceArray(this::ScrollBarAnimation)
        return this.animationInterfaceArray_pScrollBarAnimation
end


function setAnimationInterfaceArray(this::ScrollBarAnimation, animationInterfaceArray)
        this.animationInterfaceArray_pScrollBarAnimation = animationInterfaceArray
        nothing
end


function setValue(this::ScrollBarAnimation, value)
        if value >= (0 % Int32) && value < (101 % Int32)
            this.value_pScrollBarAnimation = value
            local newDy::Int32 = this.dy_pScrollBarAnimation + (jDivide(value * this.height_pScrollBarAnimation, (100 % Int32)))
            AllBinary.setDy(this.animationInterfaceArray_pScrollBarAnimation[(3 % Int32) + 1], newDy)
        end
        nothing
end


function setValue2(this::ScrollBarAnimation, thumbY)
        local usedThumbX::Int32 = thumbY
        local maxY::Int32 = this.height_pScrollBarAnimation
        if thumbY >= this.dy_pScrollBarAnimation && thumbY < this.dy_pScrollBarAnimation + this.height_pScrollBarAnimation
            nothing
        elseif thumbY < (0 % Int32)
            usedThumbX = (0 % Int32)
        elseif thumbY > maxY
            usedThumbX = maxY
        end
        local value::Int32 = (jDivide((100 % Int32) * usedThumbX, this.height_pScrollBarAnimation))
        if value > (100 % Int32)
            value = (100 % Int32)
        end
        AllBinary.setValue(this, value)
        nothing
end


function getThumbDy(this::ScrollBarAnimation)
        return AllBinary.getDy(this.animationInterfaceArray_pScrollBarAnimation[(3 % Int32) + 1])
end


function getThumbHeight(this::ScrollBarAnimation)
        return AllBinary.getHeight(this.animationInterfaceArray_pScrollBarAnimation[(3 % Int32) + 1])
end


function getValue(this::ScrollBarAnimation)
        return this.value_pScrollBarAnimation
end


function setFocus(this::ScrollBarAnimation, hasFocus)
        this.hasFocus = hasFocus
        nothing
end

