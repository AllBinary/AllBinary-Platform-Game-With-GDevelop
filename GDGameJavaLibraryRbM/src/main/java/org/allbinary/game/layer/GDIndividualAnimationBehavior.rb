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

class GDIndividualAnimationBehavior < GDAnimationBehaviorBase
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_GDIndividualAnimationBehavior_instance
    end
    

    def self.hasAnimationEnded(current)
        if !(current.isLastFrame()) || !(current.getAnimationBehavior().is_a?(::Org::Allbinary::Animation::IndexedAnimationBehavior))
            return false
        end
        behavior = current.getAnimationBehavior()
        return behavior.loopTotal >= 0 && behavior.elapsedTime >= behavior.frameDelayTime
    end
    

    def animate(gdObject, initIndexedAnimationInterfaceArray, timeDelta)
        begin
            if timeDelta <= 0 || gdObject.timeScale == 0
                return
            end
            indexedAnimation = initIndexedAnimationInterfaceArray[gdObject.animation]
            expected = gdObject.animationFrameCount()
            if expected > 0 && expected != indexedAnimation.getSize()
                return
            end
            timing = indexedAnimation.getAnimationBehavior()
            forward = gdObject.timeScale > 0
            looping = timing.loopTotal < 0
            delay = timing.frameDelayTime
            scaledDelta = ((timeDelta).to_f * ((gdObject.timeScale).to_f).abs).java_round
            elapsed = (timing.elapsedTime).java_min(((jw = (9223372036854775807 - scaledDelta)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)) + scaledDelta
            steps = (delay > 0 ? (elapsed).java_div(delay) : 1)
            timing.elapsedTime = (delay > 0 ? (elapsed).java_rem(delay) : 0)
            size = indexedAnimation.getSize()
            if looping && size > 0
                steps = (steps).java_rem(size)
            else
                steps = [steps, [1, size].max].min
            end
            while steps > 0
                if !(looping) && forward && indexedAnimation.isLastFrame()
                    timing.elapsedTime = delay
                    break
                end
                if forward
                    indexedAnimation.nextFrame()
                else
                    indexedAnimation.previousFrame()
                end
                steps = ((jw = (steps - 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            end
        rescue StandardError => e
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.put(commonStrings.EXCEPTION, self, "animate", e)
        end
    end
    java_overload :animate, 3, -> { [::Org::Allbinary::Game::Layout::GDObject, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layout::GDObject)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && java_overload_args[2].is_a?(::Integer) end

    def self.instance()
        GDIndividualAnimationBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_GDIndividualAnimationBehavior_instance) ? @@jfields_org_allbinary_game_layer_GDIndividualAnimationBehavior_instance : nil
    end

    def self.instance=(value)
        GDIndividualAnimationBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_GDIndividualAnimationBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_GDIndividualAnimationBehavior_instance = GDIndividualAnimationBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDIndividualAnimationBehavior.java_static_fields
            return GDIndividualAnimationBehavior.const_get(name, false) if GDIndividualAnimationBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Animation; autoload :IndexedAnimation, "org/allbinary/animation/IndexedAnimation" unless const_defined?(:IndexedAnimation, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :IndexedAnimationBehavior, "org/allbinary/animation/IndexedAnimationBehavior" unless const_defined?(:IndexedAnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

begin
    GDIndividualAnimationBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

