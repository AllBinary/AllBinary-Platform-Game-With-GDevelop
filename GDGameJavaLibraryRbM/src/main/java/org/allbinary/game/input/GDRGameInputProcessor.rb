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
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/GameInputProcessor"

module ::Org; module Allbinary; module Game; module Input

class GDRGameInputProcessor < GameInputProcessor
    attr_accessor :releasedGameInputProcessor

    def jfields_org_allbinary_game_input_GDRGameInputProcessor
        @releasedGameInputProcessor = GameInputProcessor.getInstance()
    end

    def initialize
        super()
        jfields_org_allbinary_game_input_GDRGameInputProcessor
    end
    

    # throws Exception
    def processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
    end
    java_overload :processReleasedEvent, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end

end; end; end; end

