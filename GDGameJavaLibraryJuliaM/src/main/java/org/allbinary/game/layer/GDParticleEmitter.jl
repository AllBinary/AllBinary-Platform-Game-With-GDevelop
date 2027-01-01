# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.Arrays
# java-import java.util.Random
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# Software particles in scene coordinates. Active particles occupy the start of the array. 
mutable struct GDParticleEmitter <: JObject
    particles_pGDParticleEmitter::Any
    random_pGDParticleEmitter::Any
    count_pGDParticleEmitter::Int32
    remaining_pGDParticleEmitter::Int32
    credit_pGDParticleEmitter::Float64
    flow_pGDParticleEmitter::Float64
    autoDestroy_pGDParticleEmitter::Bool
    radius_pGDParticleEmitter::Float64
    angle_pGDParticleEmitter::Float64
    arc_pGDParticleEmitter::Float64
    force_pGDParticleEmitter::Float64
    forceRange_pGDParticleEmitter::Float64
    lifetime_pGDParticleEmitter::Float64
    lifeRange_pGDParticleEmitter::Float64
    gravityX_pGDParticleEmitter::Float64
    gravityY_pGDParticleEmitter::Float64
    start_pGDParticleEmitter::Any
    end__pGDParticleEmitter::Any
    additive_pGDParticleEmitter::Bool
    line_pGDParticleEmitter::Bool
    width_pGDParticleEmitter::Float64
    height_pGDParticleEmitter::Float64
    initialSize_pGDParticleEmitter::Float64
    sizeChange_pGDParticleEmitter::Float64
    texture_pGDParticleEmitter::Any
    textureWidth_pGDParticleEmitter::Int32
    textureHeight_pGDParticleEmitter::Int32
    pixels_pGDParticleEmitter::Any
    disk_pGDParticleEmitter::Bool
    minSpin_pGDParticleEmitter::Float64
    spinRange_pGDParticleEmitter::Float64
    GDParticleEmitter() = new(nothing, nothing, Int32(0), Int32(0), 0.0, 0.0, false, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, nothing, nothing, false, false, 0.0, 0.0, 0.0, 0.0, nothing, Int32(0), Int32(0), nothing, false, 0.0, 0.0)
end


function initFieldsGDParticleEmitter(this::GDParticleEmitter)
    
    this.random_pGDParticleEmitter = AllBinary.newRandom()
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.texture_pGDParticleEmitter = Int32[-(1 % Int32)]
    this.textureWidth_pGDParticleEmitter = (1 % Int32)
    this.textureHeight_pGDParticleEmitter = (1 % Int32)
    this.pixels_pGDParticleEmitter = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    nothing
end


function initGDParticleEmitter(this::GDParticleEmitter, capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end_, additive, line, width, height, initialSize, finalSize, resource)
        capacity = jAs(Int32, capacity)
        flow = jAs(Float64, flow)
        radius = jAs(Float64, radius)
        fromAngle = jAs(Float64, fromAngle)
        toAngle = jAs(Float64, toAngle)
        minForce = jAs(Float64, minForce)
        maxForce = jAs(Float64, maxForce)
        minLife = jAs(Float64, minLife)
        maxLife = jAs(Float64, maxLife)
        gravityX = jAs(Float64, gravityX)
        gravityY = jAs(Float64, gravityY)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        initialSize = jAs(Float64, initialSize)
        finalSize = jAs(Float64, finalSize)
        initFieldsGDParticleEmitter(this)
        this.particles_pGDParticleEmitter = jNewArray(Any, Base.max((1 % Int32), capacity), nothing)
        this.flow_pGDParticleEmitter = flow
        this.autoDestroy_pGDParticleEmitter = autoDestroy
        this.radius_pGDParticleEmitter = radius
        this.angle_pGDParticleEmitter = fromAngle
        this.arc_pGDParticleEmitter = toAngle - fromAngle
        this.force_pGDParticleEmitter = minForce
        this.forceRange_pGDParticleEmitter = maxForce - minForce
        this.lifetime_pGDParticleEmitter = minLife
        this.lifeRange_pGDParticleEmitter = maxLife - minLife
        this.gravityX_pGDParticleEmitter = gravityX
        this.gravityY_pGDParticleEmitter = gravityY
        this.start_pGDParticleEmitter = start
        this.end__pGDParticleEmitter = end_
        this.additive_pGDParticleEmitter = additive
        this.line_pGDParticleEmitter = line
        this.width_pGDParticleEmitter = width
        this.height_pGDParticleEmitter = height
        this.initialSize_pGDParticleEmitter = initialSize * 0.01
        this.sizeChange_pGDParticleEmitter = (finalSize - initialSize) * 0.01
        if !line && !Base.isempty(resource)
            local image = AllBinary.load(GDWorldImage, resource)
            this.textureWidth_pGDParticleEmitter = AllBinary.getWidth(image)
            this.textureHeight_pGDParticleEmitter = AllBinary.getHeight(image)
            this.texture_pGDParticleEmitter = jNewArray(Int32, this.textureWidth_pGDParticleEmitter * this.textureHeight_pGDParticleEmitter, Int32(0))
            AllBinary.getRGB(image, this.texture_pGDParticleEmitter, (0 % Int32), this.textureWidth_pGDParticleEmitter, (0 % Int32), (0 % Int32), this.textureWidth_pGDParticleEmitter, this.textureHeight_pGDParticleEmitter)
        end
        this.remaining_pGDParticleEmitter = tank
        nothing
