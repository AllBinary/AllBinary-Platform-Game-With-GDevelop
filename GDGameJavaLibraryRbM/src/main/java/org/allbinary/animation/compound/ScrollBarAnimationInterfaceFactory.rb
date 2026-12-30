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
require "org/allbinary/animation/compound/CompoundAnimationInterfaceFactory"

module ::Org; module Allbinary; module Animation; module Compound

class ScrollBarAnimationInterfaceFactory < CompoundAnimationInterfaceFactory
    attr_accessor :width, :height, :scaleProperties

    def jfields_org_allbinary_animation_compound_ScrollBarAnimationInterfaceFactory
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @scaleProperties = ::Org::Allbinary::Media::ScaleProperties.instance
    end
    

    def initialize(basicAnimationInterfaceFactoryInterfaceArray, width, height, animationBehaviorFactory)
        super(basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        jfields_org_allbinary_animation_compound_ScrollBarAnimationInterfaceFactory
        @width = width
        @height = height
    end
    

    def createArray(size)
        return Array.new(size, nil)
    end
    java_overload :createArray, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def createAnimation(animationInterfaceArray)
        return ScrollBarAnimation.new(animationInterfaceArray, @scaleProperties.scaleWidth, @scaleProperties.scaleHeight, @animationBehaviorFactory.getOrCreateInstance())
    end
    java_overload :createAnimation, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def setInitialScale(scaleProperties)
        @scaleProperties = scaleProperties
    end
    java_overload :setInitialScale, 1, -> { [::Org::Allbinary::Media::ScaleProperties] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::ScaleProperties)) end
end

module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehaviorFactory, "org/allbinary/animation/AnimationBehaviorFactory" unless const_defined?(:AnimationBehaviorFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
autoload :ScrollBarAnimation, "org/allbinary/animation/compound/ScrollBarAnimation" unless const_defined?(:ScrollBarAnimation, false)

end; end; end; end

