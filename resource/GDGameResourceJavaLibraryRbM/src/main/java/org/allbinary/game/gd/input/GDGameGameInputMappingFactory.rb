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
# package org.allbinary.game.gd.input

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Gd; module Input

class GDGameGameInputMappingFactory
    attr_accessor :gameInputMappingArray

    def jfields_org_allbinary_game_gd_input_GDGameGameInputMappingFactory
        @gameInputMappingArray = Array.new(7, nil)
    end
    

    def self.getInstance()
        return SINGLETON
    end
    

    def initialize()
        jfields_org_allbinary_game_gd_input_GDGameGameInputMappingFactory
        gameKeyFactory = ::Org::Allbinary::Game::Input::GameKeyFactory.getInstance()
        @gameInputMappingArray[0] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Fire", gameKeyFactory.KEY_NUM1)
        @gameInputMappingArray[1] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Up", gameKeyFactory.UP)
        @gameInputMappingArray[2] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Left", gameKeyFactory.LEFT)
        @gameInputMappingArray[3] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Right", gameKeyFactory.RIGHT)
        @gameInputMappingArray[4] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Down", gameKeyFactory.DOWN)
        @gameInputMappingArray[5] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Zoom Out", gameKeyFactory.KEY_NUM3)
        @gameInputMappingArray[6] = ::Org::Allbinary::Game::Input::Mapping::GameInputMapping.new("Zoom In", gameKeyFactory.KEY_NUM0)
    end
    

    def get()
        return @gameInputMappingArray
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, GDGameGameInputMappingFactory.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            GDGameGameInputMappingFactory.java_static_fields
            return GDGameGameInputMappingFactory.const_get(name, false) if GDGameGameInputMappingFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Input; autoload :GameKeyFactory, "org/allbinary/game/input/GameKeyFactory" unless const_defined?(:GameKeyFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Mapping; autoload :GameInputMapping, "org/allbinary/game/input/mapping/GameInputMapping" unless const_defined?(:GameInputMapping, false); end; end; end; end; end

begin
    GDGameGameInputMappingFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

