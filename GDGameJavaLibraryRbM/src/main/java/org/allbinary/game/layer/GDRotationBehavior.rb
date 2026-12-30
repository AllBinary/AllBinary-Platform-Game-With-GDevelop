# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/GDAnimationBehaviorBase"

module ::Org; module Allbinary; module Game; module Layer

class GDRotationBehavior < GDAnimationBehaviorBase
    attr_accessor :frameUtil, :rotationAnimationInterfaceArrayP

    def jfields_org_allbinary_game_layer_GDRotationBehavior
        @frameUtil = ::Org::Allbinary::MathPackage::FrameUtil.getInstance()
        @rotationAnimationInterfaceArrayP = ::Org::Allbinary::Animation::NullRotationAnimationFactory.getFactoryInstance().NULL_ROTATION_ANIMATION_ARRAY
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_GDRotationBehavior
    end
    

    def init(gdObject, animationInterfaceFactoryInterfaceArray)
        size = animationInterfaceFactoryInterfaceArray.length
        initIndexedAnimationInterfaceArray = Array.new(size, nil)
        index = 0
        while index < size
            begin
                initIndexedAnimationInterfaceArray[index] = animationInterfaceFactoryInterfaceArray[index].getInstance(0)
            rescue StandardError => e
                commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
                @logUtil.put(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(animationInterfaceFactoryInterfaceArray[index].to_s).append(" index: ").appendint(index).to_s, self, commonStrings.CONSTRUCTOR, e)
                @logUtil.put(gdObject.to_s, self, commonStrings.CONSTRUCTOR, e)
            end
            index += 1
        end
        @rotationAnimationInterfaceArrayP = initIndexedAnimationInterfaceArray
        return initIndexedAnimationInterfaceArray
    end
    java_overload :init, 2, -> { [::Org::Allbinary::Game::Layout::GDObject, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    def setAnimationArray(rotationAnimationInterfaceArray)
        @rotationAnimationInterfaceArrayP = rotationAnimationInterfaceArray
    end
    java_overload :setAnimationArray, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def getRotationAnimationInterfaceArray()
        return @rotationAnimationInterfaceArrayP
    end
    java_overload :getRotationAnimationInterfaceArray, 0
    

    # throws Exception
    def set(gameLayer, gdObject)
        size = @rotationAnimationInterfaceArrayP.length
        index = 0
        while index < size
            @rotationAnimationInterfaceArrayP[index].setFrame(@frameUtil.getFrameForAngle((((0).to_i + 32768) % 65536 - 32768), 1))
            index += 1
        end
    end
    java_overload :set, 2, -> { [GDGameLayer, ::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end
    

    def setRotation(gameLayer, angleAdjustment)
        gdObject = gameLayer.gdObject
        rotationAnimation = nil
        rotationAnimation = @rotationAnimationInterfaceArrayP[gdObject.animation]
        if angleAdjustment > 0
            value = angleAdjustment
            while value > 0
                rotationAnimation.nextRotation()
                value = ((((value - 1) + 0x8000) & 0xFFFF) - 0x8000)
            end
        else
            value = angleAdjustment
            while value < 0
                rotationAnimation.previousRotation()
                value = ((((value + 1) + 0x8000) & 0xFFFF) - 0x8000)
            end
        end
    end
    java_overload :setRotation, 2, -> { [GDGameLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && java_overload_args[1].is_a?(::Integer) end
    

    def toString(gdObject, stringBuffer)
        rotationAnimation = @rotationAnimationInterfaceArrayP[gdObject.animation]
        stringBuffer.append(::Org::Allbinary::Graphics::GraphicsStrings.getInstance().ANGLE).appendint(((rotationAnimation.getAngleInfoP().getAngle()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
    end
    java_overload :toString, 2, -> { [::Org::Allbinary::Game::Layout::GDObject, ::Org::Allbinary::Logic::StringPackage::StringMaker] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::StringPackage::StringMaker)) end
end

module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :NullRotationAnimationFactory, "org/allbinary/animation/NullRotationAnimationFactory" unless const_defined?(:NullRotationAnimationFactory, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :RotationAnimation, "org/allbinary/animation/RotationAnimation" unless const_defined?(:RotationAnimation, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GraphicsStrings, "org/allbinary/graphics/GraphicsStrings" unless const_defined?(:GraphicsStrings, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :FrameUtil, "org/allbinary/math/FrameUtil" unless const_defined?(:FrameUtil, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

end; end; end; end

