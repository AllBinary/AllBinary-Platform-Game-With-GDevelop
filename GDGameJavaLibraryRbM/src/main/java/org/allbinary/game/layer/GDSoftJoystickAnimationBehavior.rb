# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

class GDSoftJoystickAnimationBehavior < GDAnimationBehaviorBase
    attr_accessor :touchMotionGestureFactory, :initialX, :initialY

    def jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehavior
        @touchMotionGestureFactory = ::Org::Allbinary::Input::Motion::Gesture::TouchMotionGestureFactory.getInstance()
        @initialX = 0 unless instance_variable_defined?(:@initialX)
        @initialY = 0 unless instance_variable_defined?(:@initialY)
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehavior
    end
    

    def init(gdObject, animationInterfaceFactoryInterfaceArray)
        indexedAnimationArray = GDSoftJoystickAnimationBehavior.superclass.java_super_method(:init, 2).bind(self).call(gdObject, animationInterfaceFactoryInterfaceArray)
        simultaneousCompoundIndexedAnimation = indexedAnimationArray[0]
        animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]
        if ::Org::Allbinary::Game::Layout::GDConfig.getInstance().isFingerControls()
            animation.setDx(gdObject.width >> 2)
            animation.setDy(gdObject.height >> 2)
        end
        @initialX = animation.getDx()
        @initialY = animation.getDy()
        return indexedAnimationArray
    end
    java_overload :init, 2, -> { [::Org::Allbinary::Game::Layout::GDObject, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    # throws Exception
    def set(gameLayer, gdObject)
        simultaneousCompoundIndexedAnimation = gameLayer.getIndexedAnimationInterfaceArray()[0]
        animation = simultaneousCompoundIndexedAnimation.getAnimationInterfaceArray()[1]
        softJoystickInterface = gdObject
        point = softJoystickInterface.getPoint()
        if point == ::Org::Allbinary::Graphics::PointFactory.getInstance().ZERO_ZERO
            animation.setDx(@initialX)
            animation.setDy(@initialY)
        else
            animation.setDx(point.getX() - gameLayer.getXP() - (gameLayer.getWidth() >> 2))
            animation.setDy(point.getY() - gameLayer.getYP() - (gameLayer.getHeight() >> 2))
        end
    end
    java_overload :set, 2, -> { [GDGameLayer, ::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end
end

module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationInterfaceFactoryInterface, "org/allbinary/animation/AnimationInterfaceFactoryInterface" unless const_defined?(:AnimationInterfaceFactoryInterface, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Animation; module Compound; autoload :SimultaneousCompoundIndexedAnimation, "org/allbinary/animation/compound/SimultaneousCompoundIndexedAnimation" unless const_defined?(:SimultaneousCompoundIndexedAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDConfig, "org/allbinary/game/layout/GDConfig" unless const_defined?(:GDConfig, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Input; module Motion; module Gesture; autoload :TouchMotionGestureFactory, "org/allbinary/input/motion/gesture/TouchMotionGestureFactory" unless const_defined?(:TouchMotionGestureFactory, false); end; end; end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :SoftJoystickInterface, "org/allbinary/game/layer/SoftJoystickInterface" unless const_defined?(:SoftJoystickInterface, false)

end; end; end; end

