#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation.compound

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/IndexedAnimation"

module ::Org; module Allbinary; module Animation; module Compound

#Similar to ScollBar
class SliderAnimation < ::Org::Allbinary::Animation::IndexedAnimation
    attr_accessor :animationInterfaceArray, :width, :height, :dx, :value, :hasFocus

    def jfields_org_allbinary_animation_compound_SliderAnimation
        @animationInterfaceArray = nil unless instance_variable_defined?(:@animationInterfaceArray)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @dx = 0 unless instance_variable_defined?(:@dx)
        @value = 0 unless instance_variable_defined?(:@value)
        @hasFocus = false unless instance_variable_defined?(:@hasFocus)
    end
    

    def initialize(animationInterfaceArray, width, height, animationBehavior)
        super(animationBehavior)
        jfields_org_allbinary_animation_compound_SliderAnimation
        @animationInterfaceArray = animationInterfaceArray
        @dx = @animationInterfaceArray[3].getDx()
        @width = width
        @height = height
        animation = @animationInterfaceArray[4]
        if ::Org::Allbinary::Game::Layer::SWTUtil.isSWT
            h = self.dxhack()
            animation.setDy((((((((((-h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(3) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        else
            h = self.dxhack()
            animation.setDy(((((((((-h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + ((h).java_div(10))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
    end
    

    def dxhack()
        if ::Org::Allbinary::J2MEUtil.isHTML()
            return (((((@height * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(3)
        else
            return @height
        end
    end
    java_overload :dxhack, 0
    

    def setFrame(frameIndex)
        index = @animationInterfaceArray.length
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            @animationInterfaceArray[index].setFrame(frameIndex)
        end
    end
    java_overload :setFrame, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getFrame()
        return @animationInterfaceArray[0].getFrame()
    end
    java_overload :getFrame, 0
    

    def getSize()
        return @animationInterfaceArray[0].getSize()
    end
    java_overload :getSize, 0
    

    def previousFrame()
        index = @animationInterfaceArray.length
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            @animationInterfaceArray[index].previousFrame()
        end
    end
    java_overload :previousFrame, 0
    

    def setSequence(sequence)
    end
    java_overload :setSequence, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[0].empty? || java_overload_args[0][0].is_a?(::Integer)))) end
    

    def getSequence()
        return ::Org::Allbinary::Logic::MathPackage::PrimitiveIntUtil.getArrayInstance()
    end
    java_overload :getSequence, 0
    

    # throws Exception
    def nextFrame()
        index = @animationInterfaceArray.length
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            @animationInterfaceArray[index].nextFrame()
        end
    end
    java_overload :nextFrame, 0
    

    def paintXY(graphics, x, y)
        size = @animationInterfaceArray.length
        index = 0
        while index < size
            @animationInterfaceArray[index].paintXY(graphics, x, y)
            index += 1
        end
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paintThreedXYZ(graphics, x, y, z)
        size = @animationInterfaceArray.length
        index = 0
        while index < size
            @animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z)
            index += 1
        end
    end
    java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def getAnimationInterfaceArray()
        return @animationInterfaceArray
    end
    java_overload :getAnimationInterfaceArray, 0
    

    def setAnimationInterfaceArray(animationInterfaceArray)
        @animationInterfaceArray = animationInterfaceArray
    end
    java_overload :setAnimationInterfaceArray, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def setValue(value)
        if value >= 0 && value < 101
            @value = value
            newDx = ((((@dx + ((((((value * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(100))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @animationInterfaceArray[3].setDx(newDx)
            customTextAnimation = (@animationInterfaceArray[4])
            customTextAnimation.setText((@value).to_s)
            customTextAnimation.setDx(((((newDx + ((self.getThumbWidth()).java_div(2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - ((customTextAnimation.getWidth()).java_div(2)))
        end
    end
    java_overload :setValue, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setValue2(thumbX)
        usedThumbX = thumbX
        maxX = @width
        if thumbX >= @dx && thumbX < ((((@dx + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        elsif thumbX < 0
            usedThumbX = 0
        elsif thumbX > maxX
            usedThumbX = maxX
        end
        value = ((((((100 * usedThumbX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@width))
        if value > 100
            value = 100
        end
        self.setValue(value)
    end
    java_overload :setValue2, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getThumbDx()
        return @animationInterfaceArray[3].getDx()
    end
    java_overload :getThumbDx, 0
    

    def getThumbWidth()
        return @animationInterfaceArray[3].getWidth()
    end
    java_overload :getThumbWidth, 0
    

    def getValue()
        return @value
    end
    java_overload :getValue, 0
    

    def setFocus(hasFocus)
        @hasFocus = hasFocus
    end
    java_overload :setFocus, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; autoload :J2MEUtil, "org/allbinary/J2MEUtil" unless const_defined?(:J2MEUtil, false); end; end
module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Animation; module Text; autoload :CustomTextAnimation, "org/allbinary/animation/text/CustomTextAnimation" unless const_defined?(:CustomTextAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :SWTUtil, "org/allbinary/game/layer/SWTUtil" unless const_defined?(:SWTUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :PrimitiveIntUtil, "org/allbinary/logic/math/PrimitiveIntUtil" unless const_defined?(:PrimitiveIntUtil, false); end; end; end; end

end; end; end; end

