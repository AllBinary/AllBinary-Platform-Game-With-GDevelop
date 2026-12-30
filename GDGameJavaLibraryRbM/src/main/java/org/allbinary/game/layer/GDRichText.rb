# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Text properties used by BBText and label-effect events. 
class GDRichText
    attr_accessor :markup, :family, :align, :size, :fontScale, :fontPixels, :naturalWrap, :wrap, :color, :outline, :outlineWidth, :shadow, :shadowColor, :distance, :direction, :drawnLines, :drawnStyles
    class Renderer
        

        def paint(style, graphics, layer, x, y)
            return false
        end
    end

    def jfields_org_allbinary_game_layer_GDRichText
        @markup = false unless instance_variable_defined?(:@markup)
        @family = "Arial"
        @align = "left"
        @size = 24
        @fontScale = 1.0
        @fontPixels = 24.0
        @naturalWrap = 0.0 unless instance_variable_defined?(:@naturalWrap)
        @wrap = 0 unless instance_variable_defined?(:@wrap)
        @color = 0xffffff
        @outline = 0 unless instance_variable_defined?(:@outline)
        @outlineWidth = 0 unless instance_variable_defined?(:@outlineWidth)
        @shadow = false unless instance_variable_defined?(:@shadow)
        @shadowColor = 0 unless instance_variable_defined?(:@shadowColor)
        @distance = 0 unless instance_variable_defined?(:@distance)
        @direction = 0.0 unless instance_variable_defined?(:@direction)
        @drawnLines = 0 unless instance_variable_defined?(:@drawnLines)
        @drawnStyles = 0 unless instance_variable_defined?(:@drawnStyles)
    end

    def initialize
        jfields_org_allbinary_game_layer_GDRichText
    end
    

    def self.install(renderer)
        @@renderer = renderer
    end
    

    def refreshDimensions()
        @size = [1, (((((@fontPixels * @fontScale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
        @wrap = [0, (((((@naturalWrap * @fontScale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
    end
    

    def configure(font, alignment, fontSize, color, width)
        @markup = true
        @family = font
        @align = alignment
        @size = fontSize
        @fontPixels = (fontSize).to_f
        @naturalWrap = (width).to_f
        @color = color
        @wrap = width
    end
    

    def configureOutlined(alignment, fontSize, color, width, strokeColor, strokeWidth)
        self.configure(@family, alignment, fontSize, color, width)
        @markup = false
        @outline = GDRichText.rgb(strokeColor)
        @outlineWidth = strokeWidth
    end
    

    def self.rgb(value)
        if value.start_with?("#")
            return JavaSemanticsText.parse_int(value[1..], 16, 32)
        end
        first = value.indexOf(";")
        last = value.lastIndexOf(";")
        if first <= 0 || first == last
            raise ::Java::Lang::IllegalArgumentException.new(value)
        end
        return (((((JavaSemanticsText.parse_int(value[0...first], 10, 32)) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((JavaSemanticsText.parse_int(value[((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)...last], 10, 32)) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | JavaSemanticsText.parse_int(value[((((last + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..], 10, 32)
    end
    

    def paint(graphics, layer, x, y)
        return @@renderer.paint(self, graphics, layer, x, y)
    end

    def self.renderer()
        GDRichText.java_static_fields unless @java_static_fields_started
        return defined?(@@renderer) ? @@renderer : nil
    end

    def self.renderer=(value)
        GDRichText.java_static_fields unless @java_static_fields_started
        @@renderer = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NONE, GDRichText.new())
            @@renderer = Renderer.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE].include?(name)
            GDRichText.java_static_fields
            return GDRichText.const_get(name, false) if GDRichText.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

begin
    GDRichText.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

