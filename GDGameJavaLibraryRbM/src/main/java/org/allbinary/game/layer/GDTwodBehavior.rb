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

module ::Org; module Allbinary; module Game; module Layer

class GDTwodBehavior
    attr_accessor :animationBehavior, :rotationRemainder

    def jfields_org_allbinary_game_layer_GDTwodBehavior
        @animationBehavior = nil unless instance_variable_defined?(:@animationBehavior)
        @rotationRemainder = 0.0 unless instance_variable_defined?(:@rotationRemainder)
    end
    

    def initialize(animationBehavior)
        jfields_org_allbinary_game_layer_GDTwodBehavior
        @animationBehavior = animationBehavior
    end
    

    def process(gdObject, rotationAnimation)
    end
    

    # throws Exception
    def reset(gameLayer, gdObject)
        @rotationRemainder = 0.0
        @animationBehavior.set(gameLayer, gdObject)
    end
    

    def updateRotation(gameLayer, timeDelta)
        gdObject = gameLayer.gdObject
        newPortion = (gdObject.rotationP * timeDelta / 1000.0)
        @rotationRemainder = @rotationRemainder + newPortion
        angleAdjustment = (((((@rotationRemainder).java_d2i) + 0x8000) & 0xFFFF) - 0x8000)
        if angleAdjustment != 0
            adjustedAngle2 = gdObject.angleP + angleAdjustment
            while adjustedAngle2 > 359
                adjustedAngle2 = ((((adjustedAngle2 - 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            while adjustedAngle2 < 0
                adjustedAngle2 = ((((adjustedAngle2 + 360) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            gdObject.setAngle((((adjustedAngle2).to_i + 32768) % 65536 - 32768))
            gdObject.angleP = (((adjustedAngle2).to_i + 32768) % 65536 - 32768)
            self.getAnimationBehavior().setRotation(gameLayer, angleAdjustment)
            @rotationRemainder -= (angleAdjustment).to_f
        else
        end
    end
    

    def getAnimationBehavior()
        return @animationBehavior
    end
end

module ::Org; module Allbinary; module Animation; autoload :RotationAnimation, "org/allbinary/animation/RotationAnimation" unless const_defined?(:RotationAnimation, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

end; end; end; end

