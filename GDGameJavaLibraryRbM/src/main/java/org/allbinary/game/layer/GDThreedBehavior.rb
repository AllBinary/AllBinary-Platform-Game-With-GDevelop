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
require "org/allbinary/game/layer/GDTwodBehavior"

module ::Org; module Allbinary; module Game; module Layer

class GDThreedBehavior < GDTwodBehavior
    attr_accessor :rotationAnimationInterfaceArray, :rotationRemainderZ

    def jfields_org_allbinary_game_layer_GDThreedBehavior
        @rotationAnimationInterfaceArray = nil unless instance_variable_defined?(:@rotationAnimationInterfaceArray)
        @rotationRemainderZ = 0.0 unless instance_variable_defined?(:@rotationRemainderZ)
    end
    

    def initialize(animationBehavior, rotationAnimationInterfaceArray)
        super(animationBehavior)
        jfields_org_allbinary_game_layer_GDThreedBehavior
        @rotationAnimationInterfaceArray = rotationAnimationInterfaceArray
    end
    

    # throws Exception
    def reset(gameLayer, gdObject)
        GDThreedBehavior.superclass.java_super_method(:reset, 2).bind(self).call(gameLayer, gdObject)
        @rotationRemainderZ = 0.0
    end
    java_overload :reset, 2, -> { [GDGameLayer, ::Org::Allbinary::Game::Layout::GDObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Layout::GDObject)) end
    

    def updateRotation(gameLayer, timeDelta)
        GDThreedBehavior.superclass.java_super_method(:updateRotation, 2).bind(self).call(gameLayer, timeDelta)
        gdObject = gameLayer.gdObject
        newPortion = (gdObject.rotationZP * timeDelta / 1000.0)
        @rotationRemainderZ = @rotationRemainderZ + newPortion
        angleAdjustment = (((((@rotationRemainderZ).java_d2i) + 0x8000) & 0xFFFF) - 0x8000)
        if angleAdjustment != 0
            gdObject.angleP = (((((gdObject.angleP + angleAdjustment)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768)
            self.setRotationZ(gdObject, angleAdjustment)
            @rotationRemainderZ -= (angleAdjustment).to_f
        else
        end
    end
    java_overload :updateRotation, 2, -> { [GDGameLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && java_overload_args[1].is_a?(::Integer) end
    

    def setRotationZ(gdObject, angleAdjustment)
        rotationAnimation = @rotationAnimationInterfaceArray[gdObject.animation]
        if angleAdjustment > 0
            value = angleAdjustment
            while value > 0
                rotationAnimation.nextRotationZ()
                value = ((((value - 1) + 0x8000) & 0xFFFF) - 0x8000)
            end
        else
            value = angleAdjustment
            while value < 0
                rotationAnimation.previousRotationZ()
                value = ((((value + 1) + 0x8000) & 0xFFFF) - 0x8000)
            end
        end
    end
    java_overload :setRotationZ, 2, -> { [::Org::Allbinary::Game::Layout::GDObject, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && java_overload_args[1].is_a?(::Integer) end
end

module ::Org; module Allbinary; module Animation; autoload :RotationAnimation, "org/allbinary/animation/RotationAnimation" unless const_defined?(:RotationAnimation, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

end; end; end; end

