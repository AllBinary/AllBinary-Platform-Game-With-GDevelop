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

class GDSingleAnimationBehaviorFactory < GDAnimationBehaviorBaseFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDSingleAnimationBehaviorFactory_instance
    end
    

    def create()
        return GDSingleAnimationBehavior.new()
    end
    java_overload :create, 0

    def self.instance()
        GDSingleAnimationBehaviorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDSingleAnimationBehaviorFactory_instance) ? @@jfields_org_allbinary_game_layer_GDSingleAnimationBehaviorFactory_instance : nil
    end

    def self.instance=(value)
        GDSingleAnimationBehaviorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDSingleAnimationBehaviorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_GDSingleAnimationBehaviorFactory_instance = GDSingleAnimationBehaviorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDSingleAnimationBehaviorFactory.java_static_fields
            return GDSingleAnimationBehaviorFactory.const_get(name, false) if GDSingleAnimationBehaviorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false)
autoload :GDSingleAnimationBehavior, "org/allbinary/game/layer/GDSingleAnimationBehavior" unless const_defined?(:GDSingleAnimationBehavior, false)

begin
    GDSingleAnimationBehaviorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

