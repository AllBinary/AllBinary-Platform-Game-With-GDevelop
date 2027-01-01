# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.IdentityHashMap
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDMutableGrid
# java-import org.allbinary.game.layer.GDPrimitiveDrawing
# java-import org.allbinary.game.layer.GDMarchingField
# java-import org.allbinary.util.BasicArrayList

# Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
mutable struct GDPlatformMotion <: JObject
    bodies_pGDPlatformMotion::Any
    bounds_pGDPlatformMotion::Any
    surfaces_pGDPlatformMotion::Any
    ladders_pGDPlatformMotion::Any
    GDPlatformMotion() = new(nothing, nothing, nothing, nothing)
end

const GDPlatformMotion_WHOLE_OBJECTValue = Ref{Any}(nothing)
const GDPlatformMotion_WHOLE_OBJECTSet = Ref(false)
function staticGet_WHOLE_OBJECT(::Type{GDPlatformMotion})
    if !GDPlatformMotion_WHOLE_OBJECTSet[]
        GDPlatformMotion_WHOLE_OBJECTSet[] = true
        GDPlatformMotion_WHOLE_OBJECTValue[] = jNewArray(Int32, (0 % Int32), Int32(0))
    end
    GDPlatformMotion_WHOLE_OBJECTValue[]
end
function staticSet_WHOLE_OBJECT(::Type{GDPlatformMotion}, value)
    GDPlatformMotion_WHOLE_OBJECTSet[] = true
    GDPlatformMotion_WHOLE_OBJECTValue[] = value
end

function initFieldsGDPlatformMotion(this::GDPlatformMotion)
    this.bodies_pGDPlatformMotion = AllBinary.newWeakHashMap()
    this.bounds_pGDPlatformMotion = AllBinary.newIdentityHashMap()
    this.surfaces_pGDPlatformMotion = AllBinary.newArrayList()
    this.ladders_pGDPlatformMotion = AllBinary.newArrayList()
    nothing
end

function initGDPlatformMotion(this::GDPlatformMotion)
    initFieldsGDPlatformMotion(this)
end

function newGDPlatformMotion()
    this = GDPlatformMotion()
    initGDPlatformMotion(this)
    this
end


function body(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.bodies_pGDPlatformMotion, layer)
            AllBinary.put(this.bodies_pGDPlatformMotion, layer, AllBinary.newBody())
        end
        return AllBinary.get(this.bodies_pGDPlatformMotion, layer)
end


function reset(this::GDPlatformMotion)
        AllBinary.clear(this.surfaces_pGDPlatformMotion)
        AllBinary.clear(this.ladders_pGDPlatformMotion)
        AllBinary.clear(this.bodies_pGDPlatformMotion)
        AllBinary.clear(this.bounds_pGDPlatformMotion)
        nothing
end


function beginFrame(this::GDPlatformMotion)
        AllBinary.clear(this.surfaces_pGDPlatformMotion)
        AllBinary.clear(this.ladders_pGDPlatformMotion)
        nothing
end


function addLadders(this::GDPlatformMotion, platforms::jOverloadType(:BasicArrayList))
        AllBinary.add(this.ladders_pGDPlatformMotion, platforms)
        nothing
end


function addLadders(this::GDPlatformMotion, platforms::jOverloadType(:BasicArrayList), rectangles)
        AllBinary.addLadders(this, platforms)
        AllBinary.put(this.bounds_pGDPlatformMotion, platforms, rectangles)
        nothing
end


function addJumpThroughTiles(this::GDPlatformMotion, platforms::jOverloadType(:BasicArrayList), rectangles)
        AllBinary.addSurfaces(this, platforms, rectangles)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(platforms)
            AllBinary.jumpThrough(this, (AllBinary.get(platforms, i)), true)
                i += Int32(1)
            end
        end
        nothing
end


