# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory
    

    def initialize()
    end
    

    def self.jumpY(time, sustain, speed, gravity, maxFall)
        time = time.to_f
        sustain = sustain.to_f
        speed = speed.to_f
        gravity = gravity.to_f
        maxFall = maxFall.to_f
        if gravity <= 0.0
            return -speed * time
        end
        fallTime = (time).java_min(maxFall / gravity)
        falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime)
        held = (time).java_min(sustain)
        decay = (time - held).java_min(speed / gravity)
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0
    end
    

    def self.peakTime(sustain, speed, gravity, maxFall)
        sustain = sustain.to_f
        speed = speed.to_f
        gravity = gravity.to_f
        maxFall = maxFall.to_f
        if gravity <= 0.0
            return 0.0
        end
        if speed <= (maxFall).java_min(gravity * sustain)
            return speed / gravity
        end
        peak = (sustain + speed / gravity) / 2.0
        if peak <= maxFall / gravity
            return peak
        end
        return sustain + (speed - maxFall) / gravity
    end
    

    def self.speedForHeight(height, sustain, gravity, maxFall)
        height = height.to_f
        sustain = sustain.to_f
        gravity = gravity.to_f
        maxFall = maxFall.to_f
        if gravity <= 0.0
            return 0.0
        end
        energy = 2.0 * (height).abs * gravity
        heldSpeed = Math.sqrt(energy)
        change = gravity * sustain
        if heldSpeed <= (change).java_min(maxFall)
            return heldSpeed
        end
        common = Math.sqrt(2.0 * (change * change + energy))
        if common <= 2.0 * maxFall
            return common - change
        end
        return maxFall - change + Math.sqrt((0).java_max(change * change + energy - maxFall * maxFall))
    end
    

    def self.crossingTime(y, descending, sustain, speed, gravity, maxFall)
        y = y.to_f
        sustain = sustain.to_f
        speed = speed.to_f
        gravity = gravity.to_f
        maxFall = maxFall.to_f
        if gravity <= 0.0 || maxFall <= 0.0
            return 0.0
        end
        peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        if y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)
            return peak
        end
        if !(descending) && y >= 0.0
            return 0.0
        end
        left = (descending ? peak : 0)
        right = (descending ? (sustain + speed / gravity).java_max(maxFall / gravity) : peak)
        if descending
            terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
            if y >= terminalY
                return right + (y - terminalY) / maxFall
            end
        end
        i = 0
        while i < 48
            middle = (left + right) / 2.0
            if (GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending
                left = middle
            else
                right = middle
            end
            i += 1
        end
        return (left + right) / 2.0
    end
end

end; end; end; end

