# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Canvas

# The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition
    attr_accessor :clock, :start, :duration, :color, :opacity, :type, :direction, :row

    def jfields_org_allbinary_game_canvas_GDFlashTransition
        @clock = nil unless instance_variable_defined?(:@clock)
        @start = 0 unless instance_variable_defined?(:@start)
        @duration = 0 unless instance_variable_defined?(:@duration)
        @color = 0 unless instance_variable_defined?(:@color)
        @opacity = 0 unless instance_variable_defined?(:@opacity)
        @type = nil unless instance_variable_defined?(:@type)
        @direction = nil unless instance_variable_defined?(:@direction)
        @row = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end
    

    def initialize(clock, color, seconds, type, direction, opacity)
        seconds = seconds.to_f
        jfields_org_allbinary_game_canvas_GDFlashTransition
        @clock = clock
        @start = clock.sceneTime()
        @duration = [0, (seconds * 1000.0).java_round].max
        @color = color & 0xffffff
        @opacity = (opacity <= 0 ? 255 : [255, opacity].min)
        @type = (type.empty? ? "Flash" : type)
        @direction = direction
    end
    

    def ended()
        return @clock.sceneTime() - @start >= @duration
    end
    

    def progress()
        elapsed = (0).java_max(@clock.sceneTime() - @start)
        t = (@duration == 0 ? 1 : (1.0).java_min((elapsed).to_f / (@duration).to_f))
        if (@direction == "Backward")
            return 1.0 - t
        end
        if (@direction == "Both")
            return (2.0 * t).java_min(2.0 * (1.0 - t))
        end
        return t
    end
    

    def paint(graphics)
        progress = self.progress()
        if progress <= 0.0
            return
        end
        left = graphics.getClipX()
        top = graphics.getClipY()
        width = graphics.getClipWidth()
        height = graphics.getClipHeight()
        if width <= 0 || height <= 0
            return
        end
        alpha = ((@type == "Flash") ? (((((progress * (@opacity).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : @opacity)
        if alpha == 0
            return
        end
        w = ((@type == "Horizontal") ? (((((progress * (width).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : width)
        h = ((@type == "Vertical") ? (((((progress * (height).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : height)
        if w == 0 || h == 0
            return
        end
        circle = (@type == "Circular") && progress < 1.0
        radius = (((Math.hypot(width, height) * 0.5 + 1) * progress).ceil).java_d2i
        if alpha == 255
            original = graphics.getColor()
            begin
                graphics.setColor((0xff000000 - 0x100000000) | @color)
                if circle
                    graphics.fillArc(((((left + (width).java_div(2) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (height).java_div(2) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                else
                    graphics.fillRect(left, top, w, h)
                end
            ensure
                graphics.setColor(original)
            end
            return
        end
        if @row.length < w
            @row = (Array.new(w, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        Arrays.fill(@row, (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | @color)
        y = 0
        while y < h
            inset = 0
            if circle
                dy = ((((y - (height).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (dy).abs >= radius
                    y += 1; next
                end
                half = (Math.sqrt((radius).to_f * (radius).to_f - (dy).to_f * (dy).to_f)).java_d2i
                inset = [0, (((((width).java_div(2) - half) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            end
            graphics.drawRGB(@row, 0, w, ((((left + inset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 2 * inset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1, true)
            y += 1
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NONE, Array.new(0, nil))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE].include?(name)
            GDFlashTransition.java_static_fields
            return GDFlashTransition.const_get(name, false) if GDFlashTransition.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

begin
    GDFlashTransition.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

