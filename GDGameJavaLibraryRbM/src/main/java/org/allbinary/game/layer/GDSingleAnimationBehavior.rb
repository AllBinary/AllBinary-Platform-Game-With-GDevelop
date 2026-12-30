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
require "org/allbinary/game/layer/GDAnimationBehaviorBase"

module ::Org; module Allbinary; module Game; module Layer

class GDSingleAnimationBehavior < GDAnimationBehaviorBase
    attr_accessor :elapsedTime

    def jfields_org_allbinary_game_layer_GDSingleAnimationBehavior
        @elapsedTime = 0
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_GDSingleAnimationBehavior
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDSingleAnimationBehavior_instance
    end
    

    def animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta)
        begin
            @elapsedTime = ((jw = (@elapsedTime + timeDelta)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            if @elapsedTime > 200
                @elapsedTime = ((jw = (@elapsedTime - 200)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame()
            end
        rescue StandardError => e
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.put(commonStrings.EXCEPTION, self, "animate", e)
        end
    end
    java_overload :animate, 3, -> { [::Org::Allbinary::Game::Layout::GDObject, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && java_overload_args[2].is_a?(::Integer) end

    def self.instance()
        GDSingleAnimationBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDSingleAnimationBehavior_instance) ? @@jfields_org_allbinary_game_layer_GDSingleAnimationBehavior_instance : nil
    end

    def self.instance=(value)
        GDSingleAnimationBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDSingleAnimationBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_GDSingleAnimationBehavior_instance = GDSingleAnimationBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDSingleAnimationBehavior.java_static_fields
            return GDSingleAnimationBehavior.const_get(name, false) if GDSingleAnimationBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

begin
    GDSingleAnimationBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

