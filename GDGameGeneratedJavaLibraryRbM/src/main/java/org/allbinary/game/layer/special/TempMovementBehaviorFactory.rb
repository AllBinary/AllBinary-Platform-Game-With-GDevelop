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
# package org.allbinary.game.layer.special

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Special

class TempMovementBehaviorFactory
    attr_accessor :movementBehavior

    def jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory
        @movementBehavior = TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR
    end

    def initialize
        jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory_instance
    end

    def self.instance()
        TempMovementBehaviorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory_instance) ? @@jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory_instance : nil
    end

    def self.instance=(value)
        TempMovementBehaviorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_special_TempMovementBehaviorFactory_instance = TempMovementBehaviorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TempMovementBehaviorFactory.java_static_fields
            return TempMovementBehaviorFactory.const_get(name, false) if TempMovementBehaviorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :TempMovementBehavior, "org/allbinary/game/layer/special/TempMovementBehavior" unless const_defined?(:TempMovementBehavior, false)

begin
    TempMovementBehaviorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

