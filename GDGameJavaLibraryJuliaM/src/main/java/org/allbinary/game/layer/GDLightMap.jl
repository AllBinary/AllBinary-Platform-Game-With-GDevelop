# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.ArrayList
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.util.BasicArrayList

# Additive colored lights with a polar depth buffer for polygon shadows. 
mutable struct GDLightMap <: JObject
    lights_pGDLightMap::Any
    obstacles_pGDLightMap::Any
    pixels_pGDLightMap::Any
    colors_pGDLightMap::Any
    width_pGDLightMap::Int32
    height_pGDLightMap::Int32
    ambient_pGDLightMap::Int32
    ready_pGDLightMap::Bool
    GDLightMap() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), false)
end

const GDLightMap_NONEValue = Ref{Any}(nothing)
const GDLightMap_NONESet = Ref(false)
function staticGet_NONE(::Type{GDLightMap})
    initializeJavaClass(GDLightMap)
    if !GDLightMap_NONESet[]
        GDLightMap_NONESet[] = true
        GDLightMap_NONEValue[] = AllBinary.newGDLightMap()
    end
    GDLightMap_NONEValue[]
end
function staticSet_NONE(::Type{GDLightMap}, value)
    initializeJavaClass(GDLightMap)
    GDLightMap_NONESet[] = true
    GDLightMap_NONEValue[] = value
end
const GDLightMap_RAYSValue = Ref{Int32}(Int32(0))
const GDLightMap_RAYSSet = Ref(false)
function staticGet_RAYS(::Type{GDLightMap})
    if !GDLightMap_RAYSSet[]
        GDLightMap_RAYSSet[] = true
        GDLightMap_RAYSValue[] = (1024 % Int32)
    end
    GDLightMap_RAYSValue[]
end
function staticSet_RAYS(::Type{GDLightMap}, value)
    initializeJavaClass(GDLightMap)
    GDLightMap_RAYSSet[] = true
    GDLightMap_RAYSValue[] = value
end
const GDLightMap_ANGLEValue = Ref{Float64}(0.0)
const GDLightMap_ANGLESet = Ref(false)
function staticGet_ANGLE(::Type{GDLightMap})
    initializeJavaClass(GDLightMap)
    if !GDLightMap_ANGLESet[]
        GDLightMap_ANGLESet[] = true
        GDLightMap_ANGLEValue[] = jDivide(2.0 * staticGet_PI(Math), Float64(staticGet_RAYS(GDLightMap)))
    end
    GDLightMap_ANGLEValue[]
end
function staticSet_ANGLE(::Type{GDLightMap}, value)
    initializeJavaClass(GDLightMap)
    GDLightMap_ANGLESet[] = true
    GDLightMap_ANGLEValue[] = value
end
const GDLightMap_javaInit = JClassInit()
function initializeJavaClass(::Type{GDLightMap})
    GDLightMap_javaInit.state[] == 2 && return nothing
    jInitialize!(GDLightMap_javaInit, GDLightMap) do
        GDLightMap_NONEValue[] = nothing
        GDLightMap_NONESet[] = true
        GDLightMap_RAYSValue[] = (1024 % Int32)
        GDLightMap_RAYSSet[] = true
        GDLightMap_ANGLEValue[] = 0.0
        GDLightMap_ANGLESet[] = true
        GDLightMap_NONEValue[] = AllBinary.newGDLightMap()
        GDLightMap_RAYSValue[] = (1024 % Int32)
        GDLightMap_ANGLEValue[] = jDivide(2.0 * staticGet_PI(Math), Float64(staticGet_RAYS(GDLightMap)))
    end
    nothing
end


function initFieldsGDLightMap(this::GDLightMap)
    this.lights_pGDLightMap = AllBinary.newArrayList()
    this.obstacles_pGDLightMap = AllBinary.newArrayList()
    this.pixels_pGDLightMap = jNewArray(Int32, (0 % Int32), Int32(0))
    this.colors_pGDLightMap = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    
    nothing
end

function initGDLightMap(this::GDLightMap)
    initFieldsGDLightMap(this)
end

function newGDLightMap()
    initializeJavaClass(GDLightMap)
    this = GDLightMap()
    initGDLightMap(this)
    this
end


function reset(this::GDLightMap)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        this.ready_pGDLightMap = false
        AllBinary.clear(this.lights_pGDLightMap)
        AllBinary.clear(this.obstacles_pGDLightMap)
        this.width_pGDLightMap = (0 % Int32)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function initialized(this::GDLightMap)
        return this.width_pGDLightMap > (0 % Int32)
