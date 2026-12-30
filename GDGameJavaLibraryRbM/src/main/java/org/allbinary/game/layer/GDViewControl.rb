# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Screen controls and outline for a primitive drawing object. 
class GDViewControl
    attr_accessor :width, :size, :color, :trackHeight, :low, :high, :spacing, :value, :checkbox, :checked, :readOnly, :topAligned, :border, :left, :top, :right, :bottom, :outline, :thickness, :drawBorder, :pixels, :lineColor, :filledWidth

    def jfields_org_allbinary_game_layer_GDViewControl
        @width = 0 unless instance_variable_defined?(:@width)
        @size = 0 unless instance_variable_defined?(:@size)
        @color = 0 unless instance_variable_defined?(:@color)
        @trackHeight = 0 unless instance_variable_defined?(:@trackHeight)
        @low = 0.0 unless instance_variable_defined?(:@low)
        @high = 0.0 unless instance_variable_defined?(:@high)
        @spacing = 0.0 unless instance_variable_defined?(:@spacing)
        @value = 0.0 unless instance_variable_defined?(:@value)
        @checkbox = false unless instance_variable_defined?(:@checkbox)
        @checked = false unless instance_variable_defined?(:@checked)
        @readOnly = false unless instance_variable_defined?(:@readOnly)
        @topAligned = false unless instance_variable_defined?(:@topAligned)
        @border = false unless instance_variable_defined?(:@border)
        @left = 0 unless instance_variable_defined?(:@left)
        @top = 0 unless instance_variable_defined?(:@top)
        @right = 0 unless instance_variable_defined?(:@right)
        @bottom = 0 unless instance_variable_defined?(:@bottom)
        @outline = 0 unless instance_variable_defined?(:@outline)
        @thickness = 1
        @drawBorder = false unless instance_variable_defined?(:@drawBorder)
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @lineColor = 0 unless instance_variable_defined?(:@lineColor)
        @filledWidth = -1
    end

    def initialize
        jfields_org_allbinary_game_layer_GDViewControl
    end
    

    def meter(width, height, maximum, value)
        maximum = maximum.to_f
        value = value.to_f
        if width < 1 || height < 1 || width > 4096 || height > 4096 || ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > 4194304
            raise ::Java::Lang::IllegalArgumentException.new("Invalid continuous bar dimensions")
        end
        self.slider(width, height, 1, 0x1877d3, 0, maximum, 0, value)
        @readOnly = true
        @topAligned = true
    end
    

    def maximum()
        return @high
    end
    

    def isMeter()
        return @topAligned
    end
    

    def parseColor(tint)
        return GDRichText.rgb(tint.gsub(" ", ""))
    end
    

    def slider(length, height, thumb, tint, minimum, maximum, interval, initial)
        minimum = minimum.to_f
        maximum = maximum.to_f
        interval = interval.to_f
        initial = initial.to_f
        @width = [1, length].max
        @trackHeight = [1, height].max
        @size = [1, thumb].max
        @color = tint
        @low = minimum
        @high = maximum
        @spacing = interval
        self.setValue(initial)
    end
    

    def checkbox_j3(side, tint, initial)
        @checkbox = true
        @color = tint
        @size = side
        @checked = initial
    end

    def checkbox(*java_overload_args)
        return checkbox_j3(*java_overload_args) if java_overload_args.length == 3
        return @checkbox if java_overload_args.empty?
        raise ArgumentError, "No method checkbox takes #{java_overload_args.length} arguments"
    end
    

    def setChecked(value)
        @checked = value
    end
    

    def setReadOnly(readOnly)
        @readOnly = readOnly
    end
    

    def checked()
        return @checked
    end
    

    def setValue(next_)
        next_ = next_.to_f
        @value = (@high).java_min((@low).java_max(next_))
    end
    

    def setMaximum(maximum)
        maximum = maximum.to_f
        @high = (@low).java_max(maximum)
        self.setValue(@value)
    end
    

    def value()
        return @value
    end
    

    def contains(x, y)
        if @readOnly
            return false
        end
        if @checkbox
            return x >= 0 && y >= 0 && x < @size && y < @size
        end
        return !(@border) && x >= (((((-@size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(2) && x <= ((((@width + (@size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && (y).abs <= @size
    end
    

    def input(x, press)
        if @readOnly
            return
        end
        if @checkbox
            if press
                @checked = !(@checked)
            end
            return
        end
        offset = (x).to_f * (@high - @low) / (@width).to_f
        if @spacing > 0.0
            ticks = (offset / @spacing).java_round
            inverse = 1.0 / @spacing
            self.setValue(@low + ((inverse == Math.rint(inverse) ? (ticks).to_f / inverse : (ticks).to_f * @spacing)))
        else
            self.setValue(@low + offset)
        end
    end
    

    def rectangle(x1, y1, x2, y2, tint)
        @border = true
        @drawBorder = true
        @left = x1
        @top = y1
        @right = x2
        @bottom = y2
        @color = tint
    end
    

    def beginFrame()
        @drawBorder = false
    end
    

    def paintMeter(graphics, x, y)
        filled = (@high > @low ? ((((((@width).to_f * (@value - @low) / (@high - @low)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0)
        length = ((((@width * @trackHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if length != @pixels.length || filled != @filledWidth || @lineColor != @color
            if @pixels.length != length
                @pixels = (Array.new(length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            @lineColor = @color
            @filledWidth = filled
            paint = (0xff000000 - 0x100000000) | @color
            column = 0
            while column < @width
                @pixels[column] = (column < filled ? paint : 0x609ba9b8)
                column += 1
            end
            offset = @width
            while offset < length
                ::Java::Lang::System.arraycopy(@pixels, 0, @pixels, offset, @width)
                offset = ((((offset + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        graphics.drawRGB(@pixels, 0, @width, x, (@topAligned ? y : ((((y - (@trackHeight).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), @width, @trackHeight, true)
    end
    

    def edge(graphics, x, y, width, height)
        left = (x).java_max(graphics.getClipX())
        top = (y).java_max(graphics.getClipY())
        right = (((((x + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(graphics.getClipX() + graphics.getClipWidth())
        bottom = (((((y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(graphics.getClipY() + graphics.getClipHeight())
        if left >= right || top >= bottom
            return
        end
        length = (((((right - left) * (bottom - top)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if length > @pixels.length || @lineColor != @color
            @pixels = (Array.new(length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            @lineColor = @color
            Arrays.fill(@pixels, (0xff000000 - 0x100000000) | @color)
        end
        graphics.drawRGB(@pixels, 0, ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), true)
    end
    

    def paint(graphics, x, y)
        if @border
            if @drawBorder
                width = ((((@right - @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                height = ((((@bottom - @top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.edge(graphics, ((((x + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, @thickness)
                self.edge(graphics, ((((x + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bottom - @thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, @thickness)
                self.edge(graphics, ((((x + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @thickness, height)
                self.edge(graphics, ((((x + @right - @thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @thickness, height)
            end
            return
        end
        if @readOnly && !(@checkbox) && (@topAligned || @trackHeight >= @size)
            self.paintMeter(graphics, x, y)
            return
        end
        radius = (@size).java_div(2)
        width = (@checkbox ? @size : ((((@width + @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if width <= 0 || @size <= 0
            return
        end
        if @pixels.length != ((((width * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @pixels = (Array.new(((((width * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        thumb = ((((radius + ((@high > @low ? ((((((@width).to_f * (@value - @low) / (@high - @low)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        ink = (0xff000000 - 0x100000000) | @color
        row = 0
        while row < @size
            column = 0
            while column < width
                pixel = 0
                if @checkbox
                    edge = row < 2 || column < 2 || row >= ((((@size - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || column >= ((((@size - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    tick = (((((row + (((((column - (@size).java_div(3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs - (((((@size * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(3)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs <= 1 && column >= (@size).java_div(6) && column < (((((@size * 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(6)
                    pixel = (edge || (@checked && !(tick)) ? ink : (0xffffffff - 0x100000000))
                else
                    dx = ((((column - thumb) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    dy = ((((row - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if ((((dx * dx + dy * dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= ((((radius * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        pixel = ink
                    elsif column >= radius && column < ((((width - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && row >= ((((radius - (@trackHeight).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && row < ((((radius - (@trackHeight).java_div(2) + @trackHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        pixel = (column < thumb ? ink : (0xff9ba9b8 - 0x100000000))
                    end
                end
                @pixels[row * width + column] = pixel
                column += 1
            end
            row += 1
        end
        graphics.drawRGB(@pixels, 0, width, (@checkbox ? x : ((((x - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (@checkbox ? y : ((((y - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), width, @size, true)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDViewControl.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDViewControl.java_static_fields
            return GDViewControl.const_get(name, false) if GDViewControl.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false)
require "java/lang/System"

begin
    GDViewControl.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

