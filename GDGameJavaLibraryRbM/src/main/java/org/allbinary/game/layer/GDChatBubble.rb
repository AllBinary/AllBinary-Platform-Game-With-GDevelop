# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Screen-space speech bubble with a multiline label and optional name tag. 
class GDChatBubble
    attr_accessor :background, :tag, :message, :title, :lines, :x, :y, :width, :height, :style, :nameStyle, :nameLayers, :pixels, :heading

    def jfields_org_allbinary_game_layer_GDChatBubble
        @background = 0 unless instance_variable_defined?(:@background)
        @tag = 0 unless instance_variable_defined?(:@tag)
        @message = ""
        @title = ""
        @lines = Array.new(0, nil)
        @x = 0 unless instance_variable_defined?(:@x)
        @y = 0 unless instance_variable_defined?(:@y)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @style = GDRichText.new()
        @nameStyle = GDRichText.new()
        @nameLayers = Array.new(0, nil)
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @heading = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end
    

    def initialize(background, tag)
        jfields_org_allbinary_game_layer_GDChatBubble
        @background = GDRichText.rgb(background)
        @tag = (tag.isEmpty() ? @background : GDRichText.rgb(tag))
    end
    

    def update(x, y, message, title)
        @x = x
        @y = y
        @title = title
        if !((@message == message))
            @message = message
            @lines = message.java_split("\n", -1)
        end
    end
    

    def nameLayer(layer)
        if @nameLayers.length == 0 || @nameLayers[0] != layer
            @nameLayers = [layer]
        end
    end
    

    def paint(graphics, layer)
        @style.size = (@lines.length > 4 ? 16 : 20)
        @style.color = 0
        w = (100).java_max(layer.gdObject.width + 48)
        h = (60).java_max(layer.gdObject.height + 36)
        px = ((((@x - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        py = ((((@y - 24 - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if w != @width || h != @height
            @width = w
            @height = h
            @pixels = (Array.new(((((w * (h + 24)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            row = 0
            while row < ((((h + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                radius = [0, ((((10 - [row, ((((h - 1 - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                inset = (row < h ? ((((10 - (Math.sqrt(((((100 - radius * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0)
                start = (row < h ? inset : 32)
                end_ = (row < h ? ((((w - inset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((32 + h + 24 - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                col = start
                while col < end_
                    @pixels[row * w + col] = (0xff000000 - 0x100000000) | @background
                    col += 1
                end
                row += 1
            end
        end
        graphics.drawRGB(@pixels, 0, w, px, py, w, ((((h + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
        if !(@title.empty?)
            labelWidth = ((((15 + @title.length * 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if @heading.length != ((((labelWidth * 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                @heading = (Array.new(((((labelWidth * 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                i = 0
                while i < @heading.length
                    @heading[i] = (0xff000000 - 0x100000000) | @tag
                    i += 1
                end
            end
            graphics.drawRGB(@heading, 0, labelWidth, ((((px - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((py - 15) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), labelWidth, 24, true)
            if @nameLayers.length != 0
                @nameStyle.size = 15
                @nameStyle.color = 0xffffff
                @nameStyle.paint(graphics, @nameLayers[0], ((((px + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((py - 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
        end
        if !(@style.paint(graphics, layer, ((((px + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((py + 18) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            self.fallback(graphics)
        end
    end
    

    def fallback(graphics)
        font = graphics.getFont()
        row = font.getHeight()
        longest = font.stringWidth(@title)
        jfaN69238 = @lines
        jfiN69238 = 0
        while jfiN69238 < jfaN69238.length
            line = jfaN69238[jfiN69238]
            jfiN69238 += 1
            longest = (longest).java_max(font.stringWidth(line))
        end
        left = ((((@x - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top = ((((@y - 24 - @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        previous = graphics.getColor()
        graphics.setColor(@background)
        graphics.fillRoundRect(left, top, ((((longest + 48) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((row * @lines.length + 36) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 20, 20)
        index = 0
        while index < 25
            graphics.drawLine(@x, ((((@y - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((@x + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((@y - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            index += 1
        end
        graphics.setColor(0)
        index = 0
        while index < @lines.length
            graphics.drawString(@lines[index], ((((left + 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 18 + index * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
            index += 1
        end
        if !(@title.empty?)
            graphics.setColor(@tag)
            graphics.fillRoundRect(((((left - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top - (row).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), font.stringWidth(@title) + 16, ((((row + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10, 10)
            graphics.setColor(0xffffff)
            graphics.drawString(@title, ((((left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top - (row).java_div(2) + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
        end
        graphics.setColor(previous)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NONE, GDChatBubble.new("255;255;255", ""))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE].include?(name)
            GDChatBubble.java_static_fields
            return GDChatBubble.const_get(name, false) if GDChatBubble.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false)

begin
    GDChatBubble.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