end


function begin_(this::GDLightMap, width, height, red, green, blue)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        red = jAs(Int32, red)
        green = jAs(Int32, green)
        blue = jAs(Int32, blue)
        this.width_pGDLightMap = width
        this.height_pGDLightMap = height
        this.ambient_pGDLightMap = (red << (16 % Int32)) | (green << (8 % Int32)) | blue
        this.pixels_pGDLightMap = jNewArray(Int32, width * height, Int32(0))
        this.colors_pGDLightMap = jNewArray(Int32, width * height, Int32(0))
        nothing
end


function addLight(this::GDLightMap, layers::jOverloadType(:BasicArrayList), radius, red, green, blue, texture)
        radius = jAs(Int32, radius)
        red = jAs(Int32, red)
        green = jAs(Int32, green)
        blue = jAs(Int32, blue)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if AllBinary.isEmpty(this.lights_pGDLightMap)
                layer.lightMap = this
            end
            AllBinary.add(this.lights_pGDLightMap, AllBinary.newLight(layer, radius, red, green, blue, texture))
                i += Int32(1)
            end
        end
        nothing
end


function addObstacle(this::GDLightMap, layers::jOverloadType(:BasicArrayList), width, height, points)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            AllBinary.add(this.obstacles_pGDLightMap, AllBinary.newObstacle((AllBinary.get(layers, i)), width, height, points))
                i += Int32(1)
            end
        end
        nothing
end


function finish(this::GDLightMap)
        this.ready_pGDLightMap = true
        nothing
end


function paint(this::GDLightMap, graphics::jOverloadType(:Graphics))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if !this.ready_pGDLightMap || this.width_pGDLightMap == (0 % Int32) || !AllBinary.readFrame(AllBinary.getInstance(GDCameraProjection), graphics, this.pixels_pGDLightMap, this.width_pGDLightMap, this.height_pGDLightMap)
            return
        end
        AllBinary.fill(Arrays, this.colors_pGDLightMap, this.ambient_pGDLightMap)
        for obstacle in jIterable(this.obstacles_pGDLightMap)
            AllBinary.update(obstacle)
        end
        for light in jIterable(this.lights_pGDLightMap)
            if !AllBinary.isVisible(light.layer) || !light.layer.sceneLayerVisible
                continue
            end
            local radius::Int32 = light.radius
            AllBinary.fill(Arrays, light.reach, radius * radius)
            for obstacle in jIterable(this.obstacles_pGDLightMap)
                if AllBinary.isVisible(obstacle.layer) && obstacle.layer.sceneLayerVisible
                    AllBinary.shadow(light, obstacle.world)
                end
            end
            local cx::Int32 = AllBinary.getXP(light.layer)
            local cy::Int32 = AllBinary.getYP(light.layer)
            local angle::Int32 = (light.textured ? AllBinary.Angle(light.layer.gdObject) : (0 % Int32))
            local cos::Float64 = jMath_cos(jMath_toRadians(angle))
            local sin::Float64 = jMath_sin(jMath_toRadians(angle))
            local right::Int32 = Base.min(cx + radius, this.width_pGDLightMap)
            local bottom::Int32 = Base.min(cy + radius, this.height_pGDLightMap)
            local left::Int32 = Base.max((0 % Int32), cx - radius)
            let
                local y::Int32 = Base.max((0 % Int32), cy - radius)
                while y < bottom
                local dy::Int32 = y - cy
                local index::Int32 = y * this.width_pGDLightMap + left
                local sample::Int32 = (dy + radius) * radius * (2 % Int32) + left - cx + radius
                let
                    local x::Int32 = left
                    while x < right
                    local dx::Int32 = x - cx
                    local rgb::Int32 = Int32(0)
                    if angle == (0 % Int32)
                        rgb = light.tint[sample + 1]
                    else
                        local u::Int32 = radius + jNarrow(Int32, jMath_round(Float64(dx) * cos + Float64(dy) * sin))
                        local v::Int32 = radius + jNarrow(Int32, jMath_round(Float64(dy) * cos - Float64(dx) * sin))
                        if u < (0 % Int32) || v < (0 % Int32) || u >= radius * (2 % Int32) || v >= radius * (2 % Int32)
                            @goto jNext7
                        end
                        rgb = light.tint[v * radius * (2 % Int32) + u + 1]
                    end
                    if rgb == (0 % Int32) || dx * dx + dy * dy > light.reach[light.ray[sample + 1] + 1]
                        @goto jNext7
                    end
                    local old::Int32 = this.colors_pGDLightMap[index + 1]
                    this.colors_pGDLightMap[index + 1] = (jShl(Base.min((255 % Int32), (old >> (16 % Int32)) + (rgb >> (16 % Int32))), (16 % Int32))) | (jShl(Base.min((255 % Int32), ((old >> (8 % Int32)) & (255 % Int32)) + ((rgb >> (8 % Int32)) & (255 % Int32))), (8 % Int32))) | Base.min((255 % Int32), (old & (255 % Int32)) + (rgb & (255 % Int32)))
                        @label jNext7
                        x += Int32(1)
                        index += Int32(1)
                        sample += Int32(1)
                    end
                end
                    y += Int32(1)
                end
            end
        end
        let
            index = (0 % Int32)
            while index < jArrayLength(this.pixels_pGDLightMap)
            local pixel::Int32 = this.pixels_pGDLightMap[index + 1]
            local color::Int32 = this.colors_pGDLightMap[index + 1]
            this.pixels_pGDLightMap[index + 1] = (0xff000000 % Int32) | ((jDivide(((pixel >> (16 % Int32)) & (255 % Int32)) * (color >> (16 % Int32)), (255 % Int32))) << (16 % Int32)) | ((jDivide(((pixel >> (8 % Int32)) & (255 % Int32)) * ((color >> (8 % Int32)) & (255 % Int32)), (255 % Int32))) << (8 % Int32)) | (jDivide((pixel & (255 % Int32)) * (color & (255 % Int32)), (255 % Int32)))
                index += Int32(1)
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDLightMap, (0 % Int32), this.width_pGDLightMap, (0 % Int32), (0 % Int32), this.width_pGDLightMap, this.height_pGDLightMap, false)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end