function onLadder(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.body(this, layer).climbing
end


function nearLadder(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        local mid::Int32 = jAdd(AllBinary.getXP(layer), jDivide(layer.gdObject.width, (2 % Int32)))
        for list in jIterable(this.ladders_pGDPlatformMotion)
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(list)
                local ladder = (AllBinary.get(list, i))
                if AllBinary.isDestroyed(ladder)
                    @goto jNext3
                end
                if AllBinary.containsKey(this.bounds_pGDPlatformMotion, list)
                    local rectangles = jArrayLocal(Int32, AllBinary.get(this.bounds_pGDPlatformMotion, list))
                    let
                        local r::Int32 = (0 % Int32)
                        while r < jArrayLength(rectangles)
                        local left::Int32 = jAdd(AllBinary.getXP(ladder), rectangles[r + 1])
                        local top::Int32 = jAdd(AllBinary.getYP(ladder), rectangles[r + (1 % Int32) + 1])
                        if mid >= left && mid < left + rectangles[r + (2 % Int32) + 1] && AllBinary.getY2(layer) > top && AllBinary.getYP(layer) < top + rectangles[r + (3 % Int32) + 1]
                            return true
                        end
                            r += (4 % Int32)
                        end
                    end
                    @goto jNext3
                end
                if mid >= AllBinary.getXP(ladder) && mid < AllBinary.getX2(ladder) && AllBinary.getY2(layer) > AllBinary.getYP(ladder) && AllBinary.getYP(layer) < AllBinary.getY2(ladder)
                    return true
                end
                    @label jNext3
                    i += Int32(1)
                end
            end
        end
        return false
end


function addSurfaces(this::GDPlatformMotion, platforms::jOverloadType(:BasicArrayList))
        AllBinary.add(this.surfaces_pGDPlatformMotion, platforms)
        nothing
end


function contains(this::GDPlatformMotion, target::jOverloadType(:GDGameLayer), x, y)
        for list in jIterable(AllBinary.keySet(this.bounds_pGDPlatformMotion))
            if !AllBinary.contains(list, target)
                continue
            end
            local rectangles = jArrayLocal(Int32, AllBinary.get(this.bounds_pGDPlatformMotion, list))
            let
                local r::Int32 = (0 % Int32)
                while r < jArrayLength(rectangles)
                local left::Int32 = jAdd(AllBinary.getXP(target), rectangles[r + 1])
                local top::Int32 = jAdd(AllBinary.getYP(target), rectangles[r + (1 % Int32) + 1])
                if x >= left && x < left + rectangles[r + (2 % Int32) + 1] && y >= top && y < top + rectangles[r + (3 % Int32) + 1]
                    return true
                end
                    r += (4 % Int32)
                end
            end
            return false
        end
        return x >= AllBinary.getXP(target) && x < AllBinary.getX2(target) && y >= AllBinary.getYP(target) && y < AllBinary.getY2(target)
end


function addSurfaces(this::GDPlatformMotion, platforms::jOverloadType(:BasicArrayList), rectangles)
        AllBinary.addSurfaces(this, platforms)
        AllBinary.put(this.bounds_pGDPlatformMotion, platforms, rectangles)
        nothing
end


function falling(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.body(this, layer).vy > (0 % Int32)
end


function grounded(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.body(this, layer).grounded
end


function markFootOrigin(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        AllBinary.body(this, layer).footOrigin = true
        nothing
end


function canJump(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        local body = AllBinary.body(this, layer)
        return !body.paused && (body.canJump || body.remainingMillis > (0 % Int32))
end


function allowJump(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        AllBinary.body(this, layer).canJump = true
        nothing
end


function jumpSpeed(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.body(this, layer).jumpSpeed)
end


function configureEvaluator(this::GDPlatformMotion, characters::jOverloadType(:BasicArrayList), gravity, maxFall, maxSpeed, sustain, height)
        gravity = jAs(Float64, gravity)
        maxFall = jAs(Float64, maxFall)
        maxSpeed = jAs(Float64, maxSpeed)
        sustain = jAs(Float64, sustain)
        height = jAs(Float64, height)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(characters)
            local layer = (AllBinary.get(characters, index))
            local body = AllBinary.body(this, layer)
            if body.evaluator
                @goto jNext7
            end
            body.evaluator = true
            body.gravity = gravity
            body.maxFall = maxFall
            body.maxSpeed = maxSpeed
            AllBinary.setJumpSustain(this, layer, sustain)
            AllBinary.jumpHeight(this, layer, height)
                @label jNext7
                index += Int32(1)
            end
        end
        nothing
end


function gravity(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.body(this, layer).gravity)
end


function maxFall(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.body(this, layer).maxFall)
end


function sustain(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.body(this, layer).sustainDuration)
end


function gravity(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        local body = AllBinary.body(this, layer)
        body.gravity = Base.max((0 % Int32), value)
        body.customGravity = true
        nothing
end


function maxFall(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        local body = AllBinary.body(this, layer)
        body.maxFall = Base.max((0 % Int32), value)
        body.customMaxFall = true
        nothing
end


function sustain(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        local body = AllBinary.body(this, layer)
        body.sustainDuration = Base.max((0 % Int32), value)
        body.customSustain = true
        nothing
end


function jumpHeight(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), height)
        height = jAs(Float64, height)
        local body = AllBinary.body(this, layer)
        AllBinary.jumpSpeed(this, layer, AllBinary.speedForHeight(GDPlatformerTrajectory, height, body.sustainDuration, body.gravity, body.maxFall))
        nothing
end


function drawJump(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), painter::jOverloadType(:GDPrimitiveDrawing))
        local body = AllBinary.body(this, layer)
        local frequency::Int32 = (30 % Int32)
        local samples::Int32 = (3 % Int32) * frequency
        local x = jArrayLocal(Int32, jNewArray(Int32, samples, Int32(0)))
        local held = jArrayLocal(Int32, jNewArray(Int32, samples, Int32(0)))
        local released = jArrayLocal(Int32, jNewArray(Int32, samples, Int32(0)))
        local speed::Float64 = AllBinary.maximumSpeed(this, layer)
        let
            local index::Int32 = (0 % Int32)
            while index < samples
            local time::Float64 = jDivide(Float64(index), Float64(frequency))
            x[index + 1] = jNarrow(Int32, jMath_round(speed * time))
            held[index + 1] = jNarrow(Int32, jMath_round(AllBinary.jumpY(GDPlatformerTrajectory, time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)))
            released[index + 1] = jNarrow(Int32, jMath_round(AllBinary.jumpY(GDPlatformerTrajectory, time, (0 % Int32), body.jumpSpeed, body.gravity, body.maxFall)))
                index += Int32(1)
            end
        end
        AllBinary.drawBand(painter, x, held, released)
        nothing
end


function evaluateJump(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), property, value, sustain)
        value = jAs(Float64, value)
        sustain = jAs(Float64, sustain)
        local body = AllBinary.body(this, layer)
        local speed::Float64 = body.jumpSpeed
        if (property == "JumpY")
            return jAs(Float64, AllBinary.jumpY(GDPlatformerTrajectory, value, sustain, speed, body.gravity, body.maxFall))
        end
        if (property == "JumpPeakTime") || (property == "JumpPeakY")
            local peak::Float64 = AllBinary.peakTime(GDPlatformerTrajectory, sustain, speed, body.gravity, body.maxFall)
            return jAs(Float64, ((property == "JumpPeakTime") ? peak : AllBinary.jumpY(GDPlatformerTrajectory, peak, sustain, speed, body.gravity, body.maxFall)))
        end
        return jAs(Float64, AllBinary.crossingTime(GDPlatformerTrajectory, value, (property == "JumpDownTime"), sustain, speed, body.gravity, body.maxFall))
end


function jumpSpeed(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        local body = AllBinary.body(this, layer)
        body.jumpSpeed = Base.max((0 % Int32), value)
        body.customJumpSpeed = true
        nothing
end


function coyoteTime(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), seconds)
        seconds = jAs(Float64, seconds)
        local body = AllBinary.body(this, layer)
        if body.initialStep
            body.canJump = false
        end
        body.graceMillis = Base.max((0 % Int64), jMath_round(seconds * 1000.0))
        nothing
end


function canCoyoteJump(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.body(this, layer).remainingMillis > (0 % Int32)
end


function jumping(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return !AllBinary.onLadder(this, layer) && AllBinary.body(this, layer).vy < (0 % Int32)
end


function hasBodies(this::GDPlatformMotion)
        return !AllBinary.isEmpty(this.bodies_pGDPlatformMotion)
end


function usesLayerBounds(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.containsKey(this.bodies_pGDPlatformMotion, layer) && AllBinary.body(this, layer).maxSpeed > (0 % Int32)
end


function horizontalSpeed(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.body(this, layer).vx)
end


function moving(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        local body = AllBinary.body(this, layer)
        return body.vx != (0 % Int32) || body.vy != (0 % Int32) || body.move != (0 % Int32)
end


function movingEvenALittle(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        local body = AllBinary.body(this, layer)
        return body.vx != (0 % Int32) || body.vy != (0 % Int32)
end


function setMaximumSpeed(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        let jO = AllBinary.body(this, layer); jO.speedLimit = Base.max((0 % Int32), value); end
        nothing
end


function maximumSpeed(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        local body = AllBinary.body(this, layer)
        return jAs(Float64, (body.speedLimit >= (0 % Int32) ? jConditionalAs(body.speedLimit, jConditionalType(jFieldType(body, :speedLimit), jFieldType(body, :maxSpeed))) : jConditionalAs(body.maxSpeed, jConditionalType(jFieldType(body, :speedLimit), jFieldType(body, :maxSpeed)))))
end


function ignoreControls(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), ignore)
        let jO = AllBinary.body(this, layer); jO.ignoreControls = ignore; end
        nothing
end


function jumpThrough(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), jumpThrough)
        let jO = AllBinary.body(this, layer); jO.jumpThrough = jumpThrough; end
        nothing
end


function active(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), active)
        let jO = AllBinary.body(this, layer); jO.paused = !active; end
        nothing
end


function configureDive(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), speed, gravity, limit)
        speed = jAs(Float64, speed)
        gravity = jAs(Float64, gravity)
        limit = jAs(Float64, limit)
        local body = AllBinary.body(this, layer)
        body.diveSpeed = speed
        body.diveGravity = gravity
        body.diveLimit = limit
        nothing
end


function configureDash(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), initial, acceleration, maximum, gravity, minimumTime, maximumTime)
        initial = jAs(Float64, initial)
        acceleration = jAs(Float64, acceleration)
        maximum = jAs(Float64, maximum)
        gravity = jAs(Float64, gravity)
        minimumTime = jAs(Float64, minimumTime)
        maximumTime = jAs(Float64, maximumTime)
        local body = AllBinary.body(this, layer)
        body.dashInitial = initial
        body.dashAcceleration = acceleration
        body.dashMax = maximum
        body.dashGravity = gravity
        body.minDuration = minimumTime
        body.maxDuration = maximumTime
        nothing
end


function dash(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        AllBinary.body(this, layer).dashHeld = true
        nothing
end


function dive(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer))
        local body = AllBinary.body(this, layer)
        if !body.paused && !body.grounded && !body.diving && body.vy != (0 % Int32)
            body.requestDive = true
        end
        nothing
end


function setJumpSustain(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), seconds)
        seconds = jAs(Float64, seconds)
        local body = AllBinary.body(this, layer)
        if !body.customSustain
            body.sustainDuration = Base.max((0 % Int32), seconds)
        end
        nothing
end


function mapControls(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), up, left, down, right, jump)
        let jO = AllBinary.body(this, layer); jO.controls_pBody = Any[up, left, down, right, jump]; end
        nothing
end


function remappedControls(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), defaults)
        local body = AllBinary.body(this, layer)
        if jArrayLength(body.controls_pBody) == (0 % Int32)
            if defaults
                AllBinary.defaultControls(this, layer, state)
            end
            return
        end
        if body.ignoreControls || body.paused
            return
        end
        if AllBinary.held(state, body.controls_pBody[(0 % Int32) + 1])
            AllBinary.control(this, layer, "Up")
        end
        if AllBinary.held(state, body.controls_pBody[(1 % Int32) + 1])
            AllBinary.control(this, layer, "Left")
        end
        if AllBinary.held(state, body.controls_pBody[(2 % Int32) + 1])
            AllBinary.control(this, layer, "Down")
        end
        if AllBinary.held(state, body.controls_pBody[(3 % Int32) + 1])
            AllBinary.control(this, layer, "Right")
        end
        body.jumpHeld = AllBinary.held(state, body.controls_pBody[(4 % Int32) + 1])
        if AllBinary.justPressed(state, body.controls_pBody[(4 % Int32) + 1])
            AllBinary.control(this, layer, "Jump")
        end
        nothing
end


function defaultControls(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState))
        local body = AllBinary.body(this, layer)
        if body.ignoreControls || body.paused
            return
        end
        if !AllBinary.isEmpty(this.ladders_pGDPlatformMotion)
            if AllBinary.held(state, "Up")
                AllBinary.control(this, layer, "Up")
            end
            if AllBinary.held(state, "Down")
                AllBinary.control(this, layer, "Down")
            end
        end
        if AllBinary.held(state, "Left")
            AllBinary.control(this, layer, "Left")
        end
        if AllBinary.held(state, "Right")
            AllBinary.control(this, layer, "Right")
        end
        body.jumpHeld = AllBinary.held(state, "Space") || AllBinary.held(state, "Up") || AllBinary.held(state, "LShift")
        if AllBinary.justPressed(state, "Space") || AllBinary.justPressed(state, "Up") || AllBinary.justPressed(state, "LShift")
            AllBinary.control(this, layer, "Jump")
        end
        nothing
end


function touchControls(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), mapper, sticks::jOverloadType(:BasicArrayList), buttons::jOverloadType(:BasicArrayList))
        local body = AllBinary.body(this, layer)
        if body.paused || !AllBinary.enabled(state, layer, mapper)
            body.touchJumpHeld = false
            return
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(sticks)
            local stick = (AllBinary.get(sticks, i))
            if AllBinary.joystick(state, stick, false) <= 0.2
                @goto jNext9
            end
            local direction::Float64 = AllBinary.joystick(state, stick, true)
            local angle::Float64 = Base.abs(direction)
            if angle < 67.5
                AllBinary.control(this, layer, "Right")
            end
            if angle > 112.5
                AllBinary.control(this, layer, "Left")
            end
            if !AllBinary.isEmpty(this.ladders_pGDPlatformMotion) && angle > 22.5 && angle < 157.5
                AllBinary.control(this, layer, (direction < 0.0 ? "Up" : "Down"))
            end
            break
                @label jNext9
                i += Int32(1)
            end
        end
        local pressed::Bool = AllBinary.pressingAny(state, buttons)
        if pressed && !body.touchJumpHeld
            AllBinary.control(this, layer, "Jump")
        end
        body.touchJumpHeld = pressed
        body.jumpHeld = jCompound((|), body.jumpHeld, pressed)
        nothing
end


function control(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), command)
        local body = AllBinary.body(this, layer)
        if jEqualsIgnoreCase("Jump", command)
            body.jump = true
            body.jumpHeld = true
        end
        if jEqualsIgnoreCase("Ladder", command)
            body.grabLadder = true
        end
        if jEqualsIgnoreCase("Up", command)
            body.climb = -(1 % Int32)
        end
        if jEqualsIgnoreCase("Down", command)
            body.climb = (1 % Int32)
        end
        if jEqualsIgnoreCase("Right", command)
            body.move += true
        end
        if jEqualsIgnoreCase("Left", command)
            body.move -= true
        end
        nothing
end


function step(this::GDPlatformMotion, layer::jOverloadType(:GDGameLayer), elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration)
        elapsed = jAs(Int64, elapsed)
        gravity = jAs(Float64, gravity)
        maxFall = jAs(Float64, maxFall)
        jump = jAs(Float64, jump)
        maxSpeed = jAs(Float64, maxSpeed)
        acceleration = jAs(Float64, acceleration)
        deceleration = jAs(Float64, deceleration)
        if elapsed <= Int64(0) || AllBinary.isDestroyed(layer)
            return
        end
        local body = AllBinary.body(this, layer)
        if !body.customJumpSpeed
            body.jumpSpeed = jump
        end
        if !body.customGravity
            body.gravity = gravity
        end
        if !body.customMaxFall
            body.maxFall = maxFall
        end
        if body.paused
            return
        end
        body.maxSpeed = maxSpeed
        local limit::Float64 = AllBinary.maximumSpeed(this, layer)
        local seconds::Float64 = jDivide(Base.min(elapsed, (100 % Int64)), 1000.0)
        if body.remainingMillis > (0 % Int32)
            body.remainingMillis = Base.max((0 % Int64), jSub(body.remainingMillis, elapsed))
        end
        local ladder::Bool = (!AllBinary.isEmpty(this.ladders_pGDPlatformMotion) && (body.climbing || body.grabLadder || body.climb != (0 % Int32))) && AllBinary.nearLadder(this, layer)
        body.climbing = ladder && (!body.jump || body.climb != (0 % Int32))
        body.grabLadder = false
        if body.climbing
            body.jump = false
            body.canJump = true
            body.sustainLeft = (0 % Int32)
        end
        local takingOff::Bool = (body.canJump || body.remainingMillis > (0 % Int32)) && body.jump
        if takingOff
            body.remainingMillis = (0 % Int32)
            body.vy = jNeg(body.jumpSpeed)
            if body.evaluator
                body.flightTime = (0 % Int32)
                body.flightSpeed = body.jumpSpeed
                body.flightSustain = body.sustainDuration
            end
            body.sustainLeft = body.sustainDuration
            body.canJump = false
        end
        body.jump = false
        if !body.dashing && body.move != (0 % Int32)
            body.facing = (body.move < (0 % Int32) ? -(1 % Int32) : (1 % Int32))
        end
        if body.dashHeld && body.dashReady && body.maxDuration > (0 % Int32)
            body.dashReady = false
            body.dashing = true
            body.dashTime = (0 % Int32)
            body.vx = jMul(body.facing, body.dashInitial)
            body.vy = (0 % Int32)
            body.remainderY = (0 % Int32)
        end
        if body.dashing && (body.requestDive || body.dashTime >= body.maxDuration || (!body.dashHeld && body.dashTime >= body.minDuration))
            body.dashing = false
        end
        if !body.dashHeld && body.grounded && !body.dashing
            body.dashReady = true
        end
        body.dashHeld = false
        if body.dashing
            body.dashTime = jCompound(jAdd, body.dashTime, seconds)
            body.vx = jMul(body.facing, Base.min(body.dashMax, jAdd(Base.abs(body.vx), jMul(body.dashAcceleration, seconds))))
        elseif body.move != (0 % Int32)
            body.vx = Base.max(-limit, Base.min(limit, jAdd(body.vx, jMul(jMul(jMath_signum(body.move), acceleration), seconds))))
        else
            body.vx = jMul(jMath_signum(body.vx), Base.max((0 % Int32), jSub(Base.abs(body.vx), deceleration * seconds)))
        end
        body.move = (0 % Int32)
        if body.requestDive && body.diveLimit > (0 % Int32)
            body.diving = true
            body.remainingMillis = (0 % Int32)
            body.canJump = false
            body.vy = body.diveSpeed
            body.remainderY = (0 % Int32)
        end
        body.requestDive = false
        if !body.jumpHeld && body.evaluator
            body.flightSustain = Base.min(body.flightTime, body.flightSustain)
        end
        if !body.jumpHeld || body.vy >= (0 % Int32) || body.dashing || body.diving
            body.sustainLeft = (0 % Int32)
        end
        body.jumpHeld = false
        local sustained::Float64 = Base.min(seconds, body.sustainLeft)
        body.sustainLeft = jCompound(jSub, body.sustainLeft, sustained)
        body.remainderX = jCompound(jAdd, body.remainderX, jMul(body.vx, seconds))
        if body.evaluator && body.flightSpeed > (0 % Int32) && !body.diving && !body.dashing && !body.climbing
            local before::Float64 = AllBinary.jumpY(GDPlatformerTrajectory, body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.flightTime = jCompound(jAdd, body.flightTime, seconds)
            local after::Float64 = AllBinary.jumpY(GDPlatformerTrajectory, body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
            body.vy = jDivide((after - before), seconds)
            body.remainderY = jCompound(jAdd, body.remainderY, after - before)
        else
            body.flightSpeed = (0 % Int32)
            body.vy = (body.diving ? Base.min(body.diveLimit, jAdd(body.vy, jMul(body.diveGravity, seconds))) : Base.min(body.maxFall, jAdd(body.vy, jMul(((body.dashing ? jConditionalAs(body.dashGravity, jConditionalType(jFieldType(body, :dashGravity), jFieldType(body, :gravity))) : jConditionalAs(body.gravity, jConditionalType(jFieldType(body, :dashGravity), jFieldType(body, :gravity))))), (seconds - sustained)))))
            if body.climbing
                body.vy = jMul(body.climb, limit)
            end
            body.remainderY = jCompound(jAdd, body.remainderY, jMul(body.vy, seconds))
        end
        body.climb = (0 % Int32)
        local dx::Int32 = jNarrow(Int32, body.remainderX)
        local dy::Int32 = jNarrow(Int32, body.remainderY)
        body.remainderX = jCompound(jSub, body.remainderX, dx)
        body.remainderY = jCompound(jSub, body.remainderY, dy)
        local x::Int32 = jAdd(AllBinary.getXP(layer), dx)
        local y::Int32 = jAdd(AllBinary.getYP(layer), dy)
        local height::Int32 = jSub(AllBinary.getY2(layer), AllBinary.getYP(layer))
        local wasGrounded::Bool = body.grounded
        body.grounded = false
        for platforms in jIterable(this.surfaces_pGDPlatformMotion)
            local fixed = jArrayLocal(Int32, AllBinary.getOrDefault(this.bounds_pGDPlatformMotion, platforms, staticGet_WHOLE_OBJECT(GDPlatformMotion)))
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(platforms)
                local platform = (AllBinary.get(platforms, i))
                if platform === layer || AllBinary.isDestroyed(platform)
                    @goto jNext11
                end
                local field::Bool = platform.field != staticGet_EMPTY(GDMarchingField)
                local grid::Bool = platform.grid != staticGet_EMPTY(GDMutableGrid)
                local rectangles = jArrayLocal(Int32, (field ? AllBinary.hitboxes(platform.field) : (grid ? jField(platform.grid, Val(:bounds_pGDPlatformMotion), Val(:bounds))[] : fixed)))
                local whole::Bool = jArrayLength(rectangles) == (0 % Int32)
                if (field || grid) && whole
                    @goto jNext11
                end
                let
                    local r::Int32 = (0 % Int32)
                    while r < Base.max((4 % Int32), jArrayLength(rectangles))
                    local left::Int32 = jAdd(((field ? (0 % Int32) : AllBinary.getXP(platform))), ((whole ? (0 % Int32) : rectangles[r + 1])))
                    local right::Int32 = (whole ? AllBinary.getX2(platform) : left + rectangles[r + (2 % Int32) + 1])
                    if x >= right || jAdd(AllBinary.getX2(layer), dx) <= left
                        @goto jNext12
                    end
                    local top::Int32 = jAdd(((field ? (0 % Int32) : AllBinary.getYP(platform))), ((whole ? (0 % Int32) : rectangles[r + (1 % Int32) + 1])))
                    local bottom::Int32 = (whole ? AllBinary.getY2(platform) : top + rectangles[r + (3 % Int32) + 1])
                    local footAtTop::Bool = body.initialStep && body.footOrigin && AllBinary.getYP(layer) == top
                    local startsOnFloor::Bool = (body.initialStep || grid) && !AllBinary.body(this, platform).jumpThrough && (footAtTop || jAdd(AllBinary.getYP(layer), jDivide(height, (2 % Int32))) <= top) && AllBinary.getY2(layer) > top
                    if body.vy >= (0 % Int32) && (AllBinary.getY2(layer) <= top || startsOnFloor) && y + height >= top
                        y = top - height
                        body.flightSpeed = (0 % Int32)
                        body.grounded = true
                        body.diving = false
                        body.canJump = true
                        body.vy = (0 % Int32)
                        body.remainderY = (0 % Int32)
                    elseif !AllBinary.body(this, platform).jumpThrough && body.vy < (0 % Int32) && AllBinary.getYP(layer) >= bottom && y <= bottom
                        y = bottom
                        body.flightSpeed = (0 % Int32)
                        body.vy = (0 % Int32)
                        body.remainderY = (0 % Int32)
                    end
                        @label jNext12
                        r += (4 % Int32)
                    end
                end
                    @label jNext11
                    i += Int32(1)
                end
            end
        end
        if body.grounded
            body.remainingMillis = (0 % Int32)
        elseif wasGrounded && !takingOff && body.graceMillis >= (0 % Int32)
            body.canJump = false
            body.remainingMillis = body.graceMillis
        end
        body.initialStep = false
        AllBinary.setPosition(layer, x, y, AllBinary.getZP(layer))
        AllBinary.updateGDObject(layer, elapsed)
        nothing
end

mutable struct Body <: JObject
    controls_pBody::Any
    vx::Float64
    vy::Float64
    remainderX::Float64
    remainderY::Float64
    grounded::Bool
    footOrigin::Bool
    graceMillis::Int64
    remainingMillis::Int64
    initialStep::Bool
    paused::Bool
    canJump::Bool
    jump::Bool
    jumpHeld::Bool
    touchJumpHeld::Bool
    jumpSpeed::Float64
    customJumpSpeed::Bool
    evaluator::Bool
    customSustain::Bool
    gravity::Float64
    maxFall::Float64
    customGravity::Bool
    customMaxFall::Bool
    flightTime::Float64
    flightSpeed::Float64
    flightSustain::Float64
    sustainLeft::Float64
    sustainDuration::Float64
    diving::Bool
    requestDive::Bool
    dashHeld::Bool
    dashing::Bool
    dashReady::Bool
    facing::Int32
    dashTime::Float64
    dashInitial::Float64
    dashAcceleration::Float64
    dashMax::Float64
    dashGravity::Float64
    minDuration::Float64
    maxDuration::Float64
    diveSpeed::Float64
    diveGravity::Float64
    diveLimit::Float64
    move::Int32
    speedLimit::Float64
    maxSpeed::Float64
    ignoreControls::Bool
    jumpThrough::Bool
    climbing::Bool
    grabLadder::Bool
    climb::Int32
    Body() = new(nothing, 0.0, 0.0, 0.0, 0.0, false, false, Int64(0), Int64(0), false, false, false, false, false, false, 0.0, false, false, false, 0.0, 0.0, false, false, 0.0, 0.0, 0.0, 0.0, 0.0, false, false, false, false, false, Int32(0), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, Int32(0), 0.0, 0.0, false, false, false, false, Int32(0))
end


function initFieldsBody(this::Body)
        this.controls_pBody = jNewArray(Any, (0 % Int32), nothing)
        
        
        
        
        
        
        this.graceMillis = jNarrow(Int64, -(1 % Int32))
        
        this.initialStep = true
        
        this.canJump = true
        
        
        
        
        
        
        
        this.gravity = 1000.0
        this.maxFall = 700.0
        
        
        
        
        
        
        
        
        
        
        
        this.dashReady = true
        this.facing = (1 % Int32)
        
        
        
        
        
        
        
        
        
        
        
        this.speedLimit = Float64(-(1 % Int32))
        
        
        
        
        
        
    nothing
end

function initBody(this::Body)
    initFieldsBody(this)
end

function newBody()
    this = Body()
    initBody(this)
    this
end

