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
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class GDSceneGlobals
    attr_accessor :instructions, :anyKeyProcessorArray, :inputProcessorArray, :unmappedInputProcessorArray
    # Public field names match the named children in a GDevelop coordinate array. 
    class VariablePoint
        attr_accessor :X, :Y

        def jfields_org_allbinary_game_canvas_GDSceneGlobals_VariablePoint
            @X = 0.0 unless instance_variable_defined?(:@X)
            @Y = 0.0 unless instance_variable_defined?(:@Y)
        end
        

        def initialize(x, y)
            x = x.to_f
            y = y.to_f
            jfields_org_allbinary_game_canvas_GDSceneGlobals_VariablePoint
            @X = x
            @Y = y
        end
    end

    def jfields_org_allbinary_game_canvas_GDSceneGlobals
        @instructions = GDInstructionState.new()
        @anyKeyProcessorArray = Array.new(1, nil)
        @inputProcessorArray = Array.new(::Org::Allbinary::Game::Input::InputFactory.getInstance().MAX, nil)
        @unmappedInputProcessorArray = Array.new(::Org::Allbinary::Game::Input::InputFactory.getInstance().MAX, nil)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDSceneGlobals
    end
    

    def self.hasCurrent()
        return ACTIVE.get() != nil
    end
    

    def deactivate()
        if (ACTIVE.get()).equal?(self)
            ACTIVE.remove()
        end
    end
    

    def self.current()
        globals = ACTIVE.get()
        if globals == nil
            raise ::Java::Lang::IllegalStateException.new("No active GDevelop scene")
        end
        return globals
    end
    

    def activate()
        ACTIVE.set(self)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:ACTIVE, ::Java::Lang::ThreadLocal.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:ACTIVE].include?(name)
            GDSceneGlobals.java_static_fields
            return GDSceneGlobals.const_get(name, false) if GDSceneGlobals.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Input; autoload :GameInputProcessor, "org/allbinary/game/input/GameInputProcessor" unless const_defined?(:GameInputProcessor, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; autoload :InputFactory, "org/allbinary/game/input/InputFactory" unless const_defined?(:InputFactory, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
require "java/lang/ThreadLocal"

begin
    GDSceneGlobals.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

