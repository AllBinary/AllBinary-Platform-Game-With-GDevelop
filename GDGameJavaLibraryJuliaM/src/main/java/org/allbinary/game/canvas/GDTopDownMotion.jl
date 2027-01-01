# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer

# Top-down controls integrated in seconds, retaining subpixel motion between frames. 
mutable struct GDTopDownMotion <: JObject
    motions_pGDTopDownMotion::Any
    bounds_pGDTopDownMotion::Any
    GDTopDownMotion() = new(nothing, nothing)
end


function initFieldsGDTopDownMotion(this::GDTopDownMotion)
    this.motions_pGDTopDownMotion = AllBinary.newWeakHashMap()
    this.bounds_pGDTopDownMotion = AllBinary.newHashMap()
    nothing
end

function initGDTopDownMotion(this::GDTopDownMotion)
    initFieldsGDTopDownMotion(this)
end

function newGDTopDownMotion()
    this = GDTopDownMotion()
    initGDTopDownMotion(this)
    this
end


function reset(this::GDTopDownMotion)
        AllBinary.clear(this.motions_pGDTopDownMotion)
        AllBinary.clear(this.bounds_pGDTopDownMotion)
        nothing
end


function grid(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), cellSize, offsetX, offsetY)
        local motion = AllBinary.motion(this, layer)
        motion.cellSize = cellSize
        motion.offsetX = offsetX
        motion.offsetY = offsetY
        nothing
end


function usesGrid(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer))
        return AllBinary.containsKey(this.motions_pGDTopDownMotion, layer) && AllBinary.get(this.motions_pGDTopDownMotion, layer).cellSize > (0 % Int32)
end


function velocity(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), horizontal)
        local motion = AllBinary.motion(this, layer)
        return jAs(Float64, (horizontal ? jConditionalAs(motion.vx, jConditionalType(jFieldType(motion, :vx), jFieldType(motion, :vy))) : jConditionalAs(motion.vy, jConditionalType(jFieldType(motion, :vx), jFieldType(motion, :vy)))))
end


function angle(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, AllBinary.motion(this, layer).movementAngle)
end


function stoppingCell(::Type{GDTopDownMotion}, position, speed, deceleration, cellSize, offset)
        position = jAs(Int32, position)
        speed = jAs(Float64, speed)
        deceleration = jAs(Float64, deceleration)
        cellSize = jAs(Int32, cellSize)
        offset = jAs(Int32, offset)
        local distance::Float64 = (deceleration > 0.0 ? jDivide(jMul(speed, Base.abs(speed)), (2.0 * deceleration)) : (0 % Int32))
        local index::Float64 = jDivide((Float64(position - offset) + distance), Float64(cellSize))
        return offset + cellSize * (jToInt32(((speed < 0.0 ? jMath_floor(index) : jMath_ceil(index)))) % Int32)
end


function arrivalVelocity(::Type{GDTopDownMotion}, distance, limit, deceleration, dt)
        distance = jAs(Int32, distance)
        limit = jAs(Float64, limit)
        deceleration = jAs(Float64, deceleration)
        dt = jAs(Float64, dt)
        if dt <= 0.0
            return 0.0
        end
        local speed::Float64 = (deceleration > 0.0 ? Base.min(limit, jMath_sqrt(jMul(2.0 * deceleration, Base.abs(distance)))) : limit)
        return jAs(Float64, jMath_copySign(Base.min(speed, jDivide(Base.abs(distance), dt)), distance))
end


function animateDirection(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), prefix, directions, offset)
        directions = jAs(Int32, directions)
        offset = jAs(Float64, offset)
        local body = AllBinary.motion(this, layer)
        if directions < (1 % Int32) || !AllBinary.moving(this, layer)
            return
        end
        local degrees::Float64 = jMath_toDegrees(jMath_atan2(body.vy, body.vx)) - offset
        local heading::Int32 = jMath_floorMod(jNarrow(Int32, jMath_round(jDivide(degrees * Float64(directions), 360.0))), directions)
        local animation = AllBinary.getAnimation(layer.gdObject, jstr(prefix) * jstr(heading))
        if AllBinary.setAnimation(layer.gdObject, animation)
            AllBinary.resetAnimation(layer)
        end
        nothing
end


function active(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), behavior)
        if AllBinary.enabled(state, layer, behavior)
            return true
        end
        local body = AllBinary.motion(this, layer)
        body.controls = (0 % Int32)
        body.vx = (0 % Int32)
        body.vy = (0 % Int32)
        body.remainderX = (0 % Int32)
        body.remainderY = (0 % Int32)
        body.brakingX = false
        body.brakingY = false
        AllBinary.clear(body.barriers)
        return false
