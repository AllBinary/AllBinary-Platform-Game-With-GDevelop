# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# One running flash per behavior and object, advanced in layer time. 
class GDFlash
    attr_accessor :kind, :halfPeriod, :elapsed, :duration, :running, :original, :opacity, :target, :color, :tint, :effect

    def jfields_org_allbinary_game_canvas_GDFlash
        @kind = nil unless instance_variable_defined?(:@kind)
        @halfPeriod = 0.0 unless instance_variable_defined?(:@halfPeriod)
        @elapsed = 0 unless instance_variable_defined?(:@elapsed)
        @duration = 0 unless instance_variable_defined?(:@duration)
        @running = false unless instance_variable_defined?(:@running)
        @original = false unless instance_variable_defined?(:@original)
        @opacity = 0.0 unless instance_variable_defined?(:@opacity)
        @target = 0.0 unless instance_variable_defined?(:@target)
        @color = nil unless instance_variable_defined?(:@color)
        @tint = nil unless instance_variable_defined?(:@tint)
        @effect = ""
    end
    

    def initialize(kind, period)
        period = period.to_f
        jfields_org_allbinary_game_canvas_GDFlash
        @kind = kind
        @halfPeriod = period
    end
    

    def running()
        return @running
    end
    

    def period_j0()
        return @halfPeriod
    end
    

    def period_j1(seconds)
        seconds = seconds.to_f
        @halfPeriod = (0.001).java_max(seconds)
    end

    def period(*java_overload_args)
        return period_j0(*java_overload_args) if java_overload_args.length == 0
        return period_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method period takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def start(layer, state, seconds, tint, target, effect)
        seconds = seconds.to_f
        target = target.to_f
        if @running && !((@effect == effect))
            self.stop(layer, state)
        end
        if !(@running)
            @color = layer.gdObject.basicColor
            @opacity = layer.gdObject.opacity
            @original = ((@kind == "FlashEffect") ? (state.effects(layer).getOrDefault(effect, "false").to_s.downcase == "true") : layer.isVisible())
            @running = true
            @elapsed = 0
        end
        @tint = tint
        @effect = effect
        @target = (0).java_max((255).java_min(target))
        @duration = (seconds > 0.0 ? ((jw = (@elapsed + [1, (seconds * 1000.0).java_round].max)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) : 0)
        self.step(layer, state, 0)
    end
    

    # throws Exception
    def stop(layer, state)
        if @running
            @running = false
            self.apply(layer, state, false, 0)
        end
    end
    

    # throws Exception
    def step(layer, state, delta)
        if !(@running)
            return
        end
        @elapsed = ((jw = (@elapsed + delta)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        if @duration > 0 && @elapsed >= @duration
            self.stop(layer, state)
            return
        end
        phase = ((@elapsed).to_f / (1.0).java_max(1000.0 * @halfPeriod)).java_rem(2.0)
        t = (phase <= 1.0 ? phase : 2.0 - phase)
        ease = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t))
        self.apply(layer, state, phase < 1.0, ease)
    end
    

    # throws Exception
    def apply(layer, state, on, ease)
        ease = ease.to_f
        case @kind
        when "Flash"
                layer.setVisible(on != @original)
                
        when "FlashColor"
                layer.gdObject.basicColor = (on ? @tint : @color)
                layer.setBasicColor(layer.gdObject.basicColor)
                
        when "FlashOpacity"
                layer.gdObject.opacity = (@opacity + (@target - @opacity) * ease)
                layer.updateGDObject(0)
                
        when "FlashEffect"
                state.effects(layer).put(@effect, (on != @original).java_text)
                
        end
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

