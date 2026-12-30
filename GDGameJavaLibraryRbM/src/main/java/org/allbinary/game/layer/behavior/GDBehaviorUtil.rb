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
# package org.allbinary.game.layer.behavior

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Behavior

class GDBehaviorUtil
    attr_accessor :PATHFINDING_BEHAVIOR_INDEX, :DRAGGABLE_BEHAVIOR_INDEX, :PHYSICS2_BEHAVIOR_INDEX, :TOPDOWNMOVEMENT_BEHAVIOR_INDEX, :SPRITEPROJECTION_BEHAVIOR_INDEX, :MAX

    def jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil
        @PATHFINDING_BEHAVIOR_INDEX = 0
        @DRAGGABLE_BEHAVIOR_INDEX = 1
        @PHYSICS2_BEHAVIOR_INDEX = 2
        @TOPDOWNMOVEMENT_BEHAVIOR_INDEX = ((((@PHYSICS2_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @SPRITEPROJECTION_BEHAVIOR_INDEX = ((((@TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @MAX = ((((@SPRITEPROJECTION_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end

    def initialize
        jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil_instance
    end
    

    def getInstance(index)
        if index == @PATHFINDING_BEHAVIOR_INDEX
            return PathFindingBehavior.getInstance()
        elsif index == @DRAGGABLE_BEHAVIOR_INDEX
            return DraggableBehavior.getInstance()
        else
            raise RuntimeError.new()
        end
    end

    def self.instance()
        GDBehaviorUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil_instance) ? @@jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil_instance : nil
    end

    def self.instance=(value)
        GDBehaviorUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_behavior_GDBehaviorUtil_instance = GDBehaviorUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDBehaviorUtil.java_static_fields
            return GDBehaviorUtil.const_get(name, false) if GDBehaviorUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :DraggableBehavior, "org/allbinary/game/layer/behavior/DraggableBehavior" unless const_defined?(:DraggableBehavior, false)
autoload :GDBehavior, "org/allbinary/game/layer/behavior/GDBehavior" unless const_defined?(:GDBehavior, false)
autoload :PathFindingBehavior, "org/allbinary/game/layer/behavior/PathFindingBehavior" unless const_defined?(:PathFindingBehavior, false)

begin
    GDBehaviorUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

