# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.graphics.GPoint

# Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
mutable struct GDRelativePointer <: JObject
    active_pGDRelativePointer::Bool
    contact_pGDRelativePointer::Bool
    releaseWithContact_pGDRelativePointer::Bool
    contactId_pGDRelativePointer::Int32
    x_pGDRelativePointer::Int32
    y_pGDRelativePointer::Int32
    sampled_pGDRelativePointer::Bool
    dx::Float64
    dy::Float64
    touchSpeed::Float64
    GDRelativePointer() = new(false, false, false, Int32(0), Int32(0), Int32(0), false, 0.0, 0.0, 0.0)
end

const GDRelativePointer_DEFAULT_TOUCH_SPEEDValue = Ref{Float64}(0.0)
const GDRelativePointer_DEFAULT_TOUCH_SPEEDSet = Ref(false)
function staticGet_DEFAULT_TOUCH_SPEED(::Type{GDRelativePointer})
    if !GDRelativePointer_DEFAULT_TOUCH_SPEEDSet[]
        GDRelativePointer_DEFAULT_TOUCH_SPEEDSet[] = true
        GDRelativePointer_DEFAULT_TOUCH_SPEEDValue[] = 2.0
    end
    GDRelativePointer_DEFAULT_TOUCH_SPEEDValue[]
end
function staticSet_DEFAULT_TOUCH_SPEED(::Type{GDRelativePointer}, value)
    GDRelativePointer_DEFAULT_TOUCH_SPEEDSet[] = true
    GDRelativePointer_DEFAULT_TOUCH_SPEEDValue[] = value
end

function initFieldsGDRelativePointer(this::GDRelativePointer)
    
    
    
    
    
    
    
    
    
    this.touchSpeed = staticGet_DEFAULT_TOUCH_SPEED(GDRelativePointer)
    nothing
end

function initGDRelativePointer(this::GDRelativePointer)
    initFieldsGDRelativePointer(this)
end

function newGDRelativePointer()
    this = GDRelativePointer()
    initGDRelativePointer(this)
    this
end


function active(this::GDRelativePointer)
        return this.active_pGDRelativePointer
end


function request(this::GDRelativePointer, mouseX, mouseY)
        if this.active_pGDRelativePointer
            return
        end
        this.active_pGDRelativePointer = true
        this.releaseWithContact_pGDRelativePointer = this.contact_pGDRelativePointer
        if !this.contact_pGDRelativePointer
            this.x_pGDRelativePointer = mouseX
            this.y_pGDRelativePointer = mouseY
        end
        this.sampled_pGDRelativePointer = true
        this.dx = 0.0
        this.dy = 0.0
        nothing
end


function exit(this::GDRelativePointer)
        this.active_pGDRelativePointer = false
        this.releaseWithContact_pGDRelativePointer = false
        this.dx = 0.0
        this.dy = 0.0
        nothing
end


function reset(this::GDRelativePointer)
        AllBinary.exit(this)
        this.contact_pGDRelativePointer = false
        this.sampled_pGDRelativePointer = false
        this.touchSpeed = staticGet_DEFAULT_TOUCH_SPEED(GDRelativePointer)
        nothing
end


function pressed(this::GDRelativePointer, id, point::jOverloadType(:GPoint))
        if this.contact_pGDRelativePointer && this.contactId_pGDRelativePointer != id
            return
        end
        this.contact_pGDRelativePointer = true
        this.contactId_pGDRelativePointer = id
        this.x_pGDRelativePointer = AllBinary.getX(point)
        this.y_pGDRelativePointer = AllBinary.getY(point)
        this.sampled_pGDRelativePointer = true
        nothing
end


function moved(this::GDRelativePointer, id, point::jOverloadType(:GPoint), ended)
        if !this.contact_pGDRelativePointer || id != this.contactId_pGDRelativePointer
            return
        end
        if this.active_pGDRelativePointer
            this.dx = jCompound(jAdd, this.dx, jMul((jSub(AllBinary.getX(point), this.x_pGDRelativePointer)), this.touchSpeed))
            this.dy = jCompound(jAdd, this.dy, jMul((jSub(AllBinary.getY(point), this.y_pGDRelativePointer)), this.touchSpeed))
        end
        this.x_pGDRelativePointer = AllBinary.getX(point)
        this.y_pGDRelativePointer = AllBinary.getY(point)
        this.sampled_pGDRelativePointer = true
        if ended
            this.contact_pGDRelativePointer = false
            if this.releaseWithContact_pGDRelativePointer
                AllBinary.exit(this)
            end
        end
        nothing
end


function hover(this::GDRelativePointer, mouseX, mouseY)
        mouseX = jAs(Int32, mouseX)
        mouseY = jAs(Int32, mouseY)
        if !this.active_pGDRelativePointer || this.contact_pGDRelativePointer || this.sampled_pGDRelativePointer
            return
        end
        this.dx += Float64(mouseX - this.x_pGDRelativePointer)
        this.dy += Float64(mouseY - this.y_pGDRelativePointer)
        this.x_pGDRelativePointer = mouseX
        this.y_pGDRelativePointer = mouseY
        this.sampled_pGDRelativePointer = true
        nothing
end


function finishFrame(this::GDRelativePointer)
        this.sampled_pGDRelativePointer = false
        this.dx = 0.0
        this.dy = 0.0
        nothing
end