mutable struct Light <: JObject
    layer::Any
    textured::Bool
    radius::Int32
    tint::Any
    ray::Any
    reach::Any
    dx::Any
    dy::Any
    Light() = new(nothing, false, Int32(0), nothing, nothing, nothing, nothing, nothing)
end


function initFieldsLight(this::Light)
        
        
        
        
        
        this.reach = jNewArray(Float64, staticGet_RAYS(GDLightMap), 0.0)
        this.dx = jNewArray(Float64, staticGet_RAYS(GDLightMap), 0.0)
        this.dy = jNewArray(Float64, staticGet_RAYS(GDLightMap), 0.0)
    nothing
end
    

function initLight(this::Light, layer::jOverloadType(:GDGameLayer), radius, red, green, blue, texture)
        radius = jAs(Int32, radius)
        red = jAs(Int32, red)
        green = jAs(Int32, green)
        blue = jAs(Int32, blue)
        initFieldsLight(this)
            this.layer = layer
            this.textured = !Base.isempty(texture)
            this.radius = radius
            local side::Int32 = radius * (2 % Int32)
            this.tint = jNewArray(Int32, side * side, Int32(0))
            this.ray = jNewArray(Int16, side * side, Int16(0))
            local width::Int32 = (1 % Int32)
            local height::Int32 = (1 % Int32)
            local source = jArrayLocal(Int32, Int32[-(1 % Int32)])
            if !Base.isempty(texture)
                local image = AllBinary.load(GDWorldImage, texture)
                width = AllBinary.getWidth(image)
                height = AllBinary.getHeight(image)
                source = jNewArray(Int32, width * height, Int32(0))
                AllBinary.getRGB(image, source, (0 % Int32), width, (0 % Int32), (0 % Int32), width, height)
            end
            let
                local i::Int32 = (0 % Int32)
                while i < staticGet_RAYS(GDLightMap)
                this.dx[i + 1] = jMath_cos(Float64(i) * staticGet_ANGLE(GDLightMap))
                this.dy[i + 1] = jMath_sin(Float64(i) * staticGet_ANGLE(GDLightMap))
                    i += Int32(1)
                end
            end
            let
                local y::Int32 = (0 % Int32)
                while y < side
                let
                    local x::Int32 = (0 % Int32)
                    while x < side
                    local index::Int32 = y * side + x
                    local distance::Float64 = jMath_hypot(x - radius, y - radius)
                    if distance >= Float64(radius)
                        @goto jNext11
                    end
                    local angle::Float64 = jMath_atan2(y - radius, x - radius)
                    this.ray[index + 1] = jNarrow(Int16, (jNarrow(Int32, jMath_round(jDivide(angle, staticGet_ANGLE(GDLightMap)))) & (staticGet_RAYS(GDLightMap) - (1 % Int32))))
                    local pixel::Int32 = source[(jDivide(y * height, side)) * width + jDivide(x * width, side) + 1]
                    local strength::Float64 = jDivide((1.0 - jDivide(distance, Float64(radius))) * Float64((pixel >>> (24 % Int32))) * Float64((pixel & (255 % Int32))), 65025.0)
                    this.tint[index + 1] = ((jToInt32((Float64(red) * strength)) % Int32) << (16 % Int32)) | ((jToInt32((Float64(green) * strength)) % Int32) << (8 % Int32)) | (jToInt32((Float64(blue) * strength)) % Int32)
                        @label jNext11
                        x += Int32(1)
                    end
                end
                    y += Int32(1)
                end
            end
        nothing
