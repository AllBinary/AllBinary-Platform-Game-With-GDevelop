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
require "org/allbinary/animation/AnimationInterface"
require "org/allbinary/game/paint/help/InputMappingHelpPaintable"

module ::Org; module Allbinary; module Game; module Canvas

class GDGameInputMappingHelpPaintable < ::Org::Allbinary::Game::Paint::Help::InputMappingHelpPaintable
    include ::Org::Allbinary::Animation::AnimationInterface
    

    def self.getInstance()
        return SINGLETON
    end
    

    def initialize()
        super(::Org::Allbinary::Game::Gd::Input::GDGameGameInputMappingFactory.getInstance().get(), ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().BLACK, ::Org::Allbinary::Graphics::Color::BasicColorFactory.getInstance().YELLOW)
    end
    

    def paintXY(graphics, x, y)
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paintThreedXYZ(graphics, x, y, z)
    end
    java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    # throws Exception
    def nextFrame()
    end
    java_overload :nextFrame, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, GDGameInputMappingHelpPaintable.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            GDGameInputMappingHelpPaintable.java_static_fields
            return GDGameInputMappingHelpPaintable.const_get(name, false) if GDGameInputMappingHelpPaintable.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Gd; module Input; autoload :GDGameGameInputMappingFactory, "org/allbinary/game/gd/input/GDGameGameInputMappingFactory" unless const_defined?(:GDGameGameInputMappingFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Paint; module Help; autoload :HelpPaintable, "org/allbinary/game/paint/help/HelpPaintable" unless const_defined?(:HelpPaintable, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end

begin
    GDGameInputMappingHelpPaintable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

