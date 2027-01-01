# Generated Code Do Not Modify
# package org.allbinary.game.layer

# Clockwise phase follows the four edge durations, with a movable origin. 
mutable struct GDRectanglePath <: JObject
    left_pGDRectanglePath::Float64
    right_pGDRectanglePath::Float64
    top_pGDRectanglePath::Float64
    bottom_pGDRectanglePath::Float64
    horizontal_pGDRectanglePath::Float64
    vertical_pGDRectanglePath::Float64
    progress_pGDRectanglePath::Float64
    easing_pGDRectanglePath::Any
    previousX_pGDRectanglePath::Int32
    previousY_pGDRectanglePath::Int32
    clockwise_pGDRectanglePath::Bool
    GDRectanglePath() = new(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, nothing, Int32(0), Int32(0), false)
end

const GDRectanglePath_EMPTYValue = Ref{Any}(nothing)
const GDRectanglePath_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDRectanglePath})
    initializeJavaClass(GDRectanglePath)
    if !GDRectanglePath_EMPTYSet[]
        GDRectanglePath_EMPTYSet[] = true
        GDRectanglePath_EMPTYValue[] = AllBinary.newGDRectanglePath()
    end
    GDRectanglePath_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDRectanglePath}, value)
    initializeJavaClass(GDRectanglePath)
    GDRectanglePath_EMPTYSet[] = true
    GDRectanglePath_EMPTYValue[] = value
end
const GDRectanglePath_javaInit = JClassInit()
function initializeJavaClass(::Type{GDRectanglePath})
    GDRectanglePath_javaInit.state[] == 2 && return nothing
    jInitialize!(GDRectanglePath_javaInit, GDRectanglePath) do
        GDRectanglePath_EMPTYValue[] = nothing
        GDRectanglePath_EMPTYSet[] = true
        GDRectanglePath_EMPTYValue[] = AllBinary.newGDRectanglePath()
    end
    nothing
end


function initFieldsGDRectanglePath(this::GDRectanglePath)
    
    
    
    
    
    
    
    this.easing_pGDRectanglePath = ""
    
    
    
    nothing
end


function initGDRectanglePath(this::GDRectanglePath)
        initFieldsGDRectanglePath(this)
        nothing
        nothing
end

function newGDRectanglePath()
    initializeJavaClass(GDRectanglePath)
    this = GDRectanglePath()
    initGDRectanglePath(this)
    this
end


function initGDRectanglePath(this::GDRectanglePath, layer::jOverloadType(:GDGameLayer), width, height, horizontal, vertical, clockwise, corner, easing)
        width = jAs(Float64, width)
        height = jAs(Float64, height)
        horizontal = jAs(Float64, horizontal)
        vertical = jAs(Float64, vertical)
        initFieldsGDRectanglePath(this)
        this.previousX_pGDRectanglePath = AllBinary.getXP(layer)
        this.previousY_pGDRectanglePath = AllBinary.getYP(layer)
        this.left_pGDRectanglePath = jSub(this.previousX_pGDRectanglePath, ((jContains(corner, "right") ? width : 0.0)))
        this.top_pGDRectanglePath = jSub(this.previousY_pGDRectanglePath, ((jStartsWith(corner, "Bottom") ? height : 0.0)))
        this.right_pGDRectanglePath = this.left_pGDRectanglePath + width
        this.bottom_pGDRectanglePath = this.top_pGDRectanglePath + height
        this.horizontal_pGDRectanglePath = Base.max(0.001, horizontal)
        this.vertical_pGDRectanglePath = Base.max(0.001, vertical)
        this.clockwise_pGDRectanglePath = clockwise
        this.easing_pGDRectanglePath = easing
        AllBinary.corner(this, corner)
        nothing
end

function newGDRectanglePath(layer::jOverloadType(:GDGameLayer), width, height, horizontal, vertical, clockwise, corner, easing)
    initializeJavaClass(GDRectanglePath)
    this = GDRectanglePath()
    initGDRectanglePath(this, layer, width, height, horizontal, vertical, clockwise, corner, easing)
    this
end


function duration(this::GDRectanglePath)
        return 2.0 * (this.horizontal_pGDRectanglePath + this.vertical_pGDRectanglePath)
end


