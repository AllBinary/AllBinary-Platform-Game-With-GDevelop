# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics

# Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
mutable struct GDStrokeSurface <: JObject
    stride_pGDStrokeSurface::Int32
    rows_pGDStrokeSurface::Int32
    pixels_pGDStrokeSurface::Any
    left_pGDStrokeSurface::Int32
    top_pGDStrokeSurface::Int32
    right_pGDStrokeSurface::Int32
    bottom_pGDStrokeSurface::Int32
    color_pGDStrokeSurface::Int32
    GDStrokeSurface() = new(Int32(0), Int32(0), nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0))
end

const GDStrokeSurface_EMPTYValue = Ref{Any}(nothing)
const GDStrokeSurface_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDStrokeSurface})
    initializeJavaClass(GDStrokeSurface)
    if !GDStrokeSurface_EMPTYSet[]
        GDStrokeSurface_EMPTYSet[] = true
        GDStrokeSurface_EMPTYValue[] = AllBinary.newGDStrokeSurface((0 % Int32), (0 % Int32))
    end
    GDStrokeSurface_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDStrokeSurface}, value)
    initializeJavaClass(GDStrokeSurface)
    GDStrokeSurface_EMPTYSet[] = true
    GDStrokeSurface_EMPTYValue[] = value
end
const GDStrokeSurface_javaInit = JClassInit()
function initializeJavaClass(::Type{GDStrokeSurface})
    GDStrokeSurface_javaInit.state[] == 2 && return nothing
    jInitialize!(GDStrokeSurface_javaInit, GDStrokeSurface) do
        GDStrokeSurface_EMPTYValue[] = nothing
        GDStrokeSurface_EMPTYSet[] = true
        GDStrokeSurface_EMPTYValue[] = AllBinary.newGDStrokeSurface((0 % Int32), (0 % Int32))
    end
    nothing
end


function initFieldsGDStrokeSurface(this::GDStrokeSurface)
    
    
    
    
    
    
    
    this.color_pGDStrokeSurface = (0xff000000 % Int32)
    nothing
end


function initGDStrokeSurface(this::GDStrokeSurface, width, height)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        initFieldsGDStrokeSurface(this)
        this.stride_pGDStrokeSurface = width
        this.rows_pGDStrokeSurface = height
        this.pixels_pGDStrokeSurface = jNewArray(Int32, width * height, Int32(0))
        this.left_pGDStrokeSurface = width
        this.top_pGDStrokeSurface = height
        nothing
end

function newGDStrokeSurface(width, height)
    initializeJavaClass(GDStrokeSurface)
    this = GDStrokeSurface()
    initGDStrokeSurface(this, width, height)
    this
end


function width(this::GDStrokeSurface)
        return jAs(Int32, Base.max((0 % Int32), this.right_pGDStrokeSurface - this.left_pGDStrokeSurface))
end


function height(this::GDStrokeSurface)
        return jAs(Int32, Base.max((0 % Int32), this.bottom_pGDStrokeSurface - this.top_pGDStrokeSurface))
end


function left(this::GDStrokeSurface)
        return this.left_pGDStrokeSurface
end


function top(this::GDStrokeSurface)
        return this.top_pGDStrokeSurface
end


function setColor(this::GDStrokeSurface, rgb)
        rgb = jAs(Int32, rgb)
        if this != staticGet_EMPTY(GDStrokeSurface)
            this.color_pGDStrokeSurface = (0xff000000 % Int32) | rgb
        end
        nothing
end


function clear(this::GDStrokeSurface)
        if AllBinary.width(this) == (0 % Int32)
            return
        end
        let
            local y::Int32 = this.top_pGDStrokeSurface
            while y < this.bottom_pGDStrokeSurface
            AllBinary.fill(Arrays, this.pixels_pGDStrokeSurface, y * this.stride_pGDStrokeSurface + this.left_pGDStrokeSurface, y * this.stride_pGDStrokeSurface + this.right_pGDStrokeSurface, (0 % Int32))
                y += Int32(1)
            end
        end
        this.left_pGDStrokeSurface = this.stride_pGDStrokeSurface
        this.right_pGDStrokeSurface = (0 % Int32)
        this.top_pGDStrokeSurface = this.rows_pGDStrokeSurface
        this.bottom_pGDStrokeSurface = (0 % Int32)
        nothing
end