end

function newGDParticleEmitter(capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end_, additive, line, width, height, initialSize, finalSize, resource)
    initializeJavaClass(GDParticleEmitter)
    this = GDParticleEmitter()
    initGDParticleEmitter(this, capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end_, additive, line, width, height, initialSize, finalSize, resource)
    this
end


function configureRendering(this::GDParticleEmitter, disk, minSpin, maxSpin)
        minSpin = jAs(Float64, minSpin)
        maxSpin = jAs(Float64, maxSpin)
        this.disk_pGDParticleEmitter = disk
        this.minSpin_pGDParticleEmitter = jMath_toRadians(minSpin)
        this.spinRange_pGDParticleEmitter = jMath_toRadians(maxSpin - minSpin)
        nothing
end


function size(this::GDParticleEmitter)
        return this.count_pGDParticleEmitter
end


function emit(this::GDParticleEmitter)
        if this.particles_pGDParticleEmitter[this.count_pGDParticleEmitter + 1] === nothing
            let jA = this.particles_pGDParticleEmitter, jI = this.count_pGDParticleEmitter; jA[jI + 1] = AllBinary.newParticle(); end
        end
        local particle = this.particles_pGDParticleEmitter[(let old = this.count_pGDParticleEmitter; this.count_pGDParticleEmitter += Int32(1); old end) + 1]
        local direction::Float64 = jMath_toRadians(this.angle_pGDParticleEmitter + this.arc_pGDParticleEmitter * AllBinary.nextDouble(this.random_pGDParticleEmitter))
        local speed::Float64 = this.force_pGDParticleEmitter + this.forceRange_pGDParticleEmitter * AllBinary.nextDouble(this.random_pGDParticleEmitter)
        local distance::Float64 = this.radius_pGDParticleEmitter * jMath_sqrt(AllBinary.nextDouble(this.random_pGDParticleEmitter))
        local bearing::Float64 = AllBinary.nextDouble(this.random_pGDParticleEmitter) * 2.0 * staticGet_PI(Math)
        particle.x = distance * jMath_cos(bearing)
        particle.y = distance * jMath_sin(bearing)
        particle.vx = speed * jMath_cos(direction)
        particle.vy = speed * jMath_sin(direction)
        particle.age = (0 % Int32)
        particle.spin = this.minSpin_pGDParticleEmitter + this.spinRange_pGDParticleEmitter * AllBinary.nextDouble(this.random_pGDParticleEmitter)
        particle.bearing = direction
        particle.life = Base.max(0.001, this.lifetime_pGDParticleEmitter + this.lifeRange_pGDParticleEmitter * AllBinary.nextDouble(this.random_pGDParticleEmitter))
        if this.remaining_pGDParticleEmitter > (0 % Int32)
            this.remaining_pGDParticleEmitter -= Int32(1)
        end
        nothing
end


