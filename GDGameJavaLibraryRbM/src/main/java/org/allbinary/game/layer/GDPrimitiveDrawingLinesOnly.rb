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

class GDPrimitiveDrawingLinesOnly < ::Org::Allbinary::Animation::Animation
    attr_accessor :logUtil, :pointFactory, :NULL_ALLBINARY_LAYER, :colorAnimation, :linePathAnimation, :pointList

    def jfields_org_allbinary_game_layer_GDPrimitiveDrawingLinesOnly
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        @NULL_ALLBINARY_LAYER = ::Org::Allbinary::Layer::AllBinaryLayer::NULL_ALLBINARY_LAYER
        @colorAnimation = ::Org::Allbinary::Animation::Animation.new()
        @linePathAnimation = LinePathAnimation.new()
        @pointList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_GDPrimitiveDrawingLinesOnly
    end
    

    def nextFrame()
    end
    java_overload :nextFrame, 0
    

    def clear()
        @pointList.clear()
    end
    java_overload :clear, 0
    

    def addFillColor(basicColor)
        @colorAnimation.setBasicColorP(basicColor)
    end
    java_overload :addFillColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def addLineV2(x, y, x2, y2, thickness)
        @pointList.add(@pointFactory.createXY(x, y))
        @pointList.add(@pointFactory.createXY(x2, y2))
    end
    java_overload :addLineV2, 5, -> { [nil, nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
    

    def paintXY(graphics, x, y)
        @colorAnimation.paintXY(graphics, x, y)
        size = @pointList.size()
        point = nil
        nextPoint = nil
        index = 1
        while index < size
            point = @pointList.get(((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            nextPoint = @pointList.get(index)
            @linePathAnimation.paint(graphics, point, nextPoint, @NULL_ALLBINARY_LAYER)
            index = ((((index + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paintThreedXYZ(graphics, x, y, z)
    end
    java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :LinePathAnimation, "org/allbinary/game/layer/LinePathAnimation" unless const_defined?(:LinePathAnimation, false)

end; end; end; end

