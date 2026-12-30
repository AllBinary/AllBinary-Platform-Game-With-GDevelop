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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/ScalableBaseProcessor"

module ::Org; module Allbinary; module Game; module Layer

class ScalableProcessor < ScalableBaseProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_ScalableProcessor_instance
    end
    

    def process(gameLayer, initIndexedAnimationInterface)
        gdObject = gameLayer.gdObject
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY)
    end
    java_overload :process, 2, -> { [GDGameLayer, ::Org::Allbinary::Animation::IndexedAnimation] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(GDGameLayer)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Animation::IndexedAnimation)) end

    def self.instance()
        ScalableProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_ScalableProcessor_instance) ? @@jfields_org_allbinary_game_layer_ScalableProcessor_instance : nil
    end

    def self.instance=(value)
        ScalableProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_ScalableProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_ScalableProcessor_instance = ScalableProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScalableProcessor.java_static_fields
            return ScalableProcessor.const_get(name, false) if ScalableProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

begin
    ScalableProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