function step(this::GDParticleEmitter, elapsed)
        elapsed = jAs(Int64, elapsed)
        local seconds::Float64 = Float64(elapsed) * 0.001
        let
            local i::Int32 = this.count_pGDParticleEmitter - (1 % Int32)
            while i >= (0 % Int32)
            local particle = this.particles_pGDParticleEmitter[i + 1]
            particle.age = jCompound(jAdd, particle.age, seconds)
            if particle.age >= particle.life
                this.particles_pGDParticleEmitter[i + 1] = this.particles_pGDParticleEmitter[(this.count_pGDParticleEmitter -= Int32(1)) + 1]
                this.particles_pGDParticleEmitter[this.count_pGDParticleEmitter + 1] = particle
                @goto jNext1
            end
            particle.x = jCompound(jAdd, particle.x, jMul((jAdd(particle.vx, this.gravityX_pGDParticleEmitter * seconds * 0.5)), seconds))
            particle.y = jCompound(jAdd, particle.y, jMul((jAdd(particle.vy, this.gravityY_pGDParticleEmitter * seconds * 0.5)), seconds))
            particle.vx = jCompound(jAdd, particle.vx, this.gravityX_pGDParticleEmitter * seconds)
            particle.vy = jCompound(jAdd, particle.vy, this.gravityY_pGDParticleEmitter * seconds)
                @label jNext1
                i -= Int32(1)
            end
        end
        this.credit_pGDParticleEmitter += (this.flow_pGDParticleEmitter < 0.0 ? Float64(jArrayLength(this.particles_pGDParticleEmitter)) : this.flow_pGDParticleEmitter * seconds)
        local requested::Int32 = (jToInt32(this.credit_pGDParticleEmitter) % Int32)
        this.credit_pGDParticleEmitter -= Float64(requested)
        let
            i = (0 % Int32)
            while i < requested && this.remaining_pGDParticleEmitter != (0 % Int32) && this.count_pGDParticleEmitter < jArrayLength(this.particles_pGDParticleEmitter)
            AllBinary.emit(this)
                i += Int32(1)
            end
        end
        return this.autoDestroy_pGDParticleEmitter && this.remaining_pGDParticleEmitter == (0 % Int32) && this.count_pGDParticleEmitter == (0 % Int32)
end


function channel(this::GDParticleEmitter, index, t)
        t = jAs(Float64, t)
        return jAs(Int32, Base.max((0 % Int32), Base.min((255 % Int32), (jToInt32((Float64(this.start_pGDParticleEmitter[index + 1]) + Float64((this.end__pGDParticleEmitter[index + 1] - this.start_pGDParticleEmitter[index + 1])) * t)) % Int32))))
end


function blend(this::GDParticleEmitter, index, alpha, red, green, blue)
        alpha = jAs(Int32, alpha)
        red = jAs(Int32, red)
        green = jAs(Int32, green)
        blue = jAs(Int32, blue)
        if alpha == (0 % Int32)
            return
        end
        local previous::Int32 = this.pixels_pGDParticleEmitter[index + 1]
        local weight::Int32 = (this.additive_pGDParticleEmitter ? (255 % Int32) : (255 % Int32) - alpha)
        local a::Int32 = Base.min((255 % Int32), alpha + jDivide((previous >>> (24 % Int32)) * weight, (255 % Int32)))
        local r::Int32 = Base.min((255 % Int32), jDivide((red * alpha + ((previous >>> (16 % Int32)) & (255 % Int32)) * weight), (255 % Int32)))
        local g::Int32 = Base.min((255 % Int32), jDivide((green * alpha + ((previous >>> (8 % Int32)) & (255 % Int32)) * weight), (255 % Int32)))
        local b::Int32 = Base.min((255 % Int32), jDivide((blue * alpha + (previous & (255 % Int32)) * weight), (255 % Int32)))
        this.pixels_pGDParticleEmitter[index + 1] = (a << (24 % Int32)) | (r << (16 % Int32)) | (g << (8 % Int32)) | b
        nothing
end


