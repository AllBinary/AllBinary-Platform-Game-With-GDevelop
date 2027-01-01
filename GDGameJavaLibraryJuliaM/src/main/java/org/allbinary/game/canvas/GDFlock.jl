# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.IdentityHashMap
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject
# java-import org.allbinary.util.BasicArrayList

# Integrates one flock per object collection. All steering uses the same pre-step positions. 
mutable struct GDFlock <: JObject
    flock_pGDFlock::Any
    stepped_pGDFlock::Any
    birds_pGDFlock::Any
    GDFlock() = new(nothing, nothing, nothing)
end


function initFieldsGDFlock(this::GDFlock)
    this.flock_pGDFlock = AllBinary.newWeakHashMap()
    this.stepped_pGDFlock = AllBinary.newIdentityHashMap()
    this.birds_pGDFlock = jNewArray(Any, (0 % Int32), nothing)
    nothing
end

function initGDFlock(this::GDFlock)
    initFieldsGDFlock(this)
end

function newGDFlock()
    this = GDFlock()
    initGDFlock(this)
    this
end


function bird(this::GDFlock, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.flock_pGDFlock, layer)
            local bird = AllBinary.newBird()
            bird.x = AllBinary.getXP(layer)
            bird.y = AllBinary.getYP(layer)
            AllBinary.put(this.flock_pGDFlock, layer, bird)
        end
        return AllBinary.get(this.flock_pGDFlock, layer)
end


function set(this::GDFlock, layer::jOverloadType(:GDGameLayer), key, value)
        value = jAs(Float64, value)
        local bird = AllBinary.bird(this, layer)
        bird.changed = jCompound((|), bird.changed, AllBinary.settingMask(GDFlock, key))
        AllBinary.apply(GDFlock, bird, key, value)
        nothing
end


function settingMask(::Type{GDFlock}, key)
        let selector = key
            if selector == "MaxSpeed"
                return (1 % Int32)
            elseif selector == "MaxAcceleration"
                return (2 % Int32)
            elseif selector == "AlignmentWeight"
                return (4 % Int32)
            elseif selector == "SeparationWeight"
                return (8 % Int32)
            elseif selector == "CohesionWeight"
                return (16 % Int32)
            elseif selector == "AlignmentRadius"
                return (32 % Int32)
            elseif selector == "SeparationRadius"
                return (64 % Int32)
            elseif selector == "CohesionRadius"
                return (128 % Int32)
            else
                return (0 % Int32)
            end
        end
end


function needsConfiguration(this::GDFlock, layer::jOverloadType(:GDGameLayer))
        return !AllBinary.bird(this, layer).configured
end


function initial(this::GDFlock, layer::jOverloadType(:GDGameLayer), key, value)
        value = jAs(Float64, value)
        local bird = AllBinary.bird(this, layer)
        if (bird.changed & AllBinary.settingMask(GDFlock, key)) == (0 % Int32)
            AllBinary.apply(GDFlock, bird, key, value)
        end
        nothing
end


function apply(::Type{GDFlock}, bird::jOverloadType(:Bird), key, value)
        value = jAs(Float64, value)
        let selector = key
            if selector == "MaxSpeed"
                bird.speed = Base.max((0 % Int32), value)
                nothing
            elseif selector == "MaxAcceleration"
                bird.acceleration = Base.max((0 % Int32), value)
                nothing
            elseif selector == "AlignmentWeight"
                bird.alignment = value
                nothing
            elseif selector == "SeparationWeight"
                bird.separation = value
                nothing
            elseif selector == "CohesionWeight"
                bird.cohesion = value
                nothing
            elseif selector == "AlignmentRadius"
                bird.alignmentRadius = Base.max((0 % Int32), value)
                nothing
            elseif selector == "SeparationRadius"
                bird.separationRadius = Base.max((0 % Int32), value)
                nothing
            elseif selector == "CohesionRadius"
                bird.cohesionRadius = Base.max((0 % Int32), value)
                nothing
            end
        end
        nothing
end


function seek(this::GDFlock, layer::jOverloadType(:GDGameLayer), target::jOverloadType(:GDGameLayer), weight)
        weight = jAs(Float64, weight)
        AllBinary.seek(this, layer, AllBinary.CenterX(target.gdObject), AllBinary.CenterY(target.gdObject), weight)
        nothing