function nearestCorner(this::GDRectanglePath, x, y)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        local rightSide::Bool = Base.abs(this.right_pGDRectanglePath - x) < Base.abs(this.left_pGDRectanglePath - x)
        local bottomSide::Bool = Base.abs(this.bottom_pGDRectanglePath - y) < Base.abs(this.top_pGDRectanglePath - y)
        if bottomSide
            AllBinary.corner(this, (rightSide ? "Bottom-right corner" : "Bottom-left corner"))
        else
            AllBinary.corner(this, (rightSide ? "Top-right corner" : "Top-left corner"))
        end
        nothing
end


function corner(this::GDRectanglePath, corner)
        let selector = corner
            if selector == "Top-right corner"
                this.progress_pGDRectanglePath = jDivide(this.horizontal_pGDRectanglePath, AllBinary.duration(this))
                nothing
            elseif selector == "Bottom-right corner"
                this.progress_pGDRectanglePath = 0.5
                nothing
            elseif selector == "Bottom-left corner"
                this.progress_pGDRectanglePath = 0.5 + jDivide(this.horizontal_pGDRectanglePath, AllBinary.duration(this))
                nothing
            else
                this.progress_pGDRectanglePath = 0.0
            end
        end
        nothing
end


function edge(this::GDRectanglePath)
        local t::Float64 = this.progress_pGDRectanglePath * AllBinary.duration(this)
        if t < this.horizontal_pGDRectanglePath
            return (0 % Int32)
        end
        if t < this.horizontal_pGDRectanglePath + this.vertical_pGDRectanglePath
            return (1 % Int32)
        end
        if t < 2.0 * this.horizontal_pGDRectanglePath + this.vertical_pGDRectanglePath
            return (2 % Int32)
        end
        return (3 % Int32)
end


function matches(this::GDRectanglePath, condition)
        local edge::Int32 = AllBinary.edge(this)
        local moving::Int32 = (edge + ((this.clockwise_pGDRectanglePath ? (0 % Int32) : (2 % Int32)))) % (4 % Int32)
        let selector = condition
            if selector == "IsMovingClockwise"
                return this.clockwise_pGDRectanglePath
            elseif selector == "IsMovingRight"
                return moving == (0 % Int32)
            elseif selector == "IsMovingDown"
                return moving == (1 % Int32)
            elseif selector == "IsMovingLeft"
                return moving == (2 % Int32)
            elseif selector == "IsMovingUp"
                return moving == (3 % Int32)
            elseif selector == "IsOnTop"
                return edge == (0 % Int32)
            elseif selector == "IsOnRight"
                return edge == (1 % Int32)
            elseif selector == "IsOnBottom"
                return edge == (2 % Int32)
            elseif selector == "IsOnLeft"
                return edge == (3 % Int32)
            else
                throw(jNewException("IllegalArgumentException", condition))
            end
        end
end


function value(this::GDRectanglePath, property)
        let selector = property
            if selector == "HorizontalEdgeDuration"
                return this.horizontal_pGDRectanglePath
            elseif selector == "VerticalEdgeDuration"
                return this.vertical_pGDRectanglePath
            elseif selector == "Left"
                return this.left_pGDRectanglePath
            elseif selector == "Right"
                return this.right_pGDRectanglePath
            elseif selector == "Top"
                return this.top_pGDRectanglePath
            elseif selector == "Bottom"
                return this.bottom_pGDRectanglePath
            elseif selector == "Width"
                return this.right_pGDRectanglePath - this.left_pGDRectanglePath
            elseif selector == "Height"
                return this.bottom_pGDRectanglePath - this.top_pGDRectanglePath
            elseif selector == "LoopDuration"
                return AllBinary.duration(this)
            elseif selector == "CurrentTime"
                return this.progress_pGDRectanglePath * AllBinary.duration(this)
            else
                throw(jNewException("IllegalArgumentException", property))
            end
        end
end


function toggle(this::GDRectanglePath)
        this.clockwise_pGDRectanglePath = !this.clockwise_pGDRectanglePath
        nothing
end


