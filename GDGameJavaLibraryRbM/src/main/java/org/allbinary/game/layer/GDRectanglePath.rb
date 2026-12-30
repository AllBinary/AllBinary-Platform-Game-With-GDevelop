# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Clockwise phase follows the four edge durations, with a movable origin. 
class GDRectanglePath
    attr_accessor :left, :right, :top, :bottom, :horizontal, :vertical, :progress, :easing, :previousX, :previousY, :clockwise

    def jfields_org_allbinary_game_layer_GDRectanglePath
        @left = 0.0 unless instance_variable_defined?(:@left)
        @right = 0.0 unless instance_variable_defined?(:@right)
        @top = 0.0 unless instance_variable_defined?(:@top)
        @bottom = 0.0 unless instance_variable_defined?(:@bottom)
        @horizontal = 0.0 unless instance_variable_defined?(:@horizontal)
        @vertical = 0.0 unless instance_variable_defined?(:@vertical)
        @progress = 0.0 unless instance_variable_defined?(:@progress)
        @easing = ""
        @previousX = 0 unless instance_variable_defined?(:@previousX)
        @previousY = 0 unless instance_variable_defined?(:@previousY)
        @clockwise = false unless instance_variable_defined?(:@clockwise)
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDRectanglePath_0(*args)
        when 8 then jnew_org_allbinary_game_layer_GDRectanglePath_8(*args)
        else raise ArgumentError, "No constructor of GDRectanglePath takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDRectanglePath_0()
        jfields_org_allbinary_game_layer_GDRectanglePath
    end
    

    def jnew_org_allbinary_game_layer_GDRectanglePath_8(layer, width, height, horizontal, vertical, clockwise, corner, easing)
        width = width.to_f
        height = height.to_f
        horizontal = horizontal.to_f
        vertical = vertical.to_f
        jfields_org_allbinary_game_layer_GDRectanglePath
        @previousX = layer.getXP()
        @previousY = layer.getYP()
        @left = (@previousX).to_f - ((corner.include?("right") ? width : 0))
        @top = (@previousY).to_f - ((corner.start_with?("Bottom") ? height : 0))
        @right = @left + width
        @bottom = @top + height
        @horizontal = (0.001).java_max(horizontal)
        @vertical = (0.001).java_max(vertical)
        @clockwise = clockwise
        @easing = easing
        self.corner(corner)
    end
    

    def duration()
        return 2.0 * (@horizontal + @vertical)
    end
    

    def nearestCorner(x, y)
        x = x.to_f
        y = y.to_f
        rightSide = (@right - x).abs < (@left - x).abs
        bottomSide = (@bottom - y).abs < (@top - y).abs
        if bottomSide
            self.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"))
        else
            self.corner((rightSide ? "Top-right corner" : "Top-left corner"))
        end
    end
    

    def corner(corner)
        case corner
        when "Top-right corner"
                @progress = @horizontal / self.duration()
                
        when "Bottom-right corner"
                @progress = 0.5
                
        when "Bottom-left corner"
                @progress = 0.5 + @horizontal / self.duration()
                
        else
                @progress = 0.0
        end
    end
    

    def edge()
        t = @progress * self.duration()
        if t < @horizontal
            return 0
        end
        if t < @horizontal + @vertical
            return 1
        end
        if t < 2.0 * @horizontal + @vertical
            return 2
        end
        return 3
    end
    

    def matches(condition)
        edge = self.edge()
        moving = ((((((edge + ((@clockwise ? 0 : 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).remainder(4)
        case condition
        when "IsMovingClockwise"
                return @clockwise
        when "IsMovingRight"
                return moving == 0
        when "IsMovingDown"
                return moving == 1
        when "IsMovingLeft"
                return moving == 2
        when "IsMovingUp"
                return moving == 3
        when "IsOnTop"
                return edge == 0
        when "IsOnRight"
                return edge == 1
        when "IsOnBottom"
                return edge == 2
        when "IsOnLeft"
                return edge == 3
        else
                raise ::Java::Lang::IllegalArgumentException.new(condition)
        end
    end
    

    def value(property)
        case property
        when "HorizontalEdgeDuration"
                return @horizontal
        when "VerticalEdgeDuration"
                return @vertical
        when "Left"
                return @left
        when "Right"
                return @right
        when "Top"
                return @top
        when "Bottom"
                return @bottom
        when "Width"
                return @right - @left
        when "Height"
                return @bottom - @top
        when "LoopDuration"
                return self.duration()
        when "CurrentTime"
                return @progress * self.duration()
        else
                raise ::Java::Lang::IllegalArgumentException.new(property)
        end
    end
    

    def toggle()
        @clockwise = !(@clockwise)
    end
    

    def set(property, value)
        value = value.to_f
        case property
        when "SetLeft"
                @left = value
                
        when "SetRight"
                @right = value
                
        when "SetTop"
                @top = value
                
        when "SetBottom"
                @bottom = value
                
        when "SetHorizontalEdgeDuration"
                @horizontal = (0.001).java_max(value)
                
        when "SetVerticalEdgeDuration"
                @vertical = (0.001).java_max(value)
                
        else
                raise ::Java::Lang::IllegalArgumentException.new(property)
        end
    end
    

    def ease(t)
        t = t.to_f
        if ("easeInOutSine" == @easing)
            return (1.0 - Math.cos(Math::PI * t)) * 0.5
        end
        if ("easeInOutBack" == @easing)
            s = 1.70158 * 1.525
            x = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0)
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0)
        end
        if ("easeInOutQuad" == @easing)
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        end
        return t
    end
    

    # throws Exception
    def step(layer, millis)
        if (self).equal?(GDRectanglePath::EMPTY)
            return
        end
        dx = layer.getXP() - @previousX
        dy = layer.getYP() - @previousY
        @left += (dx).to_f
        @right += (dx).to_f
        @top += (dy).to_f
        @bottom += (dy).to_f
        time = self.duration() * @progress
        edge = self.edge()
        x = @left
        y = @top
        width = @right - @left
        height = @bottom - @top
        case edge
        when 0
                x += width * self.ease(time / @horizontal)
                
        when 1
                x = @right
                y += height * self.ease((time - @horizontal) / @vertical)
                
        when 2
                y = @bottom
                x = @right - width * self.ease((time - @horizontal - @vertical) / @horizontal)
                
        when 3
                y = @bottom - height * self.ease((time - 2.0 * @horizontal - @vertical) / @vertical)
                
        else
                raise ::Java::Lang::IllegalStateException.new()
        end
        @previousX = (((((x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @previousY = (((((y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        layer.gdObject.setX(@previousX)
        layer.gdObject.setY(@previousY)
        layer.updatePosition()
        @progress += (((jw = (((@clockwise ? 1 : -1)) * millis)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).to_f / (1000.0 * self.duration())
        @progress -= (@progress).floor
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDRectanglePath.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDRectanglePath.java_static_fields
            return GDRectanglePath.const_get(name, false) if GDRectanglePath.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)

begin
    GDRectanglePath.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