end


function seek(this::GDFlock, layer::jOverloadType(:GDGameLayer), x, y, weight)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        weight = jAs(Float64, weight)
        AllBinary.point(AllBinary.bird(this, layer), jSub(x, AllBinary.CenterX(layer.gdObject)), jSub(y, AllBinary.CenterY(layer.gdObject)), weight)
        nothing
end


function avoid(this::GDFlock, layer::jOverloadType(:GDGameLayer), x, y, radius, weight)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        radius = jAs(Float64, radius)
        weight = jAs(Float64, weight)
        local bird = AllBinary.bird(this, layer)
        local speed::Float64 = jMath_hypot(bird.vx, bird.vy)
        if speed == 0.0 || radius <= 0.0
            return
        end
        local dx::Float64 = jSub(x, AllBinary.CenterX(layer.gdObject))
        local dy::Float64 = jSub(y, AllBinary.CenterY(layer.gdObject))
        local distance::Float64 = jDivide((jSub(jMul(bird.vy, dx), jMul(bird.vx, dy))), speed)
        if distance > 0.0 && distance < radius
            AllBinary.point(bird, -dy, dx, weight)
        elseif distance < 0.0 && distance > -radius
            AllBinary.point(bird, dy, -dx, weight)
        end
        nothing
end


function step(this::GDFlock, layers::jOverloadType(:BasicArrayList), frame, elapsed, rotate)
        frame = jAs(Int64, frame)
        elapsed = jAs(Int64, elapsed)
        if AllBinary.containsKey(this.stepped_pGDFlock, layers) && AllBinary.get(this.stepped_pGDFlock, layers) == frame
            return
        end
        AllBinary.put(this.stepped_pGDFlock, layers, frame)
        local size::Int32 = AllBinary.size(layers)
        if jArrayLength(this.birds_pGDFlock) < size
            this.birds_pGDFlock = jNewArray(Any, size, nothing)
        end
        let
            local i::Int32 = (0 % Int32)
            while i < size
            local layer = (AllBinary.get(layers, i))
            local bird = AllBinary.bird(this, layer)
            if AllBinary.getXP(layer) != jMath_round(bird.x)
                bird.x = AllBinary.getXP(layer)
            end
            if AllBinary.getYP(layer) != jMath_round(bird.y)
                bird.y = AllBinary.getYP(layer)
            end
            bird.rotate = rotate
            bird.configured = true
            this.birds_pGDFlock[i + 1] = bird
                i += Int32(1)
            end
        end
        let
            i = (0 % Int32)
            while i < size
            AllBinary.steer(this.birds_pGDFlock[i + 1], this.birds_pGDFlock, size)
                i += Int32(1)
            end
        end
        local seconds::Float64 = jMul(Base.max((0 % Int32), elapsed), 0.001)
        let
            i = (0 % Int32)
            while i < size
            AllBinary.move(this.birds_pGDFlock[i + 1], (AllBinary.get(layers, i)), seconds)
                i += Int32(1)
            end
        end
        nothing
end


function remove(this::GDFlock, layer::jOverloadType(:GDGameLayer))
        AllBinary.remove(this.flock_pGDFlock, layer)
        nothing
end


function clear(this::GDFlock)
        AllBinary.clear(this.flock_pGDFlock)
        AllBinary.clear(this.stepped_pGDFlock)
        this.birds_pGDFlock = jNewArray(Any, (0 % Int32), nothing)
        nothing
end

mutable struct Bird <: JObject
    x::Float64
    y::Float64
    vx::Float64
    vy::Float64
    ax::Float64
    ay::Float64
    requestX::Float64
    requestY::Float64
    speed::Float64
    acceleration::Float64
    cohesion::Float64
    separation::Float64
    alignment::Float64
    cohesionRadius::Float64
    separationRadius::Float64
    alignmentRadius::Float64
    rotate::Bool
    configured::Bool
    changed::Int32
    Bird() = new(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, false, false, Int32(0))
end


