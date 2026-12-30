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
require "org/allbinary/game/layer/ResetAnimationBehavior"

module ::Org; module Allbinary; module Game; module Layer

class ResetRotationAnimationBehavior < ResetAnimationBehavior
    attr_accessor :frameUtil

    def jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior
        @frameUtil = ::Org::Allbinary::MathPackage::FrameUtil.getInstance()
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior_instance
    end
    

    def resetAnimation(indexedAnimationInterfaceArray, animationIndex)
        indexedAnimationInterfaceArray[animationIndex].setFrame(@frameUtil.getFrameForAngle((((0).to_i + 32768) % 65536 - 32768), 1))
    end
    java_overload :resetAnimation, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && java_overload_args[1].is_a?(::Integer) end

    def self.instance()
        ResetRotationAnimationBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior_instance) ? @@jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior_instance : nil
    end

    def self.instance=(value)
        ResetRotationAnimationBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_ResetRotationAnimationBehavior_instance = ResetRotationAnimationBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ResetRotationAnimationBehavior.java_static_fields
            return ResetRotationAnimationBehavior.const_get(name, false) if ResetRotationAnimationBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :FrameUtil, "org/allbinary/math/FrameUtil" unless const_defined?(:FrameUtil, false); end; end; end

begin
    ResetRotationAnimationBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

