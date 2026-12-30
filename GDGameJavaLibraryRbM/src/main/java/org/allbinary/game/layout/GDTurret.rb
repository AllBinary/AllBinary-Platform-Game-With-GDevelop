# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layout

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layout

# Per-instance aiming and post-event movement from the Turret behavior. 
class GDTurret
    attr_accessor :name, :minimum, :maximum, :speedMax, :acceleration, :deceleration, :rotate, :origin, :angle, :speed, :clockwise, :counterClockwise, :moved

    def jfields_org_allbinary_game_layout_GDTurret
        @name = nil unless instance_variable_defined?(:@name)
        @minimum = 0.0 unless instance_variable_defined?(:@minimum)
        @maximum = 0.0 unless instance_variable_defined?(:@maximum)
        @speedMax = 0.0 unless instance_variable_defined?(:@speedMax)
        @acceleration = 0.0 unless instance_variable_defined?(:@acceleration)
        @deceleration = 0.0 unless instance_variable_defined?(:@deceleration)
        @rotate = false unless instance_variable_defined?(:@rotate)
        @origin = 0.0 unless instance_variable_defined?(:@origin)
        @angle = 0.0 unless instance_variable_defined?(:@angle)
        @speed = 0.0 unless instance_variable_defined?(:@speed)
        @clockwise = false unless instance_variable_defined?(:@clockwise)
        @counterClockwise = false unless instance_variable_defined?(:@counterClockwise)
        @moved = false unless instance_variable_defined?(:@moved)
    end
    

    def initialize(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        minimum = minimum.to_f
        maximum = maximum.to_f
        speedMax = speedMax.to_f
        acceleration = acceleration.to_f
        deceleration = deceleration.to_f
        jfields_org_allbinary_game_layout_GDTurret
        @name = name
        @minimum = minimum
        @maximum = maximum
        @speedMax = speedMax
        @acceleration = acceleration
        @deceleration = deceleration
        @rotate = rotate
        @angle = self.limit((minimum + maximum) / 2.0)
        @origin = (minimum + maximum) / 2.0 - 180.0
    end
    

    def self.degrees(value)
        value = value.to_f
        return value - 360.0 * (value / 360.0).floor
    end
    

    def limit(value)
        value = value.to_f
        if @minimum == @maximum
            return GDTurret.degrees(value)
        end
        if @minimum < @maximum
            return (@minimum).java_max((@maximum).java_min(value))
        end
        return value
    end
    

    def target(anyType, x, y)
        x = x.to_f
        y = y.to_f
        direction = ((Math.atan2(y - anyType.Y(), x - anyType.X())) * 180 / Math::PI)
        return @origin + GDTurret.degrees(direction - @origin)
    end
    

    def angle()
        return @angle
    end
    

    def moving()
        return @moved
    end
    

    def moveClockwise()
        @clockwise = true
    end
    

    def moveCounterClockwise()
        @counterClockwise = true
    end
    

    def moveToward(anyType, x, y, margin)
        x = x.to_f
        y = y.to_f
        margin = margin.to_f
        target = self.target(anyType, x, y)
        if @minimum < @maximum
            if @angle > target + margin
                self.moveCounterClockwise()
            end
            if @angle < target - margin
                self.moveClockwise()
            end
        elsif @minimum == @maximum
            if GDTurret.degrees(180.0 + target - @angle) < 180.0 - margin
                self.moveCounterClockwise()
            end
            if GDTurret.degrees(180.0 + @angle - target) < 180.0 - margin
                self.moveClockwise()
            end
        end
    end
    

    def aimToward(layer, x, y)
        x = x.to_f
        y = y.to_f
        self.aim(layer, self.target(layer.gdObject, x, y))
    end
    

    def aim(layer, value)
        value = value.to_f
        @angle = self.limit(value)
        if @rotate
            layer.gdObject.setAngle((((((@angle).java_d2i) + 0x8000) & 0xFFFF) - 0x8000), layer)
        end
    end
    

    def step(layer, elapsedMillis)
        seconds = (elapsedMillis).to_f / 1000.0
        if @clockwise == @counterClockwise
            if @speed > 0.0
                @speed = (0).java_max(@speed - @deceleration * seconds)
            elsif @speed < 0.0
                @speed = (0).java_min(@speed + @deceleration * seconds)
            end
        else
            @speed += ((@clockwise ? @acceleration : -@acceleration)) * seconds
            @speed = (-@speedMax).java_max((@speedMax).java_min(@speed))
        end
        self.aim(layer, @angle + @speed * seconds)
        @moved = @speed != 0.0
        @clockwise = false
        @counterClockwise = false
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false)

end; end; end; end