function set(this::GDRectanglePath, property, value)
        value = jAs(Float64, value)
        let selector = property
            if selector == "SetLeft"
                this.left_pGDRectanglePath = value
                nothing
            elseif selector == "SetRight"
                this.right_pGDRectanglePath = value
                nothing
            elseif selector == "SetTop"
                this.top_pGDRectanglePath = value
                nothing
            elseif selector == "SetBottom"
                this.bottom_pGDRectanglePath = value
                nothing
            elseif selector == "SetHorizontalEdgeDuration"
                this.horizontal_pGDRectanglePath = Base.max(0.001, value)
                nothing
            elseif selector == "SetVerticalEdgeDuration"
                this.vertical_pGDRectanglePath = Base.max(0.001, value)
                nothing
            else
                throw(jNewException("IllegalArgumentException", property))
            end
        end
        nothing
end


function ease(this::GDRectanglePath, t)
        t = jAs(Float64, t)
        if ("easeInOutSine" == this.easing_pGDRectanglePath)
            return (1.0 - jMath_cos(staticGet_PI(Math) * t)) * 0.5
        end
        if ("easeInOutBack" == this.easing_pGDRectanglePath)
            local s::Float64 = 1.70158 * 1.525
            local x::Float64 = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0)
            return (t < 0.5 ? jDivide(x * x * ((s + 1.0) * x - s), 2.0) : jDivide((x * x * ((s + 1.0) * x + s) + 2.0), 2.0))
        end
        if ("easeInOutQuad" == this.easing_pGDRectanglePath)
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        end
        return t
end


function step(this::GDRectanglePath, layer::jOverloadType(:GDGameLayer), millis)
        millis = jAs(Int64, millis)
        if this == staticGet_EMPTY(GDRectanglePath)
            return
        end
        local dx::Int32 = jSub(AllBinary.getXP(layer), this.previousX_pGDRectanglePath)
        local dy::Int32 = jSub(AllBinary.getYP(layer), this.previousY_pGDRectanglePath)
        this.left_pGDRectanglePath += Float64(dx)
        this.right_pGDRectanglePath += Float64(dx)
        this.top_pGDRectanglePath += Float64(dy)
        this.bottom_pGDRectanglePath += Float64(dy)
        local time::Float64 = AllBinary.duration(this) * this.progress_pGDRectanglePath
        local edge::Int32 = AllBinary.edge(this)
        local x::Float64 = this.left_pGDRectanglePath
        local y::Float64 = this.top_pGDRectanglePath
        local width::Float64 = this.right_pGDRectanglePath - this.left_pGDRectanglePath
        local height::Float64 = this.bottom_pGDRectanglePath - this.top_pGDRectanglePath
        let selector = edge
            if selector == (0 % Int32)
                x += width * AllBinary.ease(this, jDivide(time, this.horizontal_pGDRectanglePath))
                nothing
            elseif selector == (1 % Int32)
                x = this.right_pGDRectanglePath
                y += height * AllBinary.ease(this, jDivide((time - this.horizontal_pGDRectanglePath), this.vertical_pGDRectanglePath))
                nothing
            elseif selector == (2 % Int32)
                y = this.bottom_pGDRectanglePath
                x = this.right_pGDRectanglePath - width * AllBinary.ease(this, jDivide((time - this.horizontal_pGDRectanglePath - this.vertical_pGDRectanglePath), this.horizontal_pGDRectanglePath))
                nothing
            elseif selector == (3 % Int32)
                y = this.bottom_pGDRectanglePath - height * AllBinary.ease(this, jDivide((time - 2.0 * this.horizontal_pGDRectanglePath - this.vertical_pGDRectanglePath), this.vertical_pGDRectanglePath))
                nothing
            else
                throw(jNewException("IllegalStateException"))
            end
        end
        this.previousX_pGDRectanglePath = jNarrow(Int32, jMath_round(x))
        this.previousY_pGDRectanglePath = jNarrow(Int32, jMath_round(y))
        AllBinary.setX(layer.gdObject, this.previousX_pGDRectanglePath)
        AllBinary.setY(layer.gdObject, this.previousY_pGDRectanglePath)
        AllBinary.updatePosition(layer)
        this.progress_pGDRectanglePath += jDivide(Float64(jNarrow(Int64, ((this.clockwise_pGDRectanglePath ? (1 % Int32) : -(1 % Int32)))) * millis), (1000.0 * AllBinary.duration(this)))
        this.progress_pGDRectanglePath -= jMath_floor(this.progress_pGDRectanglePath)
        nothing
end

