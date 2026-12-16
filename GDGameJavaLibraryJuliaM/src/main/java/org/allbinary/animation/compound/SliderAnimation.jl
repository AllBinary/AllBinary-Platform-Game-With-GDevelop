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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.text.CustomTextAnimation
# java-import org.allbinary.game.layer.SWTUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil

#Similar to ScollBar
# extends IndexedAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SliderAnimation <: JObject
    animationInterfaceArray_pSliderAnimation::Any
    width_pSliderAnimation::Int32
    height_pSliderAnimation::Int32
    dx_pSliderAnimation::Int32
    value_pSliderAnimation::Int32
    hasFocus::Bool
    SliderAnimation() = new(nothing, Int32(0), Int32(0), Int32(0), Int32(0), false)
end


function initFieldsSliderAnimation(this::SliderAnimation)
    
    
    
    
    
    
    nothing
end


function initSliderAnimation(this::SliderAnimation, animationInterfaceArray, width, height, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:IndexedAnimation, this, animationBehavior)
        initFieldsSliderAnimation(this)
        this.animationInterfaceArray_pSliderAnimation = animationInterfaceArray
        this.dx_pSliderAnimation = AllBinary.getDx(this.animationInterfaceArray_pSliderAnimation[(3 % Int32) + 1])
        this.width_pSliderAnimation = width
        this.height_pSliderAnimation = height
        local animation = this.animationInterfaceArray_pSliderAnimation[(4 % Int32) + 1]
        if staticGet_isSWT(SWTUtil)
            h = AllBinary.dxhack(this)
            AllBinary.setDy(animation, jDivide(-h, (3 % Int32)) * (2 % Int32))
        else
            local h::Int32 = AllBinary.dxhack(this)
            AllBinary.setDy(animation, -h + (jDivide(h, (10 % Int32))))
        end
        nothing
end

function newSliderAnimation(animationInterfaceArray, width, height, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(SliderAnimation)
    this = SliderAnimation()
    initSliderAnimation(this, animationInterfaceArray, width, height, animationBehavior)
    this
end


function dxhack(this::SliderAnimation)
        if AllBinary.isHTML(J2MEUtil)
            return jDivide(this.height_pSliderAnimation * (2 % Int32), (3 % Int32))
        else
            return this.height_pSliderAnimation
        end
end


function setFrame(this::SliderAnimation, frameIndex)
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray_pSliderAnimation)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.setFrame(this.animationInterfaceArray_pSliderAnimation[index + 1], frameIndex)
            finally
            end
            end
        end
        nothing
end


function getFrame(this::SliderAnimation)
        return AllBinary.getFrame(this.animationInterfaceArray_pSliderAnimation[(0 % Int32) + 1])
end


function getSize(this::SliderAnimation)
        return AllBinary.getSize(this.animationInterfaceArray_pSliderAnimation[(0 % Int32) + 1])
end


function previousFrame(this::SliderAnimation)
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray_pSliderAnimation)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.previousFrame(this.animationInterfaceArray_pSliderAnimation[index + 1])
            finally
            end
            end
        end
        nothing
end


function setSequence(this::SliderAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::SliderAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function nextFrame(this::SliderAnimation)
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray_pSliderAnimation)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.nextFrame(this.animationInterfaceArray_pSliderAnimation[index + 1])
            finally
            end
            end
        end
        nothing
end


function paintXY(this::SliderAnimation, graphics::jOverloadType(:Graphics), x, y)
        local size::Int32 = jArrayLength(this.animationInterfaceArray_pSliderAnimation)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.paintXY(this.animationInterfaceArray_pSliderAnimation[index + 1], graphics, x, y)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function paintThreedXYZ(this::SliderAnimation, graphics::jOverloadType(:Graphics), x, y, z)
        local size::Int32 = jArrayLength(this.animationInterfaceArray_pSliderAnimation)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.paintThreedXYZ(this.animationInterfaceArray_pSliderAnimation[index + 1], graphics, x, y, z)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function getAnimationInterfaceArray(this::SliderAnimation)
        return this.animationInterfaceArray_pSliderAnimation
end


function setAnimationInterfaceArray(this::SliderAnimation, animationInterfaceArray)
        this.animationInterfaceArray_pSliderAnimation = animationInterfaceArray
        nothing
end


function setValue(this::SliderAnimation, value)
        if value >= (0 % Int32) && value < (101 % Int32)
            this.value_pSliderAnimation = value
            local newDx::Int32 = this.dx_pSliderAnimation + (jDivide(value * this.width_pSliderAnimation, (100 % Int32)))
            AllBinary.setDx(this.animationInterfaceArray_pSliderAnimation[(3 % Int32) + 1], newDx)
            local customTextAnimation = ((this.animationInterfaceArray_pSliderAnimation[(4 % Int32) + 1]))
            AllBinary.setText(customTextAnimation, jstr(this.value_pSliderAnimation))
            AllBinary.setDx(customTextAnimation, newDx + (jDivide(AllBinary.getThumbWidth(this), (2 % Int32))) - (jDivide(AllBinary.getWidth(customTextAnimation), (2 % Int32))))
        end
        nothing
end


function setValue2(this::SliderAnimation, thumbX)
        local usedThumbX::Int32 = thumbX
        local maxX::Int32 = this.width_pSliderAnimation
        if thumbX >= this.dx_pSliderAnimation && thumbX < this.dx_pSliderAnimation + this.width_pSliderAnimation
            nothing
        elseif thumbX < (0 % Int32)
            usedThumbX = (0 % Int32)
        elseif thumbX > maxX
            usedThumbX = maxX
        end
        local value::Int32 = (jDivide((100 % Int32) * usedThumbX, this.width_pSliderAnimation))
        if value > (100 % Int32)
            value = (100 % Int32)
        end
        AllBinary.setValue(this, value)
        nothing
end


function getThumbDx(this::SliderAnimation)
        return AllBinary.getDx(this.animationInterfaceArray_pSliderAnimation[(3 % Int32) + 1])
end


function getThumbWidth(this::SliderAnimation)
        return AllBinary.getWidth(this.animationInterfaceArray_pSliderAnimation[(3 % Int32) + 1])
end


function getValue(this::SliderAnimation)
        return this.value_pSliderAnimation
end


function setFocus(this::SliderAnimation, hasFocus)
        this.hasFocus = hasFocus
        nothing
end

