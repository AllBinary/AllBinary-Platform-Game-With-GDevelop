# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.util.BasicArrayList

# Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
mutable struct GDEventForces <: JObject
    motions_pGDEventForces::Any
    GDEventForces() = new(nothing)
end


function initFieldsGDEventForces(this::GDEventForces)
    this.motions_pGDEventForces = AllBinary.newWeakHashMap()
    nothing
end

function initGDEventForces(this::GDEventForces)
    initFieldsGDEventForces(this)
end

function newGDEventForces()
    this = GDEventForces()
    initGDEventForces(this)
    this
end


function setVelocity(this::GDEventForces, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local motion = AllBinary.newMotion()
        motion.vx = x
        motion.vy = y
        AllBinary.put(this.motions_pGDEventForces, layer.gdObject, motion)
        nothing
end


function add(this::GDEventForces, layer::jOverloadType(:GDGameLayer), degrees, speed)
        degrees = jAs(Float64, degrees)
        speed = jAs(Float64, speed)
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            AllBinary.put(this.motions_pGDEventForces, layer.gdObject, AllBinary.newMotion())
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        motion.vx = jCompound(jAdd, motion.vx, jMath_cos(jMath_toRadians(degrees)) * speed)
        motion.vy = jCompound(jAdd, motion.vy, jMath_sin(jMath_toRadians(degrees)) * speed)
        nothing
end


function speed(this::GDEventForces, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            return 0.0
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        return jMath_hypot(motion.vx, motion.vy)
end


function angle(this::GDEventForces, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            return jAs(Float64, AllBinary.ForceAngle(layer.gdObject))
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        return (360.0 + jMath_toDegrees(jMath_atan2(motion.vy, motion.vx))) % 360.0
end


function reflectNormal(this::GDEventForces, layer::jOverloadType(:GDGameLayer), nx, ny)
        nx = jAs(Float64, nx)
        ny = jAs(Float64, ny)
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            return
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        local dot::Float64 = jAdd(jMul(motion.vx, nx), jMul(motion.vy, ny))
        if dot >= 0.0
            return
        end
        motion.vx = jCompound(jSub, motion.vx, 2.0 * dot * nx)
        motion.vy = jCompound(jSub, motion.vy, 2.0 * dot * ny)
        motion.xFraction = (0 % Int32)
        motion.yFraction = (0 % Int32)
        nothing
end


function reflect(this::GDEventForces, layer::jOverloadType(:GDGameLayer), horizontal, sign)
        sign = jAs(Int32, sign)
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            return
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        if horizontal
            motion.vx = jMul(sign, Base.abs(motion.vx))
            motion.xFraction = (0 % Int32)
        else
            motion.vy = jMul(sign, Base.abs(motion.vy))
            motion.yFraction = (0 % Int32)
        end
        nothing
end


function stop(this::GDEventForces, layer::jOverloadType(:GDGameLayer))
        AllBinary.remove(this.motions_pGDEventForces, layer.gdObject)
        AllBinary.StopForce(layer)
        nothing
end


function impulse(this::GDEventForces, layer::jOverloadType(:GDGameLayer), degrees, speed, elapsed)
        degrees = jAs(Float64, degrees)
        speed = jAs(Float64, speed)
        elapsed = jAs(Int64, elapsed)
        if elapsed <= Int64(0) || AllBinary.isDestroyed(layer)
            return
        end
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            AllBinary.put(this.motions_pGDEventForces, layer.gdObject, AllBinary.newMotion())
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        local distance::Float64 = jDivide(speed * Float64(elapsed), 1000.0)
        AllBinary.advance(this, layer, motion, jMath_cos(jMath_toRadians(degrees)) * distance, jMath_sin(jMath_toRadians(degrees)) * distance, elapsed)
        nothing
end


function component(this::GDEventForces, layer::jOverloadType(:GDGameLayer), horizontal, frame)
        frame = jAs(Int64, frame)
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        if motion === nothing
            return 0.0
        end
        local base::Float64 = (horizontal ? jConditionalAs(motion.vx, jConditionalType(jFieldType(motion, :vx), jFieldType(motion, :vy))) : jConditionalAs(motion.vy, jConditionalType(jFieldType(motion, :vx), jFieldType(motion, :vy))))
        if motion.impulseFrame != frame
            return base
        end
        return jAs(Float64, jAdd(base, ((horizontal ? jConditionalAs(motion.frameX, jConditionalType(jFieldType(motion, :frameX), jFieldType(motion, :frameY))) : jConditionalAs(motion.frameY, jConditionalType(jFieldType(motion, :frameX), jFieldType(motion, :frameY)))))))
end


function impulseXY(this::GDEventForces, layer::jOverloadType(:GDGameLayer), vx, vy, elapsed)
        vx = jAs(Float64, vx)
        vy = jAs(Float64, vy)
        elapsed = jAs(Int64, elapsed)
        AllBinary.moveBy(this, layer, jDivide(vx * Float64(elapsed), 1000.0), jDivide(vy * Float64(elapsed), 1000.0), elapsed)
        nothing
end


function impulseXY(this::GDEventForces, layer::jOverloadType(:GDGameLayer), vx, vy, elapsed, frame)
        vx = jAs(Float64, vx)
        vy = jAs(Float64, vy)
        elapsed = jAs(Int64, elapsed)
        frame = jAs(Int64, frame)
        AllBinary.impulseXY(this, layer, vx, vy, elapsed)
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        if motion.impulseFrame != frame
            motion.frameX = (0 % Int32)
            motion.frameY = (0 % Int32)
            motion.impulseFrame = frame
        end
        motion.frameX = jCompound(jAdd, motion.frameX, vx)
        motion.frameY = jCompound(jAdd, motion.frameY, vy)
        nothing
end


function moveBy(this::GDEventForces, layer::jOverloadType(:GDGameLayer), dx, dy, elapsed)
        dx = jAs(Float64, dx)
        dy = jAs(Float64, dy)
        elapsed = jAs(Int64, elapsed)
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            AllBinary.put(this.motions_pGDEventForces, layer.gdObject, AllBinary.newMotion())
        end
        AllBinary.advance(this, layer, AllBinary.get(this.motions_pGDEventForces, layer.gdObject), dx, dy, elapsed)
        nothing
end


function rotate(this::GDEventForces, layer::jOverloadType(:GDGameLayer), degrees)
        degrees = jAs(Float64, degrees)
        if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject)
            AllBinary.put(this.motions_pGDEventForces, layer.gdObject, AllBinary.newMotion())
        end
        local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
        motion.angleFraction = jCompound(jAdd, motion.angleFraction, degrees)
        local turn::Int32 = jNarrow(Int32, jMath_round(motion.angleFraction))
        motion.angleFraction = jCompound(jSub, motion.angleFraction, turn)
        if turn != (0 % Int32)
            AllBinary.setAngle(layer.gdObject, jNarrow(Int16, (jAdd(AllBinary.Angle(layer.gdObject), turn))), layer)
        end
        nothing
end


function advance(this::GDEventForces, layer::jOverloadType(:GDGameLayer), motion::jOverloadType(:Motion), x, y, elapsed)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        elapsed = jAs(Int64, elapsed)
        motion.xFraction = jCompound(jAdd, motion.xFraction, x)
        motion.yFraction = jCompound(jAdd, motion.yFraction, y)
        local dx::Int32 = jNarrow(Int32, jMath_round(motion.xFraction))
        local dy::Int32 = jNarrow(Int32, jMath_round(motion.yFraction))
        motion.xFraction = jCompound(jSub, motion.xFraction, dx)
        motion.yFraction = jCompound(jSub, motion.yFraction, dy)
        AllBinary.setPosition(layer, jAdd(AllBinary.getXP(layer), dx), jAdd(AllBinary.getYP(layer), dy), AllBinary.getZP(layer))
        AllBinary.updateGDObject(layer, elapsed)
        nothing
end


function step(this::GDEventForces, layers::jOverloadType(:BasicArrayList), elapsed)
        elapsed = jAs(Int64, elapsed)
        if elapsed <= Int64(0)
            return
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if !AllBinary.containsKey(this.motions_pGDEventForces, layer.gdObject) || AllBinary.isDestroyed(layer)
                @goto jNext1
            end
            local motion = AllBinary.get(this.motions_pGDEventForces, layer.gdObject)
            AllBinary.advance(this, layer, motion, jDivide(jMul(motion.vx, elapsed), 1000.0), jDivide(jMul(motion.vy, elapsed), 1000.0), elapsed)
                @label jNext1
                i += Int32(1)
            end
        end
        nothing
end


function reset(this::GDEventForces)
        AllBinary.clear(this.motions_pGDEventForces)
        nothing
end

mutable struct Motion <: JObject
    vx::Float64
    vy::Float64
    xFraction::Float64
    yFraction::Float64
    angleFraction::Float64
    impulseFrame::Int64
    frameX::Float64
    frameY::Float64
    Motion() = new(0.0, 0.0, 0.0, 0.0, 0.0, Int64(0), 0.0, 0.0)
end


function initFieldsMotion(this::Motion)
        
        
        
        
        
        this.impulseFrame = jNarrow(Int64, -(1 % Int32))
        
        
    nothing
end

function initMotion(this::Motion)
    initFieldsMotion(this)
end

function newMotion()
    this = Motion()
    initMotion(this)
    this
end

