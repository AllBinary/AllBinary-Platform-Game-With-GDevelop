# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics

# Screen controls and outline for a primitive drawing object. 
mutable struct GDViewControl <: JObject
    width_pGDViewControl::Int32
    size_pGDViewControl::Int32
    color_pGDViewControl::Int32
    trackHeight_pGDViewControl::Int32
    low_pGDViewControl::Float64
    high_pGDViewControl::Float64
    spacing_pGDViewControl::Float64
    value_pGDViewControl::Float64
    checkbox_pGDViewControl::Bool
    checked_pGDViewControl::Bool
    readOnly_pGDViewControl::Bool
    topAligned_pGDViewControl::Bool
    border_pGDViewControl::Bool
    left_pGDViewControl::Int32
    top_pGDViewControl::Int32
    right_pGDViewControl::Int32
    bottom_pGDViewControl::Int32
    outline::Int32
    thickness::Int32
    drawBorder_pGDViewControl::Bool
    pixels_pGDViewControl::Any
    lineColor_pGDViewControl::Int32
    filledWidth_pGDViewControl::Int32
    GDViewControl() = new(Int32(0), Int32(0), Int32(0), Int32(0), 0.0, 0.0, 0.0, 0.0, false, false, false, false, false, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, nothing, Int32(0), Int32(0))
end

const GDViewControl_EMPTYValue = Ref{Any}(nothing)
const GDViewControl_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDViewControl})
    initializeJavaClass(GDViewControl)
    if !GDViewControl_EMPTYSet[]
        GDViewControl_EMPTYSet[] = true
        GDViewControl_EMPTYValue[] = AllBinary.newGDViewControl()
    end
    GDViewControl_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDViewControl}, value)
    initializeJavaClass(GDViewControl)
    GDViewControl_EMPTYSet[] = true
    GDViewControl_EMPTYValue[] = value
end
const GDViewControl_javaInit = JClassInit()
function initializeJavaClass(::Type{GDViewControl})
    GDViewControl_javaInit.state[] == 2 && return nothing
    jInitialize!(GDViewControl_javaInit, GDViewControl) do
        GDViewControl_EMPTYValue[] = nothing
        GDViewControl_EMPTYSet[] = true
        GDViewControl_EMPTYValue[] = AllBinary.newGDViewControl()
    end
    nothing
end


function initFieldsGDViewControl(this::GDViewControl)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.thickness = (1 % Int32)
    
    this.pixels_pGDViewControl = jNewArray(Int32, (0 % Int32), Int32(0))
    
    this.filledWidth_pGDViewControl = -(1 % Int32)
    nothing
end

function initGDViewControl(this::GDViewControl)
    initFieldsGDViewControl(this)
end

function newGDViewControl()
    initializeJavaClass(GDViewControl)
    this = GDViewControl()
    initGDViewControl(this)
    this
end


function meter(this::GDViewControl, width, height, maximum, value)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        maximum = jAs(Float64, maximum)
        value = jAs(Float64, value)
        if width < (1 % Int32) || height < (1 % Int32) || width > (4096 % Int32) || height > (4096 % Int32) || width * height > (4194304 % Int32)
            throw(jNewException("IllegalArgumentException", "Invalid continuous bar dimensions"))
        end
        AllBinary.slider(this, width, height, (1 % Int32), (0x1877d3 % Int32), (0 % Int32), maximum, (0 % Int32), value)
        this.readOnly_pGDViewControl = true
        this.topAligned_pGDViewControl = true
        nothing
end


function maximum(this::GDViewControl)
        return this.high_pGDViewControl
end


function isMeter(this::GDViewControl)
        return this.topAligned_pGDViewControl
end


function parseColor(this::GDViewControl, tint)
        return jAs(Int32, AllBinary.rgb(GDRichText, jReplace(tint, " ", "")))
end


function slider(this::GDViewControl, length, height, thumb, tint, minimum, maximum, interval, initial)
        length = jAs(Int32, length)
        height = jAs(Int32, height)
        thumb = jAs(Int32, thumb)
        minimum = jAs(Float64, minimum)
        maximum = jAs(Float64, maximum)
        interval = jAs(Float64, interval)
        initial = jAs(Float64, initial)
        this.width_pGDViewControl = Base.max((1 % Int32), length)
        this.trackHeight_pGDViewControl = Base.max((1 % Int32), height)
        this.size_pGDViewControl = Base.max((1 % Int32), thumb)
        this.color_pGDViewControl = tint
        this.low_pGDViewControl = minimum
        this.high_pGDViewControl = maximum
        this.spacing_pGDViewControl = interval
        AllBinary.setValue(this, initial)
        nothing
end


function checkbox(this::GDViewControl, side, tint, initial)
        this.checkbox_pGDViewControl = true
        this.color_pGDViewControl = tint
        this.size_pGDViewControl = side
        this.checked_pGDViewControl = initial
        nothing
end


function setChecked(this::GDViewControl, value)
        this.checked_pGDViewControl = value
        nothing
