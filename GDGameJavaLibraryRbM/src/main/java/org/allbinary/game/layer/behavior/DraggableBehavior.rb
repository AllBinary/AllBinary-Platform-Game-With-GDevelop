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
# package org.allbinary.game.layer.behavior

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/behavior/GDBehavior"

module ::Org; module Allbinary; module Game; module Layer; module Behavior

class DraggableBehavior < GDBehavior
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_behavior_DraggableBehavior_instance
    end
    

    def initialize()
        super()
    end
    

    def process(gameLayerList, index, graphics)
        return false
    end
    java_overload :process, 3, -> { [::Org::Allbinary::Util::BasicArrayList, nil, ::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) && java_overload_args[1].is_a?(::Integer) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Javax::Microedition::Lcdui::Graphics)) end

    def self.instance()
        DraggableBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_behavior_DraggableBehavior_instance) ? @@jfields_org_allbinary_game_layer_behavior_DraggableBehavior_instance : nil
    end

    def self.instance=(value)
        DraggableBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_behavior_DraggableBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_behavior_DraggableBehavior_instance = DraggableBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DraggableBehavior.java_static_fields
            return DraggableBehavior.const_get(name, false) if DraggableBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

begin
    DraggableBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

