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
require "org/allbinary/game/layer/AllBinaryJ2METiledLayer"

module ::Org; module Allbinary; module Game; module Layer

class PlacementAllBinaryJ2METiledLayer < AllBinaryJ2METiledLayer
    attr_accessor :colorArray

    def jfields_org_allbinary_game_layer_PlacementAllBinaryJ2METiledLayer
        @colorArray = [::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().RED.to_i, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().GREEN.to_i, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().YELLOW.to_i, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().BLUE.to_i]
    end
    

    def initialize(dataId, tiledLayer, i_Map2DArray, debugColor)
        super(dataId, tiledLayer, i_Map2DArray, debugColor)
        jfields_org_allbinary_game_layer_PlacementAllBinaryJ2METiledLayer
    end
    

    def setPosition(x, y, z)
        PlacementAllBinaryJ2METiledLayer.superclass.java_super_method(:setPosition, 3).bind(self).call(x, y, z)
    end
    java_overload :setPosition, 3, -> { [nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paint(graphics)
        PlacementAllBinaryJ2METiledLayer.superclass.java_super_method(:paint, 1).bind(self).call(graphics)
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
    

    def paintPlacementDebug(graphics)
    end
    java_overload :paintPlacementDebug, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; module Game; autoload :TiledLayer, "javax/microedition/lcdui/game/TiledLayer" unless const_defined?(:TiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end

end; end; end; end