end


function setReadOnly(this::GDViewControl, readOnly)
        this.readOnly_pGDViewControl = readOnly
        nothing
end


function checked(this::GDViewControl)
        return this.checked_pGDViewControl
end


function setValue(this::GDViewControl, next)
        next = jAs(Float64, next)
        this.value_pGDViewControl = Base.min(this.high_pGDViewControl, Base.max(this.low_pGDViewControl, next))
        nothing
end


function setMaximum(this::GDViewControl, maximum)
        maximum = jAs(Float64, maximum)
        this.high_pGDViewControl = Base.max(this.low_pGDViewControl, maximum)
        AllBinary.setValue(this, this.value_pGDViewControl)
        nothing
end


function value(this::GDViewControl)
        return this.value_pGDViewControl
end


function contains(this::GDViewControl, x, y)
        y = jAs(Int32, y)
        if this.readOnly_pGDViewControl
            return false
        end
        if this.checkbox_pGDViewControl
            return x >= (0 % Int32) && y >= (0 % Int32) && x < this.size_pGDViewControl && y < this.size_pGDViewControl
        end
        return !this.border_pGDViewControl && x >= jDivide(-this.size_pGDViewControl, (2 % Int32)) && x <= this.width_pGDViewControl + jDivide(this.size_pGDViewControl, (2 % Int32)) && Base.abs(y) <= this.size_pGDViewControl
end


function input(this::GDViewControl, x, press)
        x = jAs(Int32, x)
        if this.readOnly_pGDViewControl
            return
        end
        if this.checkbox_pGDViewControl
            if press
                this.checked_pGDViewControl = !this.checked_pGDViewControl
            end
            return
        end
        local offset::Float64 = jDivide(Float64(x) * (this.high_pGDViewControl - this.low_pGDViewControl), Float64(this.width_pGDViewControl))
        if this.spacing_pGDViewControl > 0.0
            local ticks::Int64 = jMath_round(jDivide(offset, this.spacing_pGDViewControl))
            local inverse::Float64 = jDivide(1.0, this.spacing_pGDViewControl)
            AllBinary.setValue(this, this.low_pGDViewControl + ((inverse == jMath_rint(inverse) ? jDivide(Float64(ticks), inverse) : Float64(ticks) * this.spacing_pGDViewControl)))
        else
            AllBinary.setValue(this, this.low_pGDViewControl + offset)
        end
        nothing
end


function rectangle(this::GDViewControl, x1, y1, x2, y2, tint)
        this.border_pGDViewControl = true
        this.drawBorder_pGDViewControl = true
        this.left_pGDViewControl = x1
        this.top_pGDViewControl = y1
        this.right_pGDViewControl = x2
        this.bottom_pGDViewControl = y2
        this.color_pGDViewControl = tint
        nothing
end


function beginFrame(this::GDViewControl)
        this.drawBorder_pGDViewControl = false
        nothing
end


function paintMeter(this::GDViewControl, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local filled::Int32 = (this.high_pGDViewControl > this.low_pGDViewControl ? jNarrow(Int32, jMath_round(jDivide(Float64(this.width_pGDViewControl) * (this.value_pGDViewControl - this.low_pGDViewControl), (this.high_pGDViewControl - this.low_pGDViewControl)))) : (0 % Int32))
        local length::Int32 = this.width_pGDViewControl * this.trackHeight_pGDViewControl
        if length != jArrayLength(this.pixels_pGDViewControl) || filled != this.filledWidth_pGDViewControl || this.lineColor_pGDViewControl != this.color_pGDViewControl
            if jArrayLength(this.pixels_pGDViewControl) != length
                this.pixels_pGDViewControl = jNewArray(Int32, length, Int32(0))
            end
            this.lineColor_pGDViewControl = this.color_pGDViewControl
            this.filledWidth_pGDViewControl = filled
            local paint::Int32 = (0xff000000 % Int32) | this.color_pGDViewControl
            let
                local column::Int32 = (0 % Int32)
                while column < this.width_pGDViewControl
                this.pixels_pGDViewControl[column + 1] = (column < filled ? paint : (0x609ba9b8 % Int32))
                    column += Int32(1)
                end
            end
            let
                local offset::Int32 = this.width_pGDViewControl
                while offset < length
                jArraycopy(this.pixels_pGDViewControl, (0 % Int32), this.pixels_pGDViewControl, offset, this.width_pGDViewControl)
                    offset += this.width_pGDViewControl
                end
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDViewControl, (0 % Int32), this.width_pGDViewControl, x, (this.topAligned_pGDViewControl ? y : y - jDivide(this.trackHeight_pGDViewControl, (2 % Int32))), this.width_pGDViewControl, this.trackHeight_pGDViewControl, true)
        nothing
end