function initFieldsBird(this::Bird)
        
        
        
        
        
        
        
        
        this.speed = 360.0
        this.acceleration = 360.0
        this.cohesion = 1.0
        this.separation = 10.0
        this.alignment = 1.0
        this.cohesionRadius = 64.0
        this.separationRadius = 32.0
        this.alignmentRadius = 48.0
        this.rotate = true
        
        
    nothing
end

function initBird(this::Bird)
    initFieldsBird(this)
end

function newBird()
    this = Bird()
    initBird(this)
    this
end
    

function point(this::Bird, dx, dy, weight)
        dx = jAs(Float64, dx)
        dy = jAs(Float64, dy)
        weight = jAs(Float64, weight)
            local length::Float64 = jMath_hypot(dx, dy)
            if length > 0.0
                this.requestX += jDivide(weight * dx, length)
                this.requestY += jDivide(weight * dy, length)
            end
        nothing
end
    

function steer(this::Bird, neighbors, size)
            local separateX::Float64 = 0.0
            local separateY::Float64 = 0.0
            local alignX::Float64 = 0.0
            local alignY::Float64 = 0.0
            local gatherX::Float64 = 0.0
            local gatherY::Float64 = 0.0
            local close::Float64 = this.separationRadius * this.separationRadius
            local parallel::Float64 = this.alignmentRadius * this.alignmentRadius
            local gather::Float64 = this.cohesionRadius * this.cohesionRadius
            let
                local i::Int32 = (0 % Int32)
                while i < size
                local other = neighbors[i + 1]
                if other === this
                    @goto jNext1
                end
                local dx::Float64 = jSub(other.x, this.x)
                local dy::Float64 = jSub(other.y, this.y)
                local distance::Float64 = dx * dx + dy * dy
                if distance < close && distance > 0.0
                    separateX -= jDivide(dx, distance)
                    separateY -= jDivide(dy, distance)
                end
                if distance < parallel
                    alignX = jCompound(jAdd, alignX, other.vx)
                    alignY = jCompound(jAdd, alignY, other.vy)
                end
                if distance < gather
                    gatherX += dx
                    gatherY += dy
                end
                    @label jNext1
                    i += Int32(1)
                end
            end
            AllBinary.point(this, separateX, separateY, this.separation)
            AllBinary.point(this, alignX, alignY, this.alignment)
            AllBinary.point(this, gatherX, gatherY, this.cohesion)
            local desired::Float64 = jMath_hypot(this.requestX, this.requestY)
            local factor::Float64 = (desired > 0.0 ? jDivide(this.speed, desired) : 0.0)
            this.ax = this.requestX * factor - this.vx
            this.ay = this.requestY * factor - this.vy
            local length::Float64 = jMath_hypot(this.ax, this.ay)
            if length > this.acceleration
                this.ax *= jDivide(this.acceleration, length)
                this.ay *= jDivide(this.acceleration, length)
            end
            this.requestX = 0.0
            this.requestY = 0.0
        nothing
end
    

function move(this::Bird, layer::jOverloadType(:GDGameLayer), seconds)
        seconds = jAs(Float64, seconds)
            local oldX::Float64 = this.vx
            local oldY::Float64 = this.vy
            this.vx += this.ax * seconds
            this.vy += this.ay * seconds
            local length::Float64 = jMath_hypot(this.vx, this.vy)
            if length > this.speed
                this.vx *= jDivide(this.speed, length)
                this.vy *= jDivide(this.speed, length)
            end
            this.x += (oldX + this.vx) * seconds * 0.5
            this.y += (oldY + this.vy) * seconds * 0.5
            local anyType = layer.gdObject
            AllBinary.setX(anyType, jNarrow(Int32, jMath_round(this.x)))
            AllBinary.setY(anyType, jNarrow(Int32, jMath_round(this.y)))
            if this.rotate && length > 0.0
                local heading::Int16 = jNarrow(Int16, jMath_floorMod(jNarrow(Int32, jMath_round(jMath_toDegrees(jMath_atan2(this.vy, this.vx)))), (360 % Int32)))
                if jArrayLength(layer.worldImage) > (0 % Int32)
                    AllBinary.setAngle(anyType, heading)
                else
                    AllBinary.setAngle(anyType, heading, layer)
                end
            end
            AllBinary.updatePosition(layer)
        nothing
end

