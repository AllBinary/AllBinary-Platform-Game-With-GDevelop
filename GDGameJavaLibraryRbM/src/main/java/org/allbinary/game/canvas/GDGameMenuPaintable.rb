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
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/paint/GameScrollMenuPaintable"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameMenuPaintable < ::Org::Allbinary::Game::Paint::GameScrollMenuPaintable
    

    def initialize(paintable)
        super(::Org::Allbinary::Game::Paint::MainGameDemoStatePaintable.new(::Org::Allbinary::Game::Paint::OwnershipPaintable.getInstance(), paintable), ::Org::Allbinary::Game::Paint::OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().YELLOW)
    end
end

module ::Org; module Allbinary; module Game; module Paint; autoload :MainGameDemoStatePaintable, "org/allbinary/game/paint/MainGameDemoStatePaintable" unless const_defined?(:MainGameDemoStatePaintable, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Paint; autoload :OwnershipPaintable, "org/allbinary/game/paint/OwnershipPaintable" unless const_defined?(:OwnershipPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :Paintable, "org/allbinary/graphics/paint/Paintable" unless const_defined?(:Paintable, false); end; end; end; end
autoload :GDGameHelpPaintable, "org/allbinary/game/canvas/GDGameHelpPaintable" unless const_defined?(:GDGameHelpPaintable, false)

end; end; end; end

