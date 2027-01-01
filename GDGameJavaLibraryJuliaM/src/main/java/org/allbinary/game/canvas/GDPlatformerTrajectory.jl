# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
mutable struct GDPlatformerTrajectory <: JObject
    GDPlatformerTrajectory() = new()
end


function initFieldsGDPlatformerTrajectory(this::GDPlatformerTrajectory)
    nothing
end


function initGDPlatformerTrajectory(this::GDPlatformerTrajectory)
        initFieldsGDPlatformerTrajectory(this)
        nothing
        nothing
end

function newGDPlatformerTrajectory()
    initializeJavaClass(GDPlatformerTrajectory)
    this = GDPlatformerTrajectory()
    initGDPlatformerTrajectory(this)
    this
end


function jumpY(::Type{GDPlatformerTrajectory}, time, sustain, speed, gravity, maxFall)
        time = jAs(Float64, time)
        sustain = jAs(Float64, sustain)
        speed = jAs(Float64, speed)
        gravity = jAs(Float64, gravity)
        maxFall = jAs(Float64, maxFall)
        if gravity <= 0.0
            return -speed * time
        end
        local fallTime::Float64 = Base.min(time, jDivide(maxFall, gravity))
        local falling::Float64 = jDivide(gravity * fallTime * fallTime, 2.0) + maxFall * (time - fallTime)
        local held::Float64 = Base.min(time, sustain)
        local decay::Float64 = Base.min(time - held, jDivide(speed, gravity))
        return falling - speed * (held + decay) + jDivide(gravity * decay * decay, 2.0)
end


function peakTime(::Type{GDPlatformerTrajectory}, sustain, speed, gravity, maxFall)
        sustain = jAs(Float64, sustain)
        speed = jAs(Float64, speed)
        gravity = jAs(Float64, gravity)
        maxFall = jAs(Float64, maxFall)
        if gravity <= 0.0
            return 0.0
        end
        if speed <= Base.min(maxFall, gravity * sustain)
            return jDivide(speed, gravity)
        end
        local peak::Float64 = jDivide((sustain + jDivide(speed, gravity)), 2.0)
        if peak <= jDivide(maxFall, gravity)
            return peak
        end
        return sustain + jDivide((speed - maxFall), gravity)
end


function speedForHeight(::Type{GDPlatformerTrajectory}, height, sustain, gravity, maxFall)
        height = jAs(Float64, height)
        sustain = jAs(Float64, sustain)
        gravity = jAs(Float64, gravity)
        maxFall = jAs(Float64, maxFall)
        if gravity <= 0.0
            return 0.0
        end
        local energy::Float64 = jMul(jMul((2 % Int32), Base.abs(height)), gravity)
        local heldSpeed::Float64 = jMath_sqrt(energy)
        local change::Float64 = gravity * sustain
        if heldSpeed <= Base.min(change, maxFall)
            return heldSpeed
        end
        local common::Float64 = jMath_sqrt(2.0 * (change * change + energy))
        if common <= 2.0 * maxFall
            return common - change
        end
        return maxFall - change + jMath_sqrt(Base.max((0 % Int32), change * change + energy - maxFall * maxFall))
end


function crossingTime(::Type{GDPlatformerTrajectory}, y, descending, sustain, speed, gravity, maxFall)
        y = jAs(Float64, y)
        sustain = jAs(Float64, sustain)
        speed = jAs(Float64, speed)
        gravity = jAs(Float64, gravity)
        maxFall = jAs(Float64, maxFall)
        if gravity <= 0.0 || maxFall <= 0.0
            return 0.0
        end
        local peak::Float64 = AllBinary.peakTime(GDPlatformerTrajectory, sustain, speed, gravity, maxFall)
        if y <= AllBinary.jumpY(GDPlatformerTrajectory, peak, sustain, speed, gravity, maxFall)
            return peak
        end
        if !descending && y >= 0.0
            return 0.0
        end
        local left::Float64 = (descending ? peak : 0.0)
        local right::Float64 = (descending ? Base.max(sustain + jDivide(speed, gravity), jDivide(maxFall, gravity)) : peak)
        if descending
            local terminalY::Float64 = AllBinary.jumpY(GDPlatformerTrajectory, right, sustain, speed, gravity, maxFall)
            if y >= terminalY
                return right + jDivide((y - terminalY), maxFall)
            end
        end
        let
            local i::Int32 = (0 % Int32)
            while i < (48 % Int32)
            local middle::Float64 = jDivide((left + right), 2.0)
            if (AllBinary.jumpY(GDPlatformerTrajectory, middle, sustain, speed, gravity, maxFall) < y) == descending
                left = middle
            else
                right = middle
            end
                i += Int32(1)
            end
        end
        return jDivide((left + right), 2.0)
end

