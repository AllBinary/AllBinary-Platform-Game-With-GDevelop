# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.IdentityHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Fixed-step ground and air motion on a Tiled polygon profile. 
mutable struct GDHedgehogMotion <: JObject
    bodies_pGDHedgehogMotion::Any
    GDHedgehogMotion() = new(nothing)
end


function initFieldsGDHedgehogMotion(this::GDHedgehogMotion)
    this.bodies_pGDHedgehogMotion = AllBinary.newIdentityHashMap()
    nothing
end

function initGDHedgehogMotion(this::GDHedgehogMotion)
    initFieldsGDHedgehogMotion(this)
end

function newGDHedgehogMotion()
    this = GDHedgehogMotion()
    initGDHedgehogMotion(this)
    this
end


function body(this::GDHedgehogMotion, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.bodies_pGDHedgehogMotion, layer)
            AllBinary.put(this.bodies_pGDHedgehogMotion, layer, AllBinary.newBody(layer))
        end
        return AllBinary.get(this.bodies_pGDHedgehogMotion, layer)
end


function reset(this::GDHedgehogMotion)
        AllBinary.clear(this.bodies_pGDHedgehogMotion)
        nothing
end


function control(this::GDHedgehogMotion, layer::jOverloadType(:GDGameLayer), control)
        local body = AllBinary.body(this, layer)
        if ("Left" == control)
            body.left = true
        elseif ("Right" == control)
            body.right = true
        elseif ("Jump" == control)
            body.jump = true
        end
        nothing
end


function approach(::Type{GDHedgehogMotion}, value, target, change)
        value = jAs(Float64, value)
        target = jAs(Float64, target)
        change = jAs(Float64, change)
        return jAs(Float64, (value < target ? Base.min(target, value + change) : Base.max(target, value - change)))
end


function step(this::GDHedgehogMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), profile::jOverloadType(:Profile), milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor)
        milliseconds = jAs(Int64, milliseconds)
        gravity = jAs(Float64, gravity)
        jump = jAs(Float64, jump)
        maxSpeed = jAs(Float64, maxSpeed)
        fallLimit = jAs(Float64, fallLimit)
        acceleration = jAs(Float64, acceleration)
        airAcceleration = jAs(Float64, airAcceleration)
        friction = jAs(Float64, friction)
        braking = jAs(Float64, braking)
        jumpReducer = jAs(Float64, jumpReducer)
        originToFoot = jAs(Float64, originToFoot)
        sensor = jAs(Float64, sensor)
        local body = AllBinary.body(this, layer)
        local anyType = layer.gdObject
        local foot::Float64 = anyType.height
        if controls
            body.left = jCompound((|), body.left, AllBinary.held(state, "Left"))
            body.right = jCompound((|), body.right, AllBinary.held(state, "Right"))
            body.jump = jCompound((|), body.jump, AllBinary.held(state, "Space"))
        end
        if jMath_round(body.x) != AllBinary.getXP(layer) || jMath_round(body.y) != AllBinary.getYP(layer)
            body.x = AllBinary.getXP(layer)
            body.y = AllBinary.getYP(layer)
            body.grounded = false
        end
        if !body.placed
            body.y = jCompound(jSub, body.y, foot - originToFoot)
            body.placed = true
        end
        local direction::Int32 = ((body.right ? (1 % Int32) : (0 % Int32))) - ((body.left ? (1 % Int32) : (0 % Int32)))
        if !body.jump && body.previousJump && body.vy < -jump * jumpReducer
            body.vy = -jump * jumpReducer
        end
        local steps::Int32 = Base.max((1 % Int32), (jToInt32(jMath_ceil(jDivide(Base.min((100 % Int32), milliseconds), 8.0))) % Int32))
        local dt::Float64 = jDivide(jMul(Base.min((100 % Int32), milliseconds), 0.001), steps)
        let
            local i::Int32 = (0 % Int32)
            while i < steps
            local bottom::Float64 = jAdd(body.y, foot)
            local rate::Float64 = (body.grounded ? ((direction == (0 % Int32) ? friction : ((jMul(body.vx, direction) < (0 % Int32) ? braking : acceleration)))) : airAcceleration)
            if direction != (0 % Int32) || body.grounded
                body.vx = AllBinary.approach(GDHedgehogMotion, body.vx, Float64(direction) * maxSpeed, rate * dt)
            end
            if body.grounded && body.jump && !body.previousJump
                body.vy = -jump
                body.grounded = false
            end
            local dx::Float64 = jMul(body.vx, dt)
            body.x = jCompound(jAdd, body.x, dx)
            body.vy = Base.min(fallLimit, jAdd(body.vy, gravity * dt))
            local dy::Float64 = jMul(body.vy, dt)
            local snap::Float64 = (body.grounded ? Base.max((3 % Int32), jAdd(Base.abs(dx), (1 % Int32))) : (1 % Int32))
            local surface::Float64 = AllBinary.support(profile, jAdd(body.x, sensor), bottom, snap, Base.max(snap, dy))
            if body.vy >= (0 % Int32) && AllBinary.isFinite(Double, surface)
                body.y = surface - foot
                body.vy = (0 % Int32)
                body.grounded = true
            else
                body.grounded = false
                body.y = jCompound(jAdd, body.y, dy)
            end
                i += Int32(1)
            end
        end
        AllBinary.setX(anyType, jNarrow(Int32, jMath_round(body.x)))
        AllBinary.setY(anyType, jNarrow(Int32, jMath_round(body.y)))
        AllBinary.updatePosition(layer)
        local prefix = jstr(jstr("__behavior.") * jstr(name)) * jstr(".")
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("GroundSpeed"), body.vx)
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("SpeedX"), body.vx)
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("SpeedY"), body.vy)
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("IsOnFloor"), body.grounded)
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("IsJumping"), !body.grounded && body.vy < (0 % Int32))
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("IsLeftKeyPressed"), body.left)
        AllBinary.set(state.variables, anyType, jstr(prefix) * jstr("IsRightKeyPressed"), body.right)
        body.previousJump = body.jump
        body.left = false
        body.right = false
        body.jump = false
        nothing