function stroke(this::GDStrokeSurface, x1, y1, x2, y2, diameter)
        x1 = jAs(Float64, x1)
        y1 = jAs(Float64, y1)
        x2 = jAs(Float64, x2)
        y2 = jAs(Float64, y2)
        diameter = jAs(Float64, diameter)
        if diameter <= 0.0 || this == staticGet_EMPTY(GDStrokeSurface)
            return
        end
        local radius::Float64 = Base.max(0.5, jDivide(diameter, 2.0))
        local minX::Int32 = Base.max((0 % Int32), (jToInt32(jMath_floor(jSub(Base.min(x1, x2), radius))) % Int32))
        local minY::Int32 = Base.max((0 % Int32), (jToInt32(jMath_floor(jSub(Base.min(y1, y2), radius))) % Int32))
        local maxX::Int32 = Base.min(this.stride_pGDStrokeSurface - (1 % Int32), (jToInt32(jMath_ceil(jAdd(Base.max(x1, x2), radius))) % Int32))
        local maxY::Int32 = Base.min(this.rows_pGDStrokeSurface - (1 % Int32), (jToInt32(jMath_ceil(jAdd(Base.max(y1, y2), radius))) % Int32))
        local dx::Float64 = x2 - x1
        local dy::Float64 = y2 - y1
        local squared::Float64 = dx * dx + dy * dy
        let
            local y::Int32 = minY
            while y <= maxY
            let
                local x::Int32 = minX
                while x <= maxX
                local t::Float64 = (squared == 0.0 ? (0 % Int32) : Base.max((0 % Int32), Base.min((1 % Int32), jDivide(((Float64(x) - x1) * dx + (Float64(y) - y1) * dy), squared))))
                local rx::Float64 = Float64(x) - x1 - t * dx
                local ry::Float64 = Float64(y) - y1 - t * dy
                if rx * rx + ry * ry <= radius * radius
                    this.pixels_pGDStrokeSurface[y * this.stride_pGDStrokeSurface + x + 1] = this.color_pGDStrokeSurface
                    this.left_pGDStrokeSurface = Base.min(this.left_pGDStrokeSurface, x)
                    this.top_pGDStrokeSurface = Base.min(this.top_pGDStrokeSurface, y)
                    this.right_pGDStrokeSurface = Base.max(this.right_pGDStrokeSurface, x + (1 % Int32))
                    this.bottom_pGDStrokeSurface = Base.max(this.bottom_pGDStrokeSurface, y + (1 % Int32))
                end
                    x += Int32(1)
                end
            end
                y += Int32(1)
            end
        end
        nothing
end


function pixel(this::GDStrokeSurface, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if x < this.left_pGDStrokeSurface || x >= this.right_pGDStrokeSurface || y < this.top_pGDStrokeSurface || y >= this.bottom_pGDStrokeSurface
            return (0 % Int32)
        end
        return this.pixels_pGDStrokeSurface[y * this.stride_pGDStrokeSurface + x + 1]
end


function snapshot(this::GDStrokeSurface)
        if AllBinary.width(this) == (0 % Int32)
            return staticGet_EMPTY(GDStrokeSurface)
        end
        local image = AllBinary.newGDStrokeSurface(AllBinary.width(this), AllBinary.height(this))
        image.left_pGDStrokeSurface = (0 % Int32)
        image.top_pGDStrokeSurface = (0 % Int32)
        image.right_pGDStrokeSurface = image.stride_pGDStrokeSurface
        image.bottom_pGDStrokeSurface = image.rows_pGDStrokeSurface
        let
            local row::Int32 = (0 % Int32)
            while row < image.rows_pGDStrokeSurface
            jArraycopy(this.pixels_pGDStrokeSurface, (row + this.top_pGDStrokeSurface) * this.stride_pGDStrokeSurface + this.left_pGDStrokeSurface, image.pixels_pGDStrokeSurface, jMul(row, image.stride_pGDStrokeSurface), image.stride_pGDStrokeSurface)
                row += Int32(1)
            end
        end
        return image
end


function paint(this::GDStrokeSurface, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if AllBinary.width(this) > (0 % Int32) && AllBinary.height(this) > (0 % Int32)
            AllBinary.drawRGB(graphics, this.pixels_pGDStrokeSurface, this.top_pGDStrokeSurface * this.stride_pGDStrokeSurface + this.left_pGDStrokeSurface, this.stride_pGDStrokeSurface, x + this.left_pGDStrokeSurface, y + this.top_pGDStrokeSurface, AllBinary.width(this), AllBinary.height(this), true)
        end
        nothing
end

