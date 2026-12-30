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
require "org/allbinary/animation/Animation"

module ::Org; module Allbinary; module Game; module Layer

class GDRectOnlyPrimitiveDrawing < ::Org::Allbinary::Animation::Animation
    attr_accessor :logUtil, :rectangleFilledAnimation, :x, :y

    def jfields_org_allbinary_game_layer_GDRectOnlyPrimitiveDrawing
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @rectangleFilledAnimation = ::Org::Allbinary::Animation::Vector::ARectangleFilledAnimation.new()
        @x = 0 unless instance_variable_defined?(:@x)
        @y = 0 unless instance_variable_defined?(:@y)
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_GDRectOnlyPrimitiveDrawing
    end
    

    def nextFrame()
    end
    java_overload :nextFrame, 0
    

    def addFillColor(basicColor)
        @rectangleFilledAnimation.setBasicColorP(basicColor)
    end
    java_overload :addFillColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def addFillRectangle(x, y, x2, y2)
        @rectangleFilledAnimation.x = x
        @rectangleFilledAnimation.y = y
        @rectangleFilledAnimation.setWidth(((((x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @rectangleFilledAnimation.setHeight(((((y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    java_overload :addFillRectangle, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def paintXY(graphics, x, y)
        @rectangleFilledAnimation.paintXY(graphics, @x, @y)
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paintThreedXYZ(graphics, x, y, z)
    end
    java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Animation; module Vector; autoload :ARectangleFilledAnimation, "org/allbinary/animation/vector/ARectangleFilledAnimation" unless const_defined?(:ARectangleFilledAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end

end; end; end; end

