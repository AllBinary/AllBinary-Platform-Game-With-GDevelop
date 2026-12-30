# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
class GDStrokeSurface
    attr_accessor :stride, :rows, :pixels, :left, :top, :right, :bottom, :color

    def jfields_org_allbinary_game_layer_GDStrokeSurface
        @stride = 0 unless instance_variable_defined?(:@stride)
        @rows = 0 unless instance_variable_defined?(:@rows)
        @pixels = nil unless instance_variable_defined?(:@pixels)
        @left = 0 unless instance_variable_defined?(:@left)
        @top = 0 unless instance_variable_defined?(:@top)
        @right = 0 unless instance_variable_defined?(:@right)
        @bottom = 0 unless instance_variable_defined?(:@bottom)
        @color = (0xff000000 - 0x100000000)
    end
    

    def initialize(width, height)
        jfields_org_allbinary_game_layer_GDStrokeSurface
        @stride = width
        @rows = height
        @pixels = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @left = width
        @top = height
    end
    

    def width()
        return [0, ((((@right - @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
    end
    

    def height()
        return [0, ((((@bottom - @top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
    end
    

    def left()
        return @left
    end
    

    def top()
        return @top
    end
    

    def setColor(rgb)
        if !(self).equal?(GDStrokeSurface::EMPTY)
            @color = (0xff000000 - 0x100000000) | rgb
        end
    end
    

    def clear()
        if self.width() == 0
            return
        end
        y = @top
        while y < @bottom
            Arrays.fill(@pixels, ((((y * @stride + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y * @stride + @right) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            y += 1
        end
        @left = @stride
        @right = 0
        @top = @rows
        @bottom = 0
    end
    

    def stroke(x1, y1, x2, y2, diameter)
        x1 = x1.to_f
        y1 = y1.to_f
        x2 = x2.to_f
        y2 = y2.to_f
        diameter = diameter.to_f
        if diameter <= 0.0 || (self).equal?(GDStrokeSurface::EMPTY)
            return
        end
        radius = (0.5).java_max(diameter / 2.0)
        minX = [0, (((x1).java_min(x2) - radius).floor).java_d2i].max
        minY = [0, (((y1).java_min(y2) - radius).floor).java_d2i].max
        maxX = [((((@stride - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((x1).java_max(x2) + radius).ceil).java_d2i].min
        maxY = [((((@rows - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((y1).java_max(y2) + radius).ceil).java_d2i].min
        dx = x2 - x1
        dy = y2 - y1
        squared = dx * dx + dy * dy
        y = minY
        while y <= maxY
            x = minX
            while x <= maxX
                t = (squared == 0.0 ? 0 : (0).java_max((1).java_min((((x).to_f - x1) * dx + ((y).to_f - y1) * dy) / squared)))
                rx = (x).to_f - x1 - t * dx
                ry = (y).to_f - y1 - t * dy
                if rx * rx + ry * ry <= radius * radius
                    @pixels[y * @stride + x] = @color
                    @left = [@left, x].min
                    @top = [@top, y].min
                    @right = [@right, ((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                    @bottom = [@bottom, ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                end
                x = ((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            y = ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def pixel(x, y)
        if x < @left || x >= @right || y < @top || y >= @bottom
            return 0
        end
        return @pixels[y * @stride + x]
    end
    

    def snapshot()
        if self.width() == 0
            return GDStrokeSurface::EMPTY
        end
        image = GDStrokeSurface.new(self.width(), self.height())
        image.left = 0
        image.top = 0
        image.right = image.stride
        image.bottom = image.rows
        row = 0
        while row < image.rows
            ::Java::Lang::System.arraycopy(@pixels, (((((row + @top) * @stride + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), image.pixels, ((((row * image.stride) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), image.stride)
            row += 1
        end
        return image
    end
    

    def paint(graphics, x, y)
        if self.width() > 0 && self.height() > 0
            graphics.drawRGB(@pixels, ((((@top * @stride + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @stride, ((((x + @left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width(), self.height(), true)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDStrokeSurface.new(0, 0))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDStrokeSurface.java_static_fields
            return GDStrokeSurface.const_get(name, false) if GDStrokeSurface.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
require "java/lang/System"

begin
    GDStrokeSurface.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