function edge(this::GDViewControl, graphics::jOverloadType(:Graphics), x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        local left::Int32 = Base.max(x, AllBinary.getClipX(graphics))
        local top::Int32 = Base.max(y, AllBinary.getClipY(graphics))
        local right::Int32 = Base.min(x + width, jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)))
        local bottom::Int32 = Base.min(y + height, jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)))
        if left >= right || top >= bottom
            return
        end
        local length::Int32 = (right - left) * (bottom - top)
        if length > jArrayLength(this.pixels_pGDViewControl) || this.lineColor_pGDViewControl != this.color_pGDViewControl
            this.pixels_pGDViewControl = jNewArray(Int32, length, Int32(0))
            this.lineColor_pGDViewControl = this.color_pGDViewControl
            AllBinary.fill(Arrays, this.pixels_pGDViewControl, (0xff000000 % Int32) | this.color_pGDViewControl)
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDViewControl, (0 % Int32), right - left, left, top, right - left, bottom - top, true)
        nothing
end


function paint(this::GDViewControl, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if this.border_pGDViewControl
            if this.drawBorder_pGDViewControl
                local width::Int32 = this.right_pGDViewControl - this.left_pGDViewControl
                local height::Int32 = this.bottom_pGDViewControl - this.top_pGDViewControl
                AllBinary.edge(this, graphics, x + this.left_pGDViewControl, y + this.top_pGDViewControl, width, this.thickness)
                AllBinary.edge(this, graphics, x + this.left_pGDViewControl, y + this.bottom_pGDViewControl - this.thickness, width, this.thickness)
                AllBinary.edge(this, graphics, x + this.left_pGDViewControl, y + this.top_pGDViewControl, this.thickness, height)
                AllBinary.edge(this, graphics, x + this.right_pGDViewControl - this.thickness, y + this.top_pGDViewControl, this.thickness, height)
            end
            return
        end
        if this.readOnly_pGDViewControl && !this.checkbox_pGDViewControl && (this.topAligned_pGDViewControl || this.trackHeight_pGDViewControl >= this.size_pGDViewControl)
            AllBinary.paintMeter(this, graphics, x, y)
            return
        end
        local radius::Int32 = jDivide(this.size_pGDViewControl, (2 % Int32))
        width = (this.checkbox_pGDViewControl ? this.size_pGDViewControl : this.width_pGDViewControl + this.size_pGDViewControl)
        if width <= (0 % Int32) || this.size_pGDViewControl <= (0 % Int32)
            return
        end
        if jArrayLength(this.pixels_pGDViewControl) != width * this.size_pGDViewControl
            this.pixels_pGDViewControl = jNewArray(Int32, width * this.size_pGDViewControl, Int32(0))
        end
        local thumb::Int32 = radius + ((this.high_pGDViewControl > this.low_pGDViewControl ? jNarrow(Int32, jMath_round(jDivide(Float64(this.width_pGDViewControl) * (this.value_pGDViewControl - this.low_pGDViewControl), (this.high_pGDViewControl - this.low_pGDViewControl)))) : (0 % Int32)))
        local ink::Int32 = (0xff000000 % Int32) | this.color_pGDViewControl
        let
            local row::Int32 = (0 % Int32)
            while row < this.size_pGDViewControl
            let
                local column::Int32 = (0 % Int32)
                while column < width
                local pixel::Int32 = (0 % Int32)
                if this.checkbox_pGDViewControl
                    local edge::Bool = row < (2 % Int32) || column < (2 % Int32) || row >= this.size_pGDViewControl - (2 % Int32) || column >= this.size_pGDViewControl - (2 % Int32)
                    local tick::Bool = Base.abs(jSub(jAdd(row, Base.abs(column - jDivide(this.size_pGDViewControl, (3 % Int32)))), jDivide(this.size_pGDViewControl * (2 % Int32), (3 % Int32)))) <= (1 % Int32) && column >= jDivide(this.size_pGDViewControl, (6 % Int32)) && column < jDivide(this.size_pGDViewControl * (5 % Int32), (6 % Int32))
                    pixel = (edge || (this.checked_pGDViewControl && !tick) ? ink : (0xffffffff % Int32))
                else
                    local dx::Int32 = column - thumb
                    local dy::Int32 = row - radius
                    if dx * dx + dy * dy <= radius * radius
                        pixel = ink
                    elseif column >= radius && column < width - radius && row >= radius - jDivide(this.trackHeight_pGDViewControl, (2 % Int32)) && row < radius - jDivide(this.trackHeight_pGDViewControl, (2 % Int32)) + this.trackHeight_pGDViewControl
                        pixel = (column < thumb ? ink : (0xff9ba9b8 % Int32))
                    end
                end
                this.pixels_pGDViewControl[row * width + column + 1] = pixel
                    column += Int32(1)
                end
            end
                row += Int32(1)
            end
        end
        AllBinary.drawRGB(graphics, this.pixels_pGDViewControl, (0 % Int32), width, (this.checkbox_pGDViewControl ? x : x - radius), (this.checkbox_pGDViewControl ? y : y - radius), width, this.size_pGDViewControl, true)
        nothing
end