end


function usePixelIsometry(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer))
        AllBinary.motion(this, layer).pixelIsometric = true
        nothing
end


function needsBounds(this::GDTopDownMotion)
        return AllBinary.isEmpty(this.bounds_pGDTopDownMotion)
end


function registerBounds(this::GDTopDownMotion, name, animation, originX, originY, polygons)
        animation = jAs(Int32, animation)
        originX = jAs(Float64, originX)
        originY = jAs(Float64, originY)
        local rectangles = AllBinary.newArrayList()
        for points in jIterable(polygons)
            if jArrayLength(points) < (6 % Int32)
                continue
            end
            local left::Float64 = points[(0 % Int32) + 1]
            local right::Float64 = left
            local top::Float64 = points[(1 % Int32) + 1]
            local bottom::Float64 = top
            let
                local i::Int32 = (2 % Int32)
                while i < jArrayLength(points)
                left = Base.min(left, points[i + 1])
                right = Base.max(right, points[i + 1])
                top = Base.min(top, points[i + (1 % Int32) + 1])
                bottom = Base.max(bottom, points[i + (1 % Int32) + 1])
                    i += (2 % Int32)
                end
            end
            if right > left && bottom > top
                AllBinary.add(rectangles, Int32[(jToInt32(jMath_floor(left - originX)) % Int32), (jToInt32(jMath_floor(top - originY)) % Int32), (jToInt32(jMath_ceil(right - originX)) % Int32), (jToInt32(jMath_ceil(bottom - originY)) % Int32)])
            end
        end
        AllBinary.put(this.bounds_pGDTopDownMotion, jstr(jstr(name) * jstr("/")) * jstr(animation), AllBinary.toArray(rectangles, jNewArray(Any, (0 % Int32), nothing)))
        nothing
end


function motion(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.motions_pGDTopDownMotion, layer)
            AllBinary.put(this.motions_pGDTopDownMotion, layer, AllBinary.newMotion())
        end
        return AllBinary.get(this.motions_pGDTopDownMotion, layer)
end


function movingAround(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), center, tolerance)
        center = jAs(Float64, center)
        tolerance = jAs(Float64, tolerance)
        if !AllBinary.moving(this, layer)
            return false
        end
        local body = AllBinary.motion(this, layer)
        local delta::Float64 = jMath_toDegrees(jMath_atan2(body.vy, body.vx)) - center
        return Base.abs(jMath_IEEEremainder(delta, 360.0)) <= tolerance
end


function moving(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer))
        local body = AllBinary.get(this.motions_pGDTopDownMotion, layer)
        return body !== nothing && (body.vx != (0 % Int32) || body.vy != (0 % Int32))
end


function remappedControls(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), behavior, up, left, down, right)
        if !AllBinary.enabled(state, layer, behavior)
            return
        end
        if !Base.isempty(up) && AllBinary.held(state, up)
            AllBinary.control(this, layer, "Up")
        end
        if !Base.isempty(left) && AllBinary.held(state, left)
            AllBinary.control(this, layer, "Left")
        end
        if !Base.isempty(down) && AllBinary.held(state, down)
            AllBinary.control(this, layer, "Down")
        end
        if !Base.isempty(right) && AllBinary.held(state, right)
            AllBinary.control(this, layer, "Right")
        end
        nothing
end


function control(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), name)
        local body = AllBinary.motion(this, layer)
        if jEqualsIgnoreCase("Left", name)
            body.controls = jCompound((|), body.controls, (1 % Int32))
        end
        if jEqualsIgnoreCase("Right", name)
            body.controls = jCompound((|), body.controls, (2 % Int32))
        end
        if jEqualsIgnoreCase("Up", name)
            body.controls = jCompound((|), body.controls, (4 % Int32))
        end
        if jEqualsIgnoreCase("Down", name)
            body.controls = jCompound((|), body.controls, (8 % Int32))
        end
        nothing
end


function useNavigationCollision(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer))
        AllBinary.motion(this, layer).navigationCollision = true
        nothing
end


function separate(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), obstacle::jOverloadType(:GDGameLayer))
        local body = AllBinary.motion(this, layer)
        if !AllBinary.contains(body.barriers, obstacle)
            AllBinary.add(body.barriers, obstacle)
        end
        AllBinary.pushOut(this, layer, obstacle, body)
        nothing
end