end

function newLight(layer::jOverloadType(:GDGameLayer), radius, red, green, blue, texture)
    initializeJavaClass(Light)
    this = Light()
    initLight(this, layer, radius, red, green, blue, texture)
    this
end
    

function shadow(this::Light, points)
            local x::Int32 = AllBinary.getXP(this.layer)
            local y::Int32 = AllBinary.getYP(this.layer)
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(points)
                local j::Int32 = (i + (2 % Int32)) % jArrayLength(points)
                local ax::Float64 = points[i + 1] - Float64(x)
                local ay::Float64 = points[i + (1 % Int32) + 1] - Float64(y)
                local ex::Float64 = points[j + 1] - points[i + 1]
                local ey::Float64 = points[j + (1 % Int32) + 1] - points[i + (1 % Int32) + 1]
                local cross::Float64 = ax * ey - ay * ex
                let
                    local rayIndex::Int32 = (0 % Int32)
                    while rayIndex < staticGet_RAYS(GDLightMap)
                    local determinant::Float64 = this.dx[rayIndex + 1] * ey - this.dy[rayIndex + 1] * ex
                    if Base.abs(determinant) < 0.000001
                        @goto jNext13
                    end
                    local distance::Float64 = jDivide(cross, determinant)
                    if distance < 0.0 || distance * distance >= this.reach[rayIndex + 1]
                        @goto jNext13
                    end
                    local position::Float64 = jDivide((ax * this.dy[rayIndex + 1] - ay * this.dx[rayIndex + 1]), determinant)
                    if position >= 0.0 && position <= 1.0
                        this.reach[rayIndex + 1] = distance * distance
                    end
                        @label jNext13
                        rayIndex += Int32(1)
                    end
                end
                    i += (2 % Int32)
                end
            end
        nothing
end

mutable struct Obstacle <: JObject
    layer::Any
    vertices::Any
    world::Any
    width::Float64
    height::Float64
    Obstacle() = new(nothing, nothing, nothing, 0.0, 0.0)
end


function initFieldsObstacle(this::Obstacle)
        
        
        
        
        
    nothing
end
    

function initObstacle(this::Obstacle, layer::jOverloadType(:GDGameLayer), width, height, vertices)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        initFieldsObstacle(this)
            this.layer = layer
            this.width = width
            this.height = height
            this.vertices = vertices
            this.world = jNewArray(Float64, jArrayLength(vertices), 0.0)
        nothing
end

function newObstacle(layer::jOverloadType(:GDGameLayer), width, height, vertices)
    initializeJavaClass(Obstacle)
    this = Obstacle()
    initObstacle(this, layer, width, height, vertices)
    this
end
    

function update(this::Obstacle)
            local angle::Float64 = jMath_toRadians(AllBinary.Angle(this.layer.gdObject))
            local cos::Float64 = jMath_cos(angle)
            local sin::Float64 = jMath_sin(angle)
            local w::Int32 = jField(this.layer.gdObject, Val(:width_pGDLightMap), Val(:width))[]
            local h::Int32 = jField(this.layer.gdObject, Val(:height_pGDLightMap), Val(:height))[]
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(this.vertices)
                local x::Float64 = (jDivide(this.vertices[i + 1], this.width) - 0.5) * Float64(w)
                local y::Float64 = (jDivide(this.vertices[i + (1 % Int32) + 1], this.height) - 0.5) * Float64(h)
                this.world[i + 1] = jSub(jAdd(jAdd(AllBinary.getXP(this.layer), Float64(w) * 0.5), cos * x), sin * y)
                this.world[i + (1 % Int32) + 1] = jAdd(jAdd(jAdd(AllBinary.getYP(this.layer), Float64(h) * 0.5), sin * x), cos * y)
                    i += (2 % Int32)
                end
            end
        nothing
end