function paint(this::GDParticleEmitter, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if this.count_pGDParticleEmitter == (0 % Int32)
            return
        end
        local left::Int32 = staticGet_MAX_VALUE(Integer)
        local top::Int32 = staticGet_MAX_VALUE(Integer)
        local right::Int32 = staticGet_MIN_VALUE(Integer)
        local bottom::Int32 = staticGet_MIN_VALUE(Integer)
        local pad::Int32 = (2 % Int32) + (jToInt32(jMath_ceil(jMul((this.width_pGDParticleEmitter + this.height_pGDParticleEmitter), Base.max(this.initialSize_pGDParticleEmitter, this.initialSize_pGDParticleEmitter + this.sizeChange_pGDParticleEmitter)))) % Int32)
        let
            local i::Int32 = (0 % Int32)
            while i < this.count_pGDParticleEmitter
            local p = this.particles_pGDParticleEmitter[i + 1]
            left = Base.min(left, jNarrow(Int32, p.x) - pad)
            right = Base.max(right, jNarrow(Int32, p.x) + pad)
            top = Base.min(top, jNarrow(Int32, p.y) - pad)
            bottom = Base.max(bottom, jNarrow(Int32, p.y) + pad)
                i += Int32(1)
            end
        end
        left = Base.max(left, jSub(AllBinary.getClipX(graphics), x))
        top = Base.max(top, jSub(AllBinary.getClipY(graphics), y))
        right = Base.min(right, jSub(jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)), x))
        bottom = Base.min(bottom, jSub(jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)), y))
        local stride::Int32 = right - left
        local rows::Int32 = bottom - top
        if stride <= (0 % Int32) || rows <= (0 % Int32)
            return
        end
        local length::Int32 = stride * rows
        if jArrayLength(this.pixels_pGDParticleEmitter) < length
            this.pixels_pGDParticleEmitter = jNewArray(Int32, length + jDivide(length, (4 % Int32)), Int32(0))
        end
        AllBinary.fill(Arrays, this.pixels_pGDParticleEmitter, (0 % Int32), length, (0 % Int32))
        let
            i = (0 % Int32)
            while i < this.count_pGDParticleEmitter
            p = this.particles_pGDParticleEmitter[i + 1]
            local t::Float64 = jDivide(p.age, p.life)
            local alpha::Int32 = AllBinary.channel(this, (3 % Int32), t)
            local red::Int32 = AllBinary.channel(this, (0 % Int32), t)
            local green::Int32 = AllBinary.channel(this, (1 % Int32), t)
            local blue::Int32 = AllBinary.channel(this, (2 % Int32), t)
            local scale::Float64 = this.initialSize_pGDParticleEmitter + t * this.sizeChange_pGDParticleEmitter
            local w::Int32 = Base.max((1 % Int32), jNarrow(Int32, jMath_round(this.width_pGDParticleEmitter * scale)))
            local h::Int32 = Base.max((1 % Int32), jNarrow(Int32, jMath_round(this.height_pGDParticleEmitter * scale)))
            local cx::Int32 = jNarrow(Int32, jMath_round(p.x)) - left
            local cy::Int32 = jNarrow(Int32, jMath_round(p.y)) - top
            if this.disk_pGDParticleEmitter
                let
                    dy = jAs(Int32, Base.max(-w, -cy))
                    while dy <= Base.min(w, rows - (1 % Int32) - cy)
                    local extent::Int32 = (jToInt32(jMath_sqrt(Float64(w) * Float64(w) - Float64(dy) * Float64(dy))) % Int32)
                    let
                        dx = jAs(Int32, Base.max(-extent, -cx))
                        while dx <= Base.min(extent, stride - (1 % Int32) - cx)
                        AllBinary.blend(this, (cy + dy) * stride + cx + dx, alpha, red, green, blue)
                            dx += Int32(1)
                        end
                    end
                        dy += Int32(1)
                    end
                end
            elseif this.line_pGDParticleEmitter
                local direction::Float64 = (p.spin == (0 % Int32) && (p.vx != (0 % Int32) || p.vy != (0 % Int32)) ? jMath_atan2(p.vy, p.vx) : jAdd(p.bearing, jMul(p.age, p.spin)))
                cos = jMath_cos(direction)
                sin = jMath_sin(direction)
                let
                    local j::Int32 = jDivide(-w, (2 % Int32))
                    while j < w - jDivide(w, (2 % Int32))
                    let
                        local k::Int32 = jDivide(-h, (2 % Int32))
                        while k < h - jDivide(h, (2 % Int32))
                        px = cx + jNarrow(Int32, jMath_round(cos * Float64(j) - sin * Float64(k)))
                        py = cy + jNarrow(Int32, jMath_round(sin * Float64(j) + cos * Float64(k)))
                        if px >= (0 % Int32) && py >= (0 % Int32) && px < stride && py < rows
                            AllBinary.blend(this, py * stride + px, alpha, red, green, blue)
                        end
                            k += Int32(1)
                        end
                    end
                        j += Int32(1)
                    end
                end
            elseif p.spin != (0 % Int32)
                local cos::Float64 = jMath_cos(jMul(p.age, p.spin))
                local sin::Float64 = jMath_sin(jMul(p.age, p.spin))
                local radius::Int32 = (jToInt32(jMath_ceil(jDivide(jMath_hypot(w, h), 2.0))) % Int32)
                let
                    py = jAs(Int32, Base.max((0 % Int32), cy - radius))
                    while py < Base.min(rows, cy + radius)
                    let
                        px = jAs(Int32, Base.max((0 % Int32), cx - radius))
                        while px < Base.min(stride, cx + radius)
                        local dx = Float64(px - cx) + 0.5
                        local dy = Float64(py - cy) + 0.5
                        local sx::Int32 = (jToInt32(jMath_floor((0.5 + jDivide((dx * cos + dy * sin), Float64(w))) * Float64(this.textureWidth_pGDParticleEmitter))) % Int32)
                        sy = (jToInt32(jMath_floor((0.5 + jDivide((dy * cos - dx * sin), Float64(h))) * Float64(this.textureHeight_pGDParticleEmitter))) % Int32)
                        if sx < (0 % Int32) || sy < (0 % Int32) || sx >= this.textureWidth_pGDParticleEmitter || sy >= this.textureHeight_pGDParticleEmitter
                            @goto jNext8
                        end
                        sample = this.texture_pGDParticleEmitter[sy * this.textureWidth_pGDParticleEmitter + sx + 1]
                        AllBinary.blend(this, py * stride + px, jDivide(alpha * (sample >>> (24 % Int32)), (255 % Int32)), jDivide(red * ((sample >>> (16 % Int32)) & (255 % Int32)), (255 % Int32)), jDivide(green * ((sample >>> (8 % Int32)) & (255 % Int32)), (255 % Int32)), jDivide(blue * (sample & (255 % Int32)), (255 % Int32)))
                            @label jNext8
                            px += Int32(1)
                        end
                    end
                        py += Int32(1)
                    end
                end
            else
                local ox::Int32 = cx - jDivide(w, (2 % Int32))
                local oy::Int32 = cy - jDivide(h, (2 % Int32))
                let
                    local py::Int32 = Base.max((0 % Int32), oy)
                    while py < Base.min(rows, oy + h)
                    local sy::Int32 = jDivide((py - oy) * this.textureHeight_pGDParticleEmitter, h)
                    let
                        local px::Int32 = Base.max((0 % Int32), ox)
                        while px < Base.min(stride, ox + w)
                        local sample::Int32 = this.texture_pGDParticleEmitter[sy * this.textureWidth_pGDParticleEmitter + jDivide((px - ox) * this.textureWidth_pGDParticleEmitter, w) + 1]
                        AllBinary.blend(this, py * stride + px, jDivide(alpha * (sample >>> (24 % Int32)), (255 % Int32)), jDivide(red * ((sample >>> (16 % Int32)) & (255 % Int32)), (255 % Int32)), jDivide(green * ((sample >>> (8 % Int32)) & (255 % Int32)), (255 % Int32)), jDivide(blue * (sample & (255 % Int32)), (255 % Int32)))
                            px += Int32(1)
                        end
                    end
                        py += Int32(1)
                    end
                end
            end
                i += Int32(1)
            end
        end
        let
            i = (0 % Int32)
            while i < length
            local pixel::Int32 = this.pixels_pGDParticleEmitter[i + 1]
            alpha = pixel >>> (24 % Int32)
            if alpha > (0 % Int32) && alpha < (255 % Int32)
                this.pixels_pGDParticleEmitter[i + 1] = (alpha << (24 % Int32)) | ((jDivide(((pixel >>> (16 % Int32)) & (255 % Int32)) * (255 % Int32), alpha)) << (16 % Int32)) | ((jDivide(((pixel >>> (8 % Int32)) & (255 % Int32)) * (255 % Int32), alpha)) << (8 % Int32)) | (jDivide((pixel & (255 % Int32)) * (255 % Int32), alpha))
            end
                i += Int32(1)
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDParticleEmitter, (0 % Int32), stride, x + left, y + top, stride, rows, true)
        nothing
end

mutable struct Particle <: JObject
    x::Float64
    y::Float64
    vx::Float64
    vy::Float64
    age::Float64
    life::Float64
    spin::Float64
    bearing::Float64
    Particle() = new(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)
end


function initFieldsParticle(this::Particle)
        
        
        
        
        
        
        
        
    nothing
end

function initParticle(this::Particle)
    initFieldsParticle(this)
end

function newParticle()
    this = Particle()
    initParticle(this)
    this
end