function pushOut(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), obstacle::jOverloadType(:GDGameLayer), body::jOverloadType(:Motion))
        local surfaces = jArrayLocal(Int32, obstacle.tileSurfaces)
        if surfaces !== staticGet_NO_TILE_SURFACES(GDGameLayer)
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(surfaces)
                AllBinary.separateRectangle(this, layer, body, jAdd(AllBinary.getXP(obstacle), surfaces[i + 1]), jAdd(AllBinary.getYP(obstacle), surfaces[i + (1 % Int32) + 1]), jAdd(AllBinary.getXP(obstacle), surfaces[i + (2 % Int32) + 1]), jAdd(AllBinary.getYP(obstacle), surfaces[i + (3 % Int32) + 1]))
                    i += (4 % Int32)
                end
            end
            return
        end
        local key = jstr(jstr(obstacle.gdObject.name) * jstr("/")) * jstr(obstacle.gdObject.animation)
        if AllBinary.containsKey(this.bounds_pGDTopDownMotion, key)
            for rectangle in jIterable(AllBinary.get(this.bounds_pGDTopDownMotion, key))
                AllBinary.separateRectangle(this, layer, body, jAdd(AllBinary.getXP(obstacle), rectangle[(0 % Int32) + 1]), jAdd(AllBinary.getYP(obstacle), rectangle[(1 % Int32) + 1]), jAdd(AllBinary.getXP(obstacle), rectangle[(2 % Int32) + 1]), jAdd(AllBinary.getYP(obstacle), rectangle[(3 % Int32) + 1]))
            end
        else
            AllBinary.separateRectangle(this, layer, body, AllBinary.getXP(obstacle), AllBinary.getYP(obstacle), jAdd(AllBinary.getXP(obstacle), obstacle.gdObject.width), jAdd(AllBinary.getYP(obstacle), obstacle.gdObject.height))
        end
        nothing
end


function separateRectangle(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), body::jOverloadType(:Motion), minX, minY, maxX, maxY)
        minX = jAs(Int32, minX)
        minY = jAs(Int32, minY)
        maxX = jAs(Int32, maxX)
        maxY = jAs(Int32, maxY)
        local x::Int32 = AllBinary.getXP(layer)
        local y::Int32 = AllBinary.getYP(layer)
        local key = jstr(jstr(layer.gdObject.name) * jstr("/")) * jstr(layer.gdObject.animation)
        local shapes = AllBinary.get(this.bounds_pGDTopDownMotion, key)
        if shapes !== nothing
            for shape in jIterable(shapes)
                AllBinary.resolveOverlap(this, layer, body, jSub(jAdd(AllBinary.getXP(layer), shape[(2 % Int32) + 1]), minX), jSub(jSub(maxX, AllBinary.getXP(layer)), shape[(0 % Int32) + 1]), jSub(jAdd(AllBinary.getYP(layer), shape[(3 % Int32) + 1]), minY), jSub(jSub(maxY, AllBinary.getYP(layer)), shape[(1 % Int32) + 1]))
            end
        else
            AllBinary.resolveOverlap(this, layer, body, jSub(jAdd(x, layer.gdObject.width), minX), maxX - x, jSub(jAdd(y, layer.gdObject.height), minY), maxY - y)
        end
        nothing
end


function resolveOverlap(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), body::jOverloadType(:Motion), left, right, top, bottom)
        left = jAs(Int32, left)
        right = jAs(Int32, right)
        top = jAs(Int32, top)
        bottom = jAs(Int32, bottom)
        local x::Int32 = AllBinary.getXP(layer)
        local y::Int32 = AllBinary.getYP(layer)
        if left <= (0 % Int32) || right <= (0 % Int32) || top <= (0 % Int32) || bottom <= (0 % Int32)
            return
        end
        if Base.min(left, right) < Base.min(top, bottom)
            AllBinary.setPosition(layer, x + ((left < right ? -left : right)), y, AllBinary.getZP(layer))
            body.vx = (0 % Int32)
            body.remainderX = (0 % Int32)
        else
            AllBinary.setPosition(layer, x, y + ((top < bottom ? -top : bottom)), AllBinary.getZP(layer))
            body.vy = (0 % Int32)
            body.remainderY = (0 % Int32)
        end
        AllBinary.updateGDObject(layer, (0 % Int32))
        nothing
end


function ignoreDefaultControls(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), ignore)
        let jO = AllBinary.motion(this, layer); jO.defaultControls = (ignore ? (0 % Int32) : (1 % Int32)); end
        nothing
end


function setting(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), speed, initial)
        initial = jAs(Float64, initial)
        local motion = AllBinary.motion(this, layer)
        local setting::Float64 = (speed ? jConditionalAs(motion.speedSetting, jConditionalType(jFieldType(motion, :speedSetting), jFieldType(motion, :decelerationSetting))) : jConditionalAs(motion.decelerationSetting, jConditionalType(jFieldType(motion, :speedSetting), jFieldType(motion, :decelerationSetting))))
        return (setting < 0.0 ? initial : setting)
