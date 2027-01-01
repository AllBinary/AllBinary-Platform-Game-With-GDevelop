# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.ArrayList
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.util.BasicArrayList

# Projects live layer positions into a fixed map or a player-relative radar. 
mutable struct GDMinimap <: JObject
    dots_pGDMinimap::Any
    pixels_pGDMinimap::Any
    used_pGDMinimap::Int32
    count_pGDMinimap::Int32
    width_pGDMinimap::Int32
    height_pGDMinimap::Int32
    shiftX_pGDMinimap::Int32
    shiftY_pGDMinimap::Int32
    follow_pGDMinimap::Bool
    round_pGDMinimap::Bool
    rotate_pGDMinimap::Bool
    sweep_pGDMinimap::Float64
    speed_pGDMinimap::Float64
    focusX_pGDMinimap::Float64
    focusY_pGDMinimap::Float64
    angle_pGDMinimap::Float64
    radiusX_pGDMinimap::Float64
    radiusY_pGDMinimap::Float64
    scaleX_pGDMinimap::Float64
    scaleY_pGDMinimap::Float64
    GDMinimap() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, false, false, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)
end

const GDMinimap_NONEValue = Ref{Any}(nothing)
const GDMinimap_NONESet = Ref(false)
function staticGet_NONE(::Type{GDMinimap})
    initializeJavaClass(GDMinimap)
    if !GDMinimap_NONESet[]
        GDMinimap_NONESet[] = true
        GDMinimap_NONEValue[] = AllBinary.newGDMinimap()
    end
    GDMinimap_NONEValue[]
end
function staticSet_NONE(::Type{GDMinimap}, value)
    initializeJavaClass(GDMinimap)
    GDMinimap_NONESet[] = true
    GDMinimap_NONEValue[] = value
end
const GDMinimap_javaInit = JClassInit()
function initializeJavaClass(::Type{GDMinimap})
    GDMinimap_javaInit.state[] == 2 && return nothing
    jInitialize!(GDMinimap_javaInit, GDMinimap) do
        GDMinimap_NONEValue[] = nothing
        GDMinimap_NONESet[] = true
        GDMinimap_NONEValue[] = AllBinary.newGDMinimap()
    end
    nothing
end


function initFieldsGDMinimap(this::GDMinimap)
    this.dots_pGDMinimap = AllBinary.newArrayList()
    this.pixels_pGDMinimap = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    nothing
end

function initGDMinimap(this::GDMinimap)
    initFieldsGDMinimap(this)
end

function newGDMinimap()
    initializeJavaClass(GDMinimap)
    this = GDMinimap()
    initGDMinimap(this)
    this
end


