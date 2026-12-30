# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Selection and hit areas for a sprite-backed GDevelop title menu. 
class GDTitleMenu
    attr_accessor :horizontal, :keyboard, :names, :disabled, :bounds, :selected, :clicked, :lastFrame, :focused, :initialized, :initialVisibility

    def jfields_org_allbinary_game_canvas_GDTitleMenu
        @horizontal = false unless instance_variable_defined?(:@horizontal)
        @keyboard = false unless instance_variable_defined?(:@keyboard)
        @names = nil unless instance_variable_defined?(:@names)
        @disabled = nil unless instance_variable_defined?(:@disabled)
        @bounds = nil unless instance_variable_defined?(:@bounds)
        @selected = 0 unless instance_variable_defined?(:@selected)
        @clicked = ""
        @lastFrame = -1
        @focused = false unless instance_variable_defined?(:@focused)
        @initialized = false unless instance_variable_defined?(:@initialized)
        @initialVisibility = false unless instance_variable_defined?(:@initialVisibility)
    end
    

    def initialize(horizontal, keyboard, names, bounds)
        jfields_org_allbinary_game_canvas_GDTitleMenu
        @horizontal = horizontal
        @keyboard = keyboard
        @names = names
        @disabled = (Array.new(names.length, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        @bounds = bounds
    end
    

    def clicked()
        return @clicked
    end
    

    def move(step)
        i = 0
        while i < @names.length
            @selected = ((((((@selected + step + @names.length) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(@names.length)
            if !(@disabled[@selected])
                break
            end
            i += 1
        end
    end
    

    def enable(name, enabled)
        i = 0
        while i < @names.length
            if @names[i].equals(name)
                @disabled[i] = !(enabled)
                if !(enabled) && @selected == i
                    self.move(1)
                end
            end
            i += 1
        end
    end
    

    def show(layer, visible)
        if !(@initialized)
            @initialVisibility = visible
            @initialized = true
        end
        layer.setVisible(visible)
        @clicked = ""
        @focused = false
        @selected = 0
        if @disabled.length > 0 && @disabled[0]
            self.move(1)
        end
    end
    

    def reset(layer)
        @lastFrame = -1
        i = 0
        while i < @disabled.length
            @disabled[i] = false
            i += 1
        end
        self.show(layer, @initialVisibility)
    end
    

    def input(state, layer)
        if !(layer.isVisible()) || @names.length == 0
            return false
        end
        if @lastFrame == state.frameIndex()
            return !(@clicked.empty?)
        end
        @lastFrame = state.frameIndex()
        @clicked = ""
        hit = state.titleHit(layer, @bounds)
        if hit >= 0 && !(@disabled[hit])
            @selected = hit
            @focused = true
            @clicked = @names[hit]
        elsif @keyboard
            next_ = state.justPressed((@horizontal ? "Right" : "Down")) || state.justPressed((@horizontal ? "d" : "s"))
            previous = state.justPressed((@horizontal ? "Left" : "Up")) || state.justPressed((@horizontal ? "a" : "w"))
            if next_ || previous
                self.move((next_ ? 1 : -1))
                @focused = true
            end
            if !(@disabled[@selected]) && (state.justPressed("Return") || state.justPressed("Space"))
                @clicked = @names[@selected]
            end
        end
        return !(@clicked.empty?)
    end
    

    def paint(graphics, x, y)
        i = 0
        while i < @names.length
            index = ((((2 + 4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            left = ((((x + @bounds[index]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top = ((((y + @bounds[index + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            width = @bounds[index + 2]
            height = @bounds[index + 3]
            if @disabled[i]
                graphics.setColor(0x393939)
                row = 0
                while row < height
                    graphics.fillRect(left, ((((top + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, 1)
                    row = ((((row + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            elsif @focused && i == @selected
                graphics.setColor(0xffffff)
                graphics.drawRect(((((left - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((height + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            i += 1
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDTitleMenu.new(false, false, Array.new(0, nil), (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDTitleMenu.java_static_fields
            return GDTitleMenu.const_get(name, false) if GDTitleMenu.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

begin
    GDTitleMenu.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

