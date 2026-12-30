# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Canvas

# A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath
    attr_accessor :width, :height, :minimumLength, :x, :y, :count, :frame, :length, :start, :vertex, :done, :drawing, :hitX, :hitY

    def jfields_org_allbinary_game_canvas_GDFieldPath
        @width = 0.0 unless instance_variable_defined?(:@width)
        @height = 0.0 unless instance_variable_defined?(:@height)
        @minimumLength = 0.0 unless instance_variable_defined?(:@minimumLength)
        @x = (Array.new(32, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        @y = (Array.new(32, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        @count = 0 unless instance_variable_defined?(:@count)
        @frame = -1
        @length = 0.0 unless instance_variable_defined?(:@length)
        @start = false unless instance_variable_defined?(:@start)
        @vertex = false unless instance_variable_defined?(:@vertex)
        @done = false unless instance_variable_defined?(:@done)
        @drawing = false unless instance_variable_defined?(:@drawing)
        @hitX = 0.0 unless instance_variable_defined?(:@hitX)
        @hitY = 0.0 unless instance_variable_defined?(:@hitY)
    end
    

    def initialize(width, height, minimumLength)
        width = width.to_f
        height = height.to_f
        minimumLength = minimumLength.to_f
        jfields_org_allbinary_game_canvas_GDFieldPath
        @width = (1).java_max(width)
        @height = (1).java_max(height)
        @minimumLength = minimumLength
    end
    

    def append(x, y)
        x = x.to_f
        y = y.to_f
        if @count == @x.length
            @x = Arrays.copyOf(@x, ((((@count * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @y = Arrays.copyOf(@y, ((((@count * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
        if @count > 0
            self.length = ((((self.length + Math.hypot(@x[@count - 1] - x, @y[@count - 1] - y)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        @x[@count] = x
        @y[@count] = y
        @count = ((((@count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def reset(down, x, y)
        x = x.to_f
        y = y.to_f
        @start = false
        @vertex = false
        @done = false
        @drawing = down
        @count = 0
        self.length = 0
        if down
            self.append(x, y)
        end
    end
    

    def step(frame, down, x, y)
        x = x.to_f
        y = y.to_f
        if @frame == frame
            return false
        end
        @frame = frame
        @start = false
        @vertex = false
        @done = false
        if !(@drawing) && down
            self.reset(true, x, y)
            @start = true
        elsif @drawing
            last = ((((@count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (x / @width).floor != (@x[last] / @width).floor || (y / @height).floor != (@y[last] / @height).floor
                self.append(x, y)
                @vertex = true
            end
            if !(down)
                @drawing = false
                @done = (self.length).to_f >= @minimumLength
                @vertex = false
            end
        end
        return true
    end
    

    def condition(type)
        if type.end_with?("::PathIsStarted")
            return @start
        end
        if type.end_with?("::VertexIsAdded")
            return @vertex
        end
        if type.end_with?("::PathIsDone")
            return @done
        end
        if type.end_with?("::IsDrawingPath")
            return @drawing
        end
        if type.end_with?("::PathIsLongEnough")
            return (self.length).to_f >= @minimumLength
        end
        if type.end_with?("::HasIntersection")
            return self.crossed()
        end
        return false
    end
    

    def crossed()
        last = ((((@count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if last < 3
            return false
        end
        ax = @x[last - 1]
        ay = @y[last - 1]
        dx = @x[last] - ax
        dy = @y[last] - ay
        i = 1
        while i < ((((last - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            ex = @x[i] - @x[i - 1]
            ey = @y[i] - @y[i - 1]
            divisor = dx * ey - dy * ex
            if divisor == 0.0
                i += 1; next
            end
            ux = @x[i - 1] - ax
            uy = @y[i - 1] - ay
            t = (ux * ey - uy * ex) / divisor
            u = (ux * dy - uy * dx) / divisor
            if t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0
                @hitX = ax + t * dx
                @hitY = ay + t * dy
                return true
            end
            i += 1
        end
        return false
    end
    

    def intersects(field, x, y)
        x = x.to_f
        y = y.to_f
        i = 0
        while i <= @count
            px = (i == @count ? x : @x[i])
            py = (i == @count ? y : @y[i])
            if field.contains(px, py)
                @hitX = px
                @hitY = py
                return true
            end
            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return false
    end
    

    def deposit(field)
        i = 1
        while i < @count
            field.stroke(@x[i - 1], @y[i - 1], @x[i], @y[i], 10, 1.5, false)
            i += 1
        end
    end
    

    def display(layer, x, y)
        x = x.to_f
        y = y.to_f
        if !(layer.primitiveDrawing.is_a?(::Org::Allbinary::Game::Layer::GDPrimitiveDrawing))
            return
        end
        painter = layer.primitiveDrawing
        painter.clearShapes()
        if !(@drawing)
            return
        end
        i = 1
        while i <= @count
            px = (i == @count ? x : @x[i])
            py = (i == @count ? y : @y[i])
            painter.draw(false, (@x[i - 1]).java_d2i - layer.getXP(), (@y[i - 1]).java_d2i - layer.getYP(), (px).java_d2i - layer.getXP(), (py).java_d2i - layer.getYP(), 4)
            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDMarchingField, "org/allbinary/game/layer/GDMarchingField" unless const_defined?(:GDMarchingField, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDPrimitiveDrawing, "org/allbinary/game/layer/GDPrimitiveDrawing" unless const_defined?(:GDPrimitiveDrawing, false); end; end; end; end

end; end; end; end