function begin_(this::GDMinimap, map::jOverloadType(:GDGameLayer), follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        padding = jAs(Float64, padding)
        range = jAs(Float64, range)
        speed = jAs(Float64, speed)
        left = jAs(Float64, left)
        top = jAs(Float64, top)
        areaWidth = jAs(Float64, areaWidth)
        areaHeight = jAs(Float64, areaHeight)
        elapsed = jAs(Int64, elapsed)
        this.used_pGDMinimap = (0 % Int32)
        this.width_pGDMinimap = jField(map.gdObject, Val(:width_pGDMinimap), Val(:width))[]
        this.height_pGDMinimap = jField(map.gdObject, Val(:height_pGDMinimap), Val(:height))[]
        this.shiftX_pGDMinimap = shiftX
        this.shiftY_pGDMinimap = shiftY
        this.follow_pGDMinimap = follow
        this.round_pGDMinimap = round
        this.rotate_pGDMinimap = rotate
        this.speed_pGDMinimap = speed
        this.sweep_pGDMinimap = (this.sweep_pGDMinimap + Float64(elapsed) * speed * 0.001) % 360.0
        this.focusX_pGDMinimap = left + jDivide(areaWidth, 2.0)
        this.focusY_pGDMinimap = top + jDivide(areaHeight, 2.0)
        this.angle_pGDMinimap = 0.0
        this.radiusX_pGDMinimap = Base.max((1 % Int32), jDivide(Float64(this.width_pGDMinimap), 2.0) - padding)
        this.radiusY_pGDMinimap = Base.max((1 % Int32), jDivide(Float64(this.height_pGDMinimap), 2.0) - padding)
        this.scaleX_pGDMinimap = jDivide(this.radiusX_pGDMinimap, Base.max((1 % Int32), (follow ? range : jDivide(areaWidth, 2.0))))
        this.scaleY_pGDMinimap = jDivide(this.radiusY_pGDMinimap, Base.max((1 % Int32), (follow ? range : jDivide(areaHeight, 2.0))))
        nothing
end


function focus(this::GDMinimap, candidates::jOverloadType(:BasicArrayList))
        if !this.follow_pGDMinimap || AllBinary.size(candidates) == (0 % Int32)
            return
        end
        local target = (AllBinary.get(candidates, (0 % Int32)))
        this.focusX_pGDMinimap = jSub(jAdd(AllBinary.CenterX(target.gdObject), this.shiftX_pGDMinimap), target.viewOriginX)
        this.focusY_pGDMinimap = jSub(jAdd(AllBinary.CenterY(target.gdObject), this.shiftY_pGDMinimap), target.viewOriginY)
        if this.rotate_pGDMinimap
            this.angle_pGDMinimap = jNeg(AllBinary.Angle(target.gdObject))
        end
        nothing
end


function mark(this::GDMinimap, layers::jOverloadType(:BasicArrayList), color, shape, size, edge, rotateMarker)
        size = jAs(Float64, size)
        local rgb::Int32 = AllBinary.rgb(GDRichText, color)
        local cos::Float64 = jMath_cos(jMath_toRadians(this.angle_pGDMinimap))
        local sin::Float64 = jMath_sin(jMath_toRadians(this.angle_pGDMinimap))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(layers)
            local layer = (AllBinary.get(layers, i))
            if AllBinary.isDestroyed(layer)
                @goto jNext1
            end
            local dx::Float64 = jSub(jSub(jAdd(AllBinary.CenterX(layer.gdObject), this.shiftX_pGDMinimap), layer.viewOriginX), this.focusX_pGDMinimap)
            local dy::Float64 = jSub(jSub(jAdd(AllBinary.CenterY(layer.gdObject), this.shiftY_pGDMinimap), layer.viewOriginY), this.focusY_pGDMinimap)
            local x::Float64 = (dx * cos - dy * sin) * this.scaleX_pGDMinimap
            local y::Float64 = (dy * cos + dx * sin) * this.scaleY_pGDMinimap
            local distance::Float64 = (this.round_pGDMinimap ? jMath_hypot(jDivide(x, this.radiusX_pGDMinimap), jDivide(y, this.radiusY_pGDMinimap)) : Base.max(Base.abs(jDivide(x, this.radiusX_pGDMinimap)), Base.abs(jDivide(y, this.radiusY_pGDMinimap))))
            if distance > 1.0
                if !edge
                    @goto jNext1
                end
                x /= distance
                y /= distance
            end
            if this.used_pGDMinimap == AllBinary.size(this.dots_pGDMinimap)
                AllBinary.add(this.dots_pGDMinimap, jNewArray(Int32, (6 % Int32), Int32(0)))
            end
            local dot = jArrayLocal(Int32, AllBinary.get(this.dots_pGDMinimap, (let old = this.used_pGDMinimap; this.used_pGDMinimap += Int32(1); old end)))
            dot[(0 % Int32) + 1] = jNarrow(Int32, jMath_round(x))
            dot[(1 % Int32) + 1] = jNarrow(Int32, jMath_round(y))
            dot[(2 % Int32) + 1] = rgb
            dot[(3 % Int32) + 1] = Base.max((1 % Int32), jNarrow(Int32, jMath_round(jDivide(size, 2.0))))
            dot[(4 % Int32) + 1] = (("Square" == shape) ? (4 % Int32) : (("Triangle" == shape) ? (3 % Int32) : (("Star" == shape) ? (10 % Int32) : (("Diamond" == shape) ? (8 % Int32) : (0 % Int32)))))
            dot[(5 % Int32) + 1] = jAdd((jToInt32(this.angle_pGDMinimap) % Int32), ((rotateMarker ? AllBinary.Angle(layer.gdObject) : (0 % Int32))))
                @label jNext1
                i += Int32(1)
            end
        end
        nothing
end


function finish(this::GDMinimap)
        this.count_pGDMinimap = this.used_pGDMinimap
        nothing
end


function line(this::GDMinimap, x1, y1, x2, y2, rgb)
        x1 = jAs(Int32, x1)
        y1 = jAs(Int32, y1)
        x2 = jAs(Int32, x2)
        y2 = jAs(Int32, y2)
        rgb = jAs(Int32, rgb)
        local length::Int32 = Base.max((1 % Int32), Base.max(Base.abs(x2 - x1), Base.abs(y2 - y1)))
        let
            local i::Int32 = (0 % Int32)
            while i <= length
            local x::Int32 = jAdd(x1, jMath_round(jDivide(Float32((x2 - x1)) * Float32(i), Float32(length))))
            local y::Int32 = jAdd(y1, jMath_round(jDivide(Float32((y2 - y1)) * Float32(i), Float32(length))))
            if x >= (0 % Int32) && x < this.width_pGDMinimap && y >= (0 % Int32) && y < this.height_pGDMinimap
                this.pixels_pGDMinimap[y * this.width_pGDMinimap + x + 1] = (0xff000000 % Int32) | rgb
            end
                i += Int32(1)
            end
        end
        nothing
end


function paint(this::GDMinimap, graphics::jOverloadType(:Graphics), left, top)
        left = jAs(Int32, left)
        top = jAs(Int32, top)
        if this.width_pGDMinimap <= (0 % Int32) || this.height_pGDMinimap <= (0 % Int32)
            return
        end
        if jArrayLength(this.pixels_pGDMinimap) != this.width_pGDMinimap * this.height_pGDMinimap
            this.pixels_pGDMinimap = jNewArray(Int32, this.width_pGDMinimap * this.height_pGDMinimap, Int32(0))
        else
            AllBinary.fill(Arrays, this.pixels_pGDMinimap, (0 % Int32))
        end
        local cx::Int32 = jDivide(this.width_pGDMinimap, (2 % Int32))
        local cy::Int32 = jDivide(this.height_pGDMinimap, (2 % Int32))
        if this.speed_pGDMinimap != 0.0
            AllBinary.line(this, cx, cy, cx + (jToInt32((this.radiusX_pGDMinimap * jMath_cos(jMath_toRadians(this.sweep_pGDMinimap)))) % Int32), cy + (jToInt32((this.radiusY_pGDMinimap * jMath_sin(jMath_toRadians(this.sweep_pGDMinimap)))) % Int32), (0x55bb99 % Int32))
        end
        let
            local i::Int32 = (0 % Int32)
            while i < this.count_pGDMinimap
            local dot = jArrayLocal(Int32, AllBinary.get(this.dots_pGDMinimap, i))
            local x::Int32 = cx + dot[(0 % Int32) + 1]
            local y::Int32 = cy + dot[(1 % Int32) + 1]
            local r::Int32 = dot[(3 % Int32) + 1]
            if dot[(4 % Int32) + 1] == (0 % Int32) || dot[(4 % Int32) + 1] == (4 % Int32)
                let
                    local row::Int32 = -r
                    while row <= r
                    local extent::Int32 = (dot[(4 % Int32) + 1] == (4 % Int32) ? r : (jToInt32(jMath_sqrt(r * r - row * row)) % Int32))
                    AllBinary.line(this, x - extent, y + row, x + extent, y + row, dot[(2 % Int32) + 1])
                        row += Int32(1)
                    end
                end
            else
                local sides::Int32 = (dot[(4 % Int32) + 1] == (8 % Int32) ? (4 % Int32) : dot[(4 % Int32) + 1])
                local previousX::Int32 = x
                local previousY::Int32 = y
                let
                    local point::Int32 = (0 % Int32)
                    while point <= sides
                    local angle::Float64 = jMath_toRadians(Float64(dot[(5 % Int32) + 1]) + jDivide(Float64(point) * 360.0, Float64(sides)))
                    local radius::Int32 = (sides == (10 % Int32) && point % (2 % Int32) == (1 % Int32) ? jDivide(r, (2 % Int32)) : r)
                    local nextX::Int32 = x + jNarrow(Int32, jMath_round(Float64(radius) * jMath_cos(angle)))
                    local nextY::Int32 = y + jNarrow(Int32, jMath_round(Float64(radius) * jMath_sin(angle)))
                    if point > (0 % Int32)
                        AllBinary.line(this, previousX, previousY, nextX, nextY, dot[(2 % Int32) + 1])
                    end
                    previousX = nextX
                    previousY = nextY
                        point += Int32(1)
                    end
                end
            end
                i += Int32(1)
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDMinimap, (0 % Int32), this.width_pGDMinimap, left, top, this.width_pGDMinimap, this.height_pGDMinimap, true)
        nothing
end

