# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics

# The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
mutable struct GDFlashTransition <: JObject
    clock_pGDFlashTransition::Any
    start_pGDFlashTransition::Int64
    duration_pGDFlashTransition::Int64
    color_pGDFlashTransition::Int32
    opacity_pGDFlashTransition::Int32
    type__pGDFlashTransition::Any
    direction_pGDFlashTransition::Any
    row_pGDFlashTransition::Any
    GDFlashTransition() = new(nothing, Int64(0), Int64(0), Int32(0), Int32(0), nothing, nothing, nothing)
end

const GDFlashTransition_NONEValue = Ref{Any}(nothing)
const GDFlashTransition_NONESet = Ref(false)
function staticGet_NONE(::Type{GDFlashTransition})
    if !GDFlashTransition_NONESet[]
        GDFlashTransition_NONESet[] = true
        GDFlashTransition_NONEValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    GDFlashTransition_NONEValue[]
end
function staticSet_NONE(::Type{GDFlashTransition}, value)
    GDFlashTransition_NONESet[] = true
    GDFlashTransition_NONEValue[] = value
end

function initFieldsGDFlashTransition(this::GDFlashTransition)
    
    
    
    
    
    
    
    this.row_pGDFlashTransition = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end


function initGDFlashTransition(this::GDFlashTransition, clock::jOverloadType(:GDInstructionState), color, seconds, type_, direction, opacity)
        color = jAs(Int32, color)
        seconds = jAs(Float64, seconds)
        opacity = jAs(Int32, opacity)
        initFieldsGDFlashTransition(this)
        this.clock_pGDFlashTransition = clock
        this.start_pGDFlashTransition = AllBinary.sceneTime(clock)
        this.duration_pGDFlashTransition = Base.max((0 % Int64), jMath_round(seconds * 1000.0))
        this.color_pGDFlashTransition = color & (0xffffff % Int32)
        this.opacity_pGDFlashTransition = (opacity <= (0 % Int32) ? (255 % Int32) : Base.min((255 % Int32), opacity))
        this.type__pGDFlashTransition = (Base.isempty(type_) ? "Flash" : type_)
        this.direction_pGDFlashTransition = direction
        nothing
end

function newGDFlashTransition(clock::jOverloadType(:GDInstructionState), color, seconds, type_, direction, opacity)
    initializeJavaClass(GDFlashTransition)
    this = GDFlashTransition()
    initGDFlashTransition(this, clock, color, seconds, type_, direction, opacity)
    this
end


function ended(this::GDFlashTransition)
        return jSub(AllBinary.sceneTime(this.clock_pGDFlashTransition), this.start_pGDFlashTransition) >= this.duration_pGDFlashTransition
end


function progress(this::GDFlashTransition)
        local elapsed::Int64 = Base.max((0 % Int64), jSub(AllBinary.sceneTime(this.clock_pGDFlashTransition), this.start_pGDFlashTransition))
        local t::Float64 = (this.duration_pGDFlashTransition == Int64(0) ? (1 % Int32) : Base.min(1.0, jDivide(Float64(elapsed), Float64(this.duration_pGDFlashTransition))))
        if (this.direction_pGDFlashTransition == "Backward")
            return 1.0 - t
        end
        if (this.direction_pGDFlashTransition == "Both")
            return jAs(Float64, Base.min(2.0 * t, 2.0 * (1.0 - t)))
        end
        return t
end


function paint(this::GDFlashTransition, graphics::jOverloadType(:Graphics))
        local progress::Float64 = AllBinary.progress(this)
        if progress <= 0.0
            return
        end
        local left::Int32 = AllBinary.getClipX(graphics)
        local top::Int32 = AllBinary.getClipY(graphics)
        local width::Int32 = AllBinary.getClipWidth(graphics)
        local height::Int32 = AllBinary.getClipHeight(graphics)
        if width <= (0 % Int32) || height <= (0 % Int32)
            return
        end
        local alpha::Int32 = ((this.type__pGDFlashTransition == "Flash") ? jNarrow(Int32, jMath_round(progress * Float64(this.opacity_pGDFlashTransition))) : this.opacity_pGDFlashTransition)
        if alpha == (0 % Int32)
            return
        end
        local w::Int32 = ((this.type__pGDFlashTransition == "Horizontal") ? jNarrow(Int32, jMath_round(progress * Float64(width))) : width)
        local h::Int32 = ((this.type__pGDFlashTransition == "Vertical") ? jNarrow(Int32, jMath_round(progress * Float64(height))) : height)
        if w == (0 % Int32) || h == (0 % Int32)
            return
        end
        local circle::Bool = (this.type__pGDFlashTransition == "Circular") && progress < 1.0
        local radius::Int32 = (jToInt32(jMath_ceil((jMath_hypot(width, height) * 0.5 + 1.0) * progress)) % Int32)
        if alpha == (255 % Int32)
            local original::Int32 = AllBinary.getColor(graphics)
            try
                AllBinary.setColor(graphics, (0xff000000 % Int32) | this.color_pGDFlashTransition)
                if circle
                    AllBinary.fillArc(graphics, left + jDivide(width, (2 % Int32)) - radius, top + jDivide(height, (2 % Int32)) - radius, radius * (2 % Int32), radius * (2 % Int32), (0 % Int32), (360 % Int32))
                else
                    AllBinary.fillRect(graphics, left, top, w, h)
                end
            finally
                AllBinary.setColor(graphics, original)
            end
            return
        end
        if jArrayLength(this.row_pGDFlashTransition) < w
            this.row_pGDFlashTransition = jNewArray(Int32, w, Int32(0))
        end
        AllBinary.fill(Arrays, this.row_pGDFlashTransition, (alpha << (24 % Int32)) | this.color_pGDFlashTransition)
        let
            local y::Int32 = (0 % Int32)
            while y < h
            local inset::Int32 = (0 % Int32)
            if circle
                local dy::Int32 = y - jDivide(height, (2 % Int32))
                if Base.abs(dy) >= radius
                    @goto jNext1
                end
                local half::Int32 = (jToInt32(jMath_sqrt(Float64(radius) * Float64(radius) - Float64(dy) * Float64(dy))) % Int32)
                inset = Base.max((0 % Int32), jDivide(width, (2 % Int32)) - half)
            end
            AllBinary.drawRGB(graphics, this.row_pGDFlashTransition, (0 % Int32), w, left + inset, top + y, w - (2 % Int32) * inset, (1 % Int32), true)
                @label jNext1
                y += Int32(1)
            end
        end
        nothing
end

