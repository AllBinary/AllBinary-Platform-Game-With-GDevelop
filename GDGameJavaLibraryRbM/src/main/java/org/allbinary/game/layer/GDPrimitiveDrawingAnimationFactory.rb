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
require "org/allbinary/animation/AnimationInterfaceFactoryInterface"
require "org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface"

module ::Org; module Allbinary; module Game; module Layer

class GDPrimitiveDrawingAnimationFactory
    include ::Org::Allbinary::Animation::AnimationInterfaceFactoryInterface
    include ::Org::Allbinary::Animation::ProceduralAnimationInterfaceFactoryInterface
    attr_accessor :clearBetweenFrames, :absolute, :filled, :outlineSize, :outlineColor, :fillColor

    def jfields_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory
        @clearBetweenFrames = false unless instance_variable_defined?(:@clearBetweenFrames)
        @absolute = false unless instance_variable_defined?(:@absolute)
        @filled = false unless instance_variable_defined?(:@filled)
        @outlineSize = 0 unless instance_variable_defined?(:@outlineSize)
        @outlineColor = 0 unless instance_variable_defined?(:@outlineColor)
        @fillColor = 0 unless instance_variable_defined?(:@fillColor)
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_0(*args)
        when 5 then jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_5(*args)
        when 6 then jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_6(*args)
        else raise ArgumentError, "No constructor of GDPrimitiveDrawingAnimationFactory takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_0()
        jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_5(false, true, 1, 0, 0xffffff)
    end
    

    def jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_5(absolute, filled, outlineSize, outlineColor, fillColor)
        jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, true)
    end
    

    def jnew_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory_6(absolute, filled, outlineSize, outlineColor, fillColor, clearBetweenFrames)
        jfields_org_allbinary_game_layer_GDPrimitiveDrawingAnimationFactory
        @clearBetweenFrames = clearBetweenFrames
        @absolute = absolute
        @filled = filled
        @outlineSize = [0, outlineSize].max
        @outlineColor = outlineColor
        @fillColor = fillColor
    end
    

    def drawing()
        drawing = GDPrimitiveDrawing.new()
        drawing.clearBetweenFrames = @clearBetweenFrames
        drawing.absolute = @absolute
        drawing.filled = @filled
        drawing.outlineSize = @outlineSize
        drawing.color(false, @outlineColor)
        drawing.color(true, @fillColor)
        return drawing
    end
    java_overload :drawing, 0
    

    # throws Exception
    def getInstance(instanceId)
        return self.drawing()
    end
    java_overload :getInstance, 1
    

    # throws Exception
    def getInstanceAnimation(animationInterface)
        return self.drawing()
    end
    java_overload :getInstanceAnimation, 1
    

    def setInitialScale(scaleProperties)
    end
    java_overload :setInitialScale, 1
end

module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false)

end; end; end; end

