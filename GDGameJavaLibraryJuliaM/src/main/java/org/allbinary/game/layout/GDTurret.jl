# Generated Code Do Not Modify
# package org.allbinary.game.layout
# java-import org.allbinary.game.layer.GDGameLayer

# Per-instance aiming and post-event movement from the Turret behavior. 
mutable struct GDTurret <: JObject
    name::Any
    minimum_pGDTurret::Float64
    maximum_pGDTurret::Float64
    speedMax_pGDTurret::Float64
    acceleration_pGDTurret::Float64
    deceleration_pGDTurret::Float64
    rotate_pGDTurret::Bool
    origin_pGDTurret::Float64
    angle_pGDTurret::Float64
    speed_pGDTurret::Float64
    clockwise_pGDTurret::Bool
    counterClockwise_pGDTurret::Bool
    moved_pGDTurret::Bool
    GDTurret() = new(nothing, 0.0, 0.0, 0.0, 0.0, 0.0, false, 0.0, 0.0, 0.0, false, false, false)
end


function initFieldsGDTurret(this::GDTurret)
    
    
    
    
    
    
    
    
    
    
    
    
    
    nothing
end


function initGDTurret(this::GDTurret, name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
        minimum = jAs(Float64, minimum)
        maximum = jAs(Float64, maximum)
        speedMax = jAs(Float64, speedMax)
        acceleration = jAs(Float64, acceleration)
        deceleration = jAs(Float64, deceleration)
        initFieldsGDTurret(this)
        this.name = name
        this.minimum_pGDTurret = minimum
        this.maximum_pGDTurret = maximum
        this.speedMax_pGDTurret = speedMax
        this.acceleration_pGDTurret = acceleration
        this.deceleration_pGDTurret = deceleration
        this.rotate_pGDTurret = rotate
        this.angle_pGDTurret = AllBinary.limit(this, jDivide((minimum + maximum), 2.0))
        this.origin_pGDTurret = jDivide((minimum + maximum), 2.0) - 180.0
        nothing
end

function newGDTurret(name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
    initializeJavaClass(GDTurret)
    this = GDTurret()
    initGDTurret(this, name, minimum, maximum, speedMax, acceleration, deceleration, rotate)
    this
end


function degrees(::Type{GDTurret}, value)
        value = jAs(Float64, value)
        return value - 360.0 * jMath_floor(jDivide(value, 360.0))
end


function limit(this::GDTurret, value)
        value = jAs(Float64, value)
        if this.minimum_pGDTurret == this.maximum_pGDTurret
            return jAs(Float64, AllBinary.degrees(GDTurret, value))
        end
        if this.minimum_pGDTurret < this.maximum_pGDTurret
            return jAs(Float64, Base.max(this.minimum_pGDTurret, Base.min(this.maximum_pGDTurret, value)))
        end
        return value
end


function target(this::GDTurret, anyType::jOverloadType(:GDObject), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local direction::Float64 = jMath_toDegrees(jMath_atan2(jSub(y, AllBinary.Y(anyType)), jSub(x, AllBinary.X(anyType))))
        return jAs(Float64, jAdd(this.origin_pGDTurret, AllBinary.degrees(GDTurret, direction - this.origin_pGDTurret)))
end


function angle(this::GDTurret)
        return this.angle_pGDTurret
end


function moving(this::GDTurret)
        return this.moved_pGDTurret
end


function moveClockwise(this::GDTurret)
        this.clockwise_pGDTurret = true
        nothing
end


function moveCounterClockwise(this::GDTurret)
        this.counterClockwise_pGDTurret = true
        nothing
end


function moveToward(this::GDTurret, anyType::jOverloadType(:GDObject), x, y, margin)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        margin = jAs(Float64, margin)
        local target::Float64 = AllBinary.target(this, anyType, x, y)
        if this.minimum_pGDTurret < this.maximum_pGDTurret
            if this.angle_pGDTurret > target + margin
                AllBinary.moveCounterClockwise(this)
            end
            if this.angle_pGDTurret < target - margin
                AllBinary.moveClockwise(this)
            end
        elseif this.minimum_pGDTurret == this.maximum_pGDTurret
            if AllBinary.degrees(GDTurret, 180.0 + target - this.angle_pGDTurret) < 180.0 - margin
                AllBinary.moveCounterClockwise(this)
            end
            if AllBinary.degrees(GDTurret, 180.0 + this.angle_pGDTurret - target) < 180.0 - margin
                AllBinary.moveClockwise(this)
            end
        end
        nothing
end


function aimToward(this::GDTurret, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        AllBinary.aim(this, layer, AllBinary.target(this, layer.gdObject, x, y))
        nothing
end


function aim(this::GDTurret, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        this.angle_pGDTurret = AllBinary.limit(this, value)
        if this.rotate_pGDTurret
            AllBinary.setAngle(layer.gdObject, (jToInt32(this.angle_pGDTurret) % Int16), layer)
        end
        nothing
end


function step(this::GDTurret, layer::jOverloadType(:GDGameLayer), elapsedMillis)
        elapsedMillis = jAs(Int64, elapsedMillis)
        local seconds::Float64 = jDivide(Float64(elapsedMillis), 1000.0)
        if this.clockwise_pGDTurret == this.counterClockwise_pGDTurret
            if this.speed_pGDTurret > 0.0
                this.speed_pGDTurret = Base.max((0 % Int32), this.speed_pGDTurret - this.deceleration_pGDTurret * seconds)
            elseif this.speed_pGDTurret < 0.0
                this.speed_pGDTurret = Base.min((0 % Int32), this.speed_pGDTurret + this.deceleration_pGDTurret * seconds)
            end
        else
            this.speed_pGDTurret += ((this.clockwise_pGDTurret ? this.acceleration_pGDTurret : -this.acceleration_pGDTurret)) * seconds
            this.speed_pGDTurret = Base.max(-this.speedMax_pGDTurret, Base.min(this.speedMax_pGDTurret, this.speed_pGDTurret))
        end
        AllBinary.aim(this, layer, this.angle_pGDTurret + this.speed_pGDTurret * seconds)
        this.moved_pGDTurret = this.speed_pGDTurret != 0.0
        this.clockwise_pGDTurret = false
        this.counterClockwise_pGDTurret = false
        nothing
end

