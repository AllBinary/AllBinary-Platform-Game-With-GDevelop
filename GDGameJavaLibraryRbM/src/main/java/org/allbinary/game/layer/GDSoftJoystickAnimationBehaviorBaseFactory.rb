# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
require "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory"

module ::Org; module Allbinary; module Game; module Layer

class GDSoftJoystickAnimationBehaviorBaseFactory < GDAnimationBehaviorBaseFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehaviorBaseFactory_instance
    end
    

    def create()
        return GDSoftJoystickAnimationBehavior.new()
    end
    java_overload :create, 0

    def self.instance()
        GDSoftJoystickAnimationBehaviorBaseFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehaviorBaseFactory_instance) ? @@jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehaviorBaseFactory_instance : nil
    end

    def self.instance=(value)
        GDSoftJoystickAnimationBehaviorBaseFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehaviorBaseFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_GDSoftJoystickAnimationBehaviorBaseFactory_instance = GDSoftJoystickAnimationBehaviorBaseFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDSoftJoystickAnimationBehaviorBaseFactory.java_static_fields
            return GDSoftJoystickAnimationBehaviorBaseFactory.const_get(name, false) if GDSoftJoystickAnimationBehaviorBaseFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)
autoload :GDSoftJoystickAnimationBehavior, "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior" unless const_defined?(:GDSoftJoystickAnimationBehavior, false)

begin
    GDSoftJoystickAnimationBehaviorBaseFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

