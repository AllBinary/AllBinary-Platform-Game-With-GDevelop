# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Translate panel slider limits and steps to the native 0..100 thumb position. 
class GDPanelControls
    attr_accessor :values, :pending
    class Range
        attr_accessor :min, :max, :step, :value, :percent

        def jfields_org_allbinary_game_canvas_GDPanelControls_Range
            @min = 0.0 unless instance_variable_defined?(:@min)
            @max = 0.0 unless instance_variable_defined?(:@max)
            @step = 0.0 unless instance_variable_defined?(:@step)
            @value = 0.0 unless instance_variable_defined?(:@value)
            @percent = 0 unless instance_variable_defined?(:@percent)
        end
        

        def initialize(min, max, step)
            min = min.to_f
            max = max.to_f
            step = step.to_f
            jfields_org_allbinary_game_canvas_GDPanelControls_Range
            @min = min
            @max = max
            @step = step
        end
        

        def assign(layer, input)
            input = input.to_f
            normalized = (@step > 0.0 ? @min + (((input - @min) / @step).java_round).to_f * @step : input)
            @value = (@min).java_max((@max).java_min(normalized))
            @percent = (@max > @min ? ((((((@value - @min) * 100.0 / (@max - @min)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0)
            layer.setValue(@percent)
        end
    end

    def jfields_org_allbinary_game_canvas_GDPanelControls
        @values = ::Java::Util::WeakHashMap.new()
        @pending = ::Java::Util::WeakHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDPanelControls
    end
    

    def update(state, sliders, min, max, step, initial)
        min = min.to_f
        max = max.to_f
        step = step.to_f
        initial = initial.to_f
        i = 0
        while i < sliders.size()
            slider = sliders.get(i)
            if !(@values.containsKey(slider))
                range = Range.new(min, max, step)
                @values.put(slider, range)
                range.assign(slider, (@pending.containsKey(slider) ? @pending.remove(slider) : initial))
            end
            range = @values.get(slider)
            if !(state.enabled(slider, "PanelSpriteSlider"))
                if slider.Value() != range.percent
                    slider.setValue(range.percent)
                end
                i += 1; next
            end
            if state.pressing(slider)
                x = state.pressingX(slider)
                width = (1).java_max(slider.getX2() - slider.getXP())
                range.assign(slider, min + ((max - min) * (x - slider.getXP())).java_div(width))
            elsif slider.Value() != range.percent
                range.assign(slider, min + (max - min) * slider.Value() / 100.0)
            end
            i += 1
        end
    end
    

    def set(layer, value)
        value = value.to_f
        if @values.containsKey(layer)
            @values.get(layer).assign(layer, value)
        else
            @pending.put(layer, value)
        end
    end
    

    def get(layer)
        return (@values.containsKey(layer) ? @values.get(layer).value : layer.Value())
    end
    

    def reset()
        @values.clear()
        @pending.clear()
    end
end

module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