end


function configure(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), speed, value)
        value = jAs(Float64, value)
        if speed
            let jO = AllBinary.motion(this, layer); jO.speedSetting = Base.max((0 % Int32), value); end
        else
            let jO = AllBinary.motion(this, layer); jO.decelerationSetting = Base.max((0 % Int32), value); end
        end
        nothing
end


function step(this::GDTopDownMotion, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), elapsed, initialControls, diagonals, defaultSpeed, acceleration, defaultDeceleration, rotate, turnRate, offset, movementOffset)
        elapsed = jAs(Int64, elapsed)
        defaultSpeed = jAs(Float64, defaultSpeed)
        acceleration = jAs(Float64, acceleration)
        defaultDeceleration = jAs(Float64, defaultDeceleration)
        turnRate = jAs(Float64, turnRate)
        offset = jAs(Float64, offset)
        movementOffset = jAs(Float64, movementOffset)
        local body = AllBinary.motion(this, layer)
        local speed::Float64 = (body.speedSetting < (0 % Int32) ? jConditionalAs(defaultSpeed, jConditionalType(Float64, jFieldType(body, :speedSetting))) : jConditionalAs(body.speedSetting, jConditionalType(Float64, jFieldType(body, :speedSetting))))
        local defaults::Bool = (body.defaultControls < (0 % Int32) ? initialControls : body.defaultControls == (1 % Int32))
        local deceleration::Float64 = (body.decelerationSetting < (0 % Int32) ? jConditionalAs(defaultDeceleration, jConditionalType(Float64, jFieldType(body, :decelerationSetting))) : jConditionalAs(body.decelerationSetting, jConditionalType(Float64, jFieldType(body, :decelerationSetting))))
        local dt::Float64 = jMul(Base.max((0 % Int32), elapsed), 0.001)
        local keys::Int32 = body.controls
        body.controls = (0 % Int32)
        local x::Int32 = (((keys & (2 % Int32)) != (0 % Int32) || defaults && AllBinary.held(state, "Right") ? (1 % Int32) : (0 % Int32))) - (((keys & (1 % Int32)) != (0 % Int32) || defaults && AllBinary.held(state, "Left") ? (1 % Int32) : (0 % Int32)))
        local y::Int32 = (!diagonals && x != (0 % Int32) ? (0 % Int32) : (((keys & (8 % Int32)) != (0 % Int32) || defaults && AllBinary.held(state, "Down") ? (1 % Int32) : (0 % Int32))) - (((keys & (4 % Int32)) != (0 % Int32) || defaults && AllBinary.held(state, "Up") ? (1 % Int32) : (0 % Int32))))
        local grid::Bool = body.cellSize > (0 % Int32) && movementOffset == 0.0
        local brakeX::Bool = grid && x == (0 % Int32) && Base.abs(body.vx) > 0.00001
        local brakeY::Bool = grid && y == (0 % Int32) && Base.abs(body.vy) > 0.00001
        if brakeX && !body.brakingX
            body.targetX = AllBinary.stoppingCell(GDTopDownMotion, AllBinary.getXP(layer), body.vx, deceleration, body.cellSize, body.offsetX)
        end
        if brakeY && !body.brakingY
            body.targetY = AllBinary.stoppingCell(GDTopDownMotion, AllBinary.getYP(layer), body.vy, deceleration, body.cellSize, body.offsetY)
        end
        body.brakingX = brakeX
        body.brakingY = brakeY
        local active::Bool = x != (0 % Int32) || y != (0 % Int32)
        local heading::Float64 = jMath_atan2(y, x) + jMath_toRadians(movementOffset)
        local goalX::Float64 = (active ? speed * jMath_cos(heading) : 0.0)
        local goalY::Float64 = (active ? speed * jMath_sin(heading) : 0.0)
        local difference::Float64 = jMath_hypot(jSub(goalX, body.vx), jSub(goalY, body.vy))
        local limit::Float64 = dt * ((active ? acceleration : deceleration))
        if difference <= limit
            body.vx = goalX
            body.vy = goalY
        else
            body.vx = jCompound(jAdd, body.vx, jDivide(jMul((jSub(goalX, body.vx)), limit), difference))
            body.vy = jCompound(jAdd, body.vy, jDivide(jMul((jSub(goalY, body.vy)), limit), difference))
        end
        if brakeX
            body.vx = AllBinary.arrivalVelocity(GDTopDownMotion, jSub(body.targetX, AllBinary.getXP(layer)), speed, deceleration, dt)
            if !diagonals
                body.vy = (0 % Int32)
            end
        end
        if brakeY
            body.vy = AllBinary.arrivalVelocity(GDTopDownMotion, jSub(body.targetY, AllBinary.getYP(layer)), speed, deceleration, dt)
            if !diagonals
                body.vx = (0 % Int32)
            end
        end
        if !AllBinary.moving(this, layer)
            AllBinary.clear(body.barriers)
            return
        end
        body.movementAngle = jMath_toDegrees(jMath_atan2(body.vy, body.vx))
        if body.pixelIsometric
            local projected::Float64 = jMath_sqrt(0.5) * dt
            body.remainderX = jCompound(jAdd, body.remainderX, jMul((jSub(body.vx, body.vy)), projected))
            body.remainderY = jCompound(jAdd, body.remainderY, jMul(jMul((jAdd(body.vx, body.vy)), projected), 0.5))
        else
            body.remainderX = jCompound(jAdd, body.remainderX, jMul(body.vx, dt))
            body.remainderY = jCompound(jAdd, body.remainderY, jMul(body.vy, dt))
        end
        local dx::Int32 = jNarrow(Int32, body.remainderX)
        local dy::Int32 = jNarrow(Int32, body.remainderY)
        body.remainderX = jCompound(jSub, body.remainderX, dx)
        body.remainderY = jCompound(jSub, body.remainderY, dy)
        if rotate
            local diff::Float64 = jMath_IEEEremainder(jSub(jMath_toDegrees(jMath_atan2(body.vy, body.vx)) + offset, AllBinary.Angle(layer.gdObject)), (360 % Int32))
            body.remainderAngle = jCompound(jAdd, body.remainderAngle, Base.max(-turnRate * dt, Base.min(diff, turnRate * dt)))
            local change::Int32 = jNarrow(Int32, body.remainderAngle)
            body.remainderAngle = jCompound(jSub, body.remainderAngle, change)
            if change != (0 % Int32)
                AllBinary.setAngle(layer.gdObject, jNarrow(Int16, (jAdd(AllBinary.Angle(layer.gdObject), change))), layer)
            end
        end
        if brakeX && jAdd(AllBinary.getXP(layer), dx) == body.targetX
            body.vx = (0 % Int32)
            body.remainderX = (0 % Int32)
        end
        if brakeY && jAdd(AllBinary.getYP(layer), dy) == body.targetY
            body.vy = (0 % Int32)
            body.remainderY = (0 % Int32)
        end
        local nextX::Int32 = jAdd(AllBinary.getXP(layer), dx)
        local nextY::Int32 = jAdd(AllBinary.getYP(layer), dy)
        if body.navigationCollision && !AllBinary.traversable(state.navigation, nextX, nextY)
            if AllBinary.traversable(state.navigation, nextX, AllBinary.getYP(layer))
                nextY = AllBinary.getYP(layer)
            elseif AllBinary.traversable(state.navigation, AllBinary.getXP(layer), nextY)
                nextX = AllBinary.getXP(layer)
            else
                nextX = AllBinary.getXP(layer)
                nextY = AllBinary.getYP(layer)
            end
        end
        body.navigationCollision = false
        AllBinary.setPosition(layer, nextX, nextY, AllBinary.getZP(layer))
        AllBinary.updateGDObject(layer, elapsed)
        for barrier in jIterable(body.barriers)
            if !AllBinary.isDestroyed(barrier)
                AllBinary.pushOut(this, layer, barrier, body)
            end
        end
        AllBinary.clear(body.barriers)
        nothing
end

mutable struct Motion <: JObject
    vx::Float64
    vy::Float64
    remainderX::Float64
    remainderY::Float64
    remainderAngle::Float64
    movementAngle::Float64
    speedSetting::Float64
    decelerationSetting::Float64
    defaultControls::Int32
    controls::Int32
    cellSize::Int32
    offsetX::Int32
    offsetY::Int32
    brakingX::Bool
    brakingY::Bool
    pixelIsometric::Bool
    navigationCollision::Bool
    targetX::Int32
    targetY::Int32
    barriers::Any
    Motion() = new(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, false, false, false, Int32(0), Int32(0), nothing)
end


function initFieldsMotion(this::Motion)
        
        
        
        
        
        
        this.speedSetting = Float64(-(1 % Int32))
        this.decelerationSetting = Float64(-(1 % Int32))
        this.defaultControls = -(1 % Int32)
        
        
        
        
        
        
        
        
        
        
        this.barriers = AllBinary.newArrayList()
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

