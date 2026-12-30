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
# package org.allbinary.game.layer.form

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory"

module ::Org; module Allbinary; module Game; module Layer; module Form

class GDTextInputAnimationBehaviorFactory < ::Org::Allbinary::Game::Layer::GDAnimationBehaviorBaseFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_form_GDTextInputAnimationBehaviorFactory_instance
    end
    

    def create()
        return GDTextInputAnimationBehavior.new()
    end
    java_overload :create, 0

    def self.instance()
        GDTextInputAnimationBehaviorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_form_GDTextInputAnimationBehaviorFactory_instance) ? @@jfields_org_allbinary_game_layer_form_GDTextInputAnimationBehaviorFactory_instance : nil
    end

    def self.instance=(value)
        GDTextInputAnimationBehaviorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_form_GDTextInputAnimationBehaviorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_form_GDTextInputAnimationBehaviorFactory_instance = GDTextInputAnimationBehaviorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDTextInputAnimationBehaviorFactory.java_static_fields
            return GDTextInputAnimationBehaviorFactory.const_get(name, false) if GDTextInputAnimationBehaviorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :GDAnimationBehaviorBase, "org/allbinary/game/layer/GDAnimationBehaviorBase" unless const_defined?(:GDAnimationBehaviorBase, false); end; end; end; end
autoload :GDTextInputAnimationBehavior, "org/allbinary/game/layer/form/GDTextInputAnimationBehavior" unless const_defined?(:GDTextInputAnimationBehavior, false)

begin
    GDTextInputAnimationBehaviorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