end

mutable struct Body <: JObject
    x::Float64
    y::Float64
    vx::Float64
    vy::Float64
    grounded::Bool
    placed::Bool
    left::Bool
    right::Bool
    jump::Bool
    previousJump::Bool
    Body() = new(0.0, 0.0, 0.0, 0.0, false, false, false, false, false, false)
end


function initFieldsBody(this::Body)
        
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initBody(this::Body, layer::jOverloadType(:GDGameLayer))
        initFieldsBody(this)
            this.x = AllBinary.getXP(layer)
            this.y = AllBinary.getYP(layer)
        nothing
end

function newBody(layer::jOverloadType(:GDGameLayer))
    initializeJavaClass(Body)
    this = Body()
    initBody(this, layer)
    this
end

mutable struct Profile <: JObject
    edges_pProfile::Any
    Profile() = new(nothing)
end


function initFieldsProfile(this::Profile)
        this.edges_pProfile = AllBinary.newArrayList()
    nothing
end
    

function initProfile(this::Profile, encoded)
        initFieldsProfile(this)
            local index::Int32 = (0 % Int32)
            while index < jLength(encoded)
                local edge = jArrayLocal(Int32, jNewArray(Int32, (4 % Int32), Int32(0)))
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(edge)
                    local end_::Int32 = jIndexOf(encoded, UInt16(','), index)
                    edge[i + 1] = jParseInteger(Int32, jSubstring(encoded, index, end_))
                    index = end_ + (1 % Int32)
                        i += Int32(1)
                    end
                end
                AllBinary.add(this.edges_pProfile, edge)
            end
        nothing
end

function newProfile(encoded)
    initializeJavaClass(Profile)
    this = Profile()
    initProfile(this, encoded)
    this
end
    

function support(this::Profile, x, bottom, above, below)
        x = jAs(Float64, x)
        bottom = jAs(Float64, bottom)
        above = jAs(Float64, above)
        below = jAs(Float64, below)
            local nearest::Float64 = staticGet_POSITIVE_INFINITY(Double)
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(this.edges_pProfile)
                local edge = jArrayLocal(Int32, AllBinary.get(this.edges_pProfile, i))
                if x < Float64(edge[(0 % Int32) + 1]) || x >= Float64(edge[(2 % Int32) + 1])
                    @goto jNext3
                end
                local y::Float64 = Float64(edge[(1 % Int32) + 1]) + jDivide((x - Float64(edge[(0 % Int32) + 1])) * Float64((edge[(3 % Int32) + 1] - edge[(1 % Int32) + 1])), Float64((edge[(2 % Int32) + 1] - edge[(0 % Int32) + 1])))
                if bottom - above <= y && y <= bottom + below
                    nearest = Base.min(nearest, y)
                end
                    @label jNext3
                    i += Int32(1)
                end
            end
            return nearest
end

