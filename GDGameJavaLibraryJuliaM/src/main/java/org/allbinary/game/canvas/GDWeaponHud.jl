# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer

# Local weapon HUD. The firing behavior remains the source of ammunition counts. 
mutable struct GDWeaponHud <: JObject
    slots_pGDWeaponHud::Any
    hotkeys_pGDWeaponHud::Bool
    width_pGDWeaponHud::Int32
    height_pGDWeaponHud::Int32
    bounds_pGDWeaponHud::Any
    selected_pGDWeaponHud::Int32
    changedFrame_pGDWeaponHud::Int64
    lastInput_pGDWeaponHud::Int64
    flashUntil_pGDWeaponHud::Int64
    flashColor_pGDWeaponHud::Int32
    remaining_pGDWeaponHud::Float64
    duration_pGDWeaponHud::Float64
    GDWeaponHud() = new(nothing, false, Int32(0), Int32(0), nothing, Int32(0), Int64(0), Int64(0), Int64(0), Int32(0), 0.0, 0.0)
end

const GDWeaponHud_EMPTYValue = Ref{Any}(nothing)
const GDWeaponHud_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDWeaponHud})
    initializeJavaClass(GDWeaponHud)
    if !GDWeaponHud_EMPTYSet[]
        GDWeaponHud_EMPTYSet[] = true
        GDWeaponHud_EMPTYValue[] = AllBinary.newGDWeaponHud((0 % Int32), (0 % Int32), false)
    end
    GDWeaponHud_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_EMPTYSet[] = true
    GDWeaponHud_EMPTYValue[] = value
end
const GDWeaponHud_PANELValue = Ref{Int32}(Int32(0))
const GDWeaponHud_PANELSet = Ref(false)
function staticGet_PANEL(::Type{GDWeaponHud})
    if !GDWeaponHud_PANELSet[]
        GDWeaponHud_PANELSet[] = true
        GDWeaponHud_PANELValue[] = (0x142231 % Int32)
    end
    GDWeaponHud_PANELValue[]
end
function staticSet_PANEL(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_PANELSet[] = true
    GDWeaponHud_PANELValue[] = value
end
const GDWeaponHud_TEXTValue = Ref{Int32}(Int32(0))
const GDWeaponHud_TEXTSet = Ref(false)
function staticGet_TEXT(::Type{GDWeaponHud})
    if !GDWeaponHud_TEXTSet[]
        GDWeaponHud_TEXTSet[] = true
        GDWeaponHud_TEXTValue[] = (0xf3f6ff % Int32)
    end
    GDWeaponHud_TEXTValue[]
end
function staticSet_TEXT(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_TEXTSet[] = true
    GDWeaponHud_TEXTValue[] = value
end
const GDWeaponHud_ACTIVEValue = Ref{Int32}(Int32(0))
const GDWeaponHud_ACTIVESet = Ref(false)
function staticGet_ACTIVE(::Type{GDWeaponHud})
    if !GDWeaponHud_ACTIVESet[]
        GDWeaponHud_ACTIVESet[] = true
        GDWeaponHud_ACTIVEValue[] = (0x52dcff % Int32)
    end
    GDWeaponHud_ACTIVEValue[]
end
function staticSet_ACTIVE(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_ACTIVESet[] = true
    GDWeaponHud_ACTIVEValue[] = value
end
const GDWeaponHud_LOWValue = Ref{Int32}(Int32(0))
const GDWeaponHud_LOWSet = Ref(false)
function staticGet_LOW(::Type{GDWeaponHud})
    if !GDWeaponHud_LOWSet[]
        GDWeaponHud_LOWSet[] = true
        GDWeaponHud_LOWValue[] = (0xff9455 % Int32)
    end
    GDWeaponHud_LOWValue[]
end
function staticSet_LOW(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_LOWSet[] = true
    GDWeaponHud_LOWValue[] = value
end
const GDWeaponHud_DISABLEDValue = Ref{Int32}(Int32(0))
const GDWeaponHud_DISABLEDSet = Ref(false)
function staticGet_DISABLED(::Type{GDWeaponHud})
    if !GDWeaponHud_DISABLEDSet[]
        GDWeaponHud_DISABLEDSet[] = true
        GDWeaponHud_DISABLEDValue[] = (0x405063 % Int32)
    end
    GDWeaponHud_DISABLEDValue[]
end
function staticSet_DISABLED(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_DISABLEDSet[] = true
    GDWeaponHud_DISABLEDValue[] = value
end
const GDWeaponHud_FLASH_MILLISValue = Ref{Int32}(Int32(0))
const GDWeaponHud_FLASH_MILLISSet = Ref(false)
function staticGet_FLASH_MILLIS(::Type{GDWeaponHud})
    if !GDWeaponHud_FLASH_MILLISSet[]
        GDWeaponHud_FLASH_MILLISSet[] = true
        GDWeaponHud_FLASH_MILLISValue[] = (120 % Int32)
    end
    GDWeaponHud_FLASH_MILLISValue[]
end
function staticSet_FLASH_MILLIS(::Type{GDWeaponHud}, value)
    initializeJavaClass(GDWeaponHud)
    GDWeaponHud_FLASH_MILLISSet[] = true
    GDWeaponHud_FLASH_MILLISValue[] = value
end
const GDWeaponHud_javaInit = JClassInit()
function initializeJavaClass(::Type{GDWeaponHud})
    GDWeaponHud_javaInit.state[] == 2 && return nothing
    jInitialize!(GDWeaponHud_javaInit, GDWeaponHud) do
        GDWeaponHud_EMPTYValue[] = nothing
        GDWeaponHud_EMPTYSet[] = true
        GDWeaponHud_PANELValue[] = (0x142231 % Int32)
        GDWeaponHud_PANELSet[] = true
        GDWeaponHud_TEXTValue[] = (0xf3f6ff % Int32)
        GDWeaponHud_TEXTSet[] = true
        GDWeaponHud_ACTIVEValue[] = (0x52dcff % Int32)
        GDWeaponHud_ACTIVESet[] = true
        GDWeaponHud_LOWValue[] = (0xff9455 % Int32)
        GDWeaponHud_LOWSet[] = true
        GDWeaponHud_DISABLEDValue[] = (0x405063 % Int32)
        GDWeaponHud_DISABLEDSet[] = true
        GDWeaponHud_FLASH_MILLISValue[] = (120 % Int32)
        GDWeaponHud_FLASH_MILLISSet[] = true
        GDWeaponHud_EMPTYValue[] = AllBinary.newGDWeaponHud((0 % Int32), (0 % Int32), false)
        GDWeaponHud_PANELValue[] = (0x142231 % Int32)
        GDWeaponHud_TEXTValue[] = (0xf3f6ff % Int32)
        GDWeaponHud_ACTIVEValue[] = (0x52dcff % Int32)
        GDWeaponHud_LOWValue[] = (0xff9455 % Int32)
        GDWeaponHud_DISABLEDValue[] = (0x405063 % Int32)
        GDWeaponHud_FLASH_MILLISValue[] = (120 % Int32)
    end
    nothing
end


function initFieldsGDWeaponHud(this::GDWeaponHud)
    this.slots_pGDWeaponHud = AllBinary.newArrayList()
    
    
    
    this.bounds_pGDWeaponHud = jNewArray(Int32, (2 % Int32), Int32(0))
    
    this.changedFrame_pGDWeaponHud = jNarrow(Int64, -(1 % Int32))
    this.lastInput_pGDWeaponHud = jNarrow(Int64, -(1 % Int32))
    
    
    
    
    nothing
end


function initGDWeaponHud(this::GDWeaponHud, width, height, hotkeys)
        initFieldsGDWeaponHud(this)
        this.width_pGDWeaponHud = width
        this.height_pGDWeaponHud = height
        this.hotkeys_pGDWeaponHud = hotkeys
        nothing
end

function newGDWeaponHud(width, height, hotkeys)
    initializeJavaClass(GDWeaponHud)
    this = GDWeaponHud()
    initGDWeaponHud(this, width, height, hotkeys)
    this
end


function setSlot(this::GDWeaponHud, index, name, magazine, capacity, reserve, locked)
        index = jAs(Int32, index)
        magazine = jAs(Int32, magazine)
        capacity = jAs(Int32, capacity)
        reserve = jAs(Int32, reserve)
        if index < (1 % Int32) || index > (64 % Int32)
            return
        end
        while AllBinary.size(this.slots_pGDWeaponHud) < index
            AllBinary.add(this.slots_pGDWeaponHud, AllBinary.newSlot())
        end
        local slot = AllBinary.get(this.slots_pGDWeaponHud, index - (1 % Int32))
        slot.name = name
        slot.locked = locked
        AllBinary.ammo(GDWeaponHud, slot, magazine, capacity, reserve)
        if this.selected_pGDWeaponHud == (0 % Int32) && !locked
            this.selected_pGDWeaponHud = index
        end
        this.bounds_pGDWeaponHud = jNewArray(Int32, (2 % Int32) + AllBinary.size(this.slots_pGDWeaponHud) * (4 % Int32), Int32(0))
        local step::Int32 = jDivide(this.width_pGDWeaponHud, AllBinary.size(this.slots_pGDWeaponHud))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.slots_pGDWeaponHud)
            local at::Int32 = (2 % Int32) + (4 % Int32) * i
            this.bounds_pGDWeaponHud[at + 1] = step * i
            this.bounds_pGDWeaponHud[at + (1 % Int32) + 1] = jDivide(this.height_pGDWeaponHud * (2 % Int32), (3 % Int32))
            this.bounds_pGDWeaponHud[at + (2 % Int32) + 1] = step - (2 % Int32)
            this.bounds_pGDWeaponHud[at + (3 % Int32) + 1] = jDivide(this.height_pGDWeaponHud, (3 % Int32))
                i += Int32(1)
            end
        end
        nothing
end


function ammo(::Type{GDWeaponHud}, slot::jOverloadType(:Slot), magazine, capacity, reserve)
        initializeJavaClass(GDWeaponHud)
        magazine = jAs(Int32, magazine)
        capacity = jAs(Int32, capacity)
        slot.capacity = Base.max((1 % Int32), capacity)
        slot.magazine = Base.min(slot.capacity, magazine)
        slot.reserve = reserve
        nothing
end


function select(this::GDWeaponHud, index, frame)
        index = jAs(Int32, index)
        frame = jAs(Int64, frame)
        if index < (1 % Int32) || index > AllBinary.size(this.slots_pGDWeaponHud) || this.selected_pGDWeaponHud == index || AllBinary.get(this.slots_pGDWeaponHud, index - (1 % Int32)).locked
            return
        end
        this.selected_pGDWeaponHud = index
        this.changedFrame_pGDWeaponHud = frame
        nothing
end


function selected(this::GDWeaponHud)
        return this.selected_pGDWeaponHud
end


function changed(this::GDWeaponHud, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        local frame::Int64 = AllBinary.frameIndex(state)
        if this.lastInput_pGDWeaponHud != frame && AllBinary.layerVisible(state, layer.gdObject.gdLayerName)
            this.lastInput_pGDWeaponHud = frame
            local hit::Int32 = AllBinary.titleHit(state, layer, this.bounds_pGDWeaponHud)
            if hit >= (0 % Int32)
                AllBinary.select(this, hit + (1 % Int32), frame)
            elseif this.hotkeys_pGDWeaponHud
                if AllBinary.justPressed(state, "q") && !AllBinary.isEmpty(this.slots_pGDWeaponHud)
                    AllBinary.select(this, this.selected_pGDWeaponHud % AllBinary.size(this.slots_pGDWeaponHud) + (1 % Int32), frame)
                end
                let
                    local i::Int32 = (1 % Int32)
                    while i <= AllBinary.size(this.slots_pGDWeaponHud)
                    if AllBinary.justPressed(state, jstr("Num") * jstr(i))
                        AllBinary.select(this, i, frame)
                    end
                        i += Int32(1)
                    end
                end
            end
        end
        return this.changedFrame_pGDWeaponHud == frame
end


function ammo(this::GDWeaponHud, magazine, capacity, reserve)
        magazine = jAs(Int32, magazine)
        capacity = jAs(Int32, capacity)
        reserve = jAs(Int32, reserve)
        if this.selected_pGDWeaponHud > (0 % Int32)
            AllBinary.ammo(GDWeaponHud, AllBinary.get(this.slots_pGDWeaponHud, this.selected_pGDWeaponHud - (1 % Int32)), magazine, capacity, reserve)
        end
        nothing
end


function reload(this::GDWeaponHud, remaining, duration)
        remaining = jAs(Float64, remaining)
        duration = jAs(Float64, duration)
        this.remaining_pGDWeaponHud = Base.max((0 % Int32), remaining)
        this.duration_pGDWeaponHud = Base.max((0 % Int32), duration)
        nothing
end


function flash(this::GDWeaponHud, now, empty)
        now = jAs(Int64, now)
        this.flashUntil_pGDWeaponHud = now + jNarrow(Int64, staticGet_FLASH_MILLIS(GDWeaponHud))
        this.flashColor_pGDWeaponHud = (empty ? staticGet_LOW(GDWeaponHud) : staticGet_TEXT(GDWeaponHud))
        nothing
end


function paint(this::GDWeaponHud, graphics::jOverloadType(:Graphics), x, y, now)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        now = jAs(Int64, now)
        if this.selected_pGDWeaponHud == (0 % Int32)
            return
        end
        local slot = AllBinary.get(this.slots_pGDWeaponHud, this.selected_pGDWeaponHud - (1 % Int32))
        local color::Int32 = AllBinary.getColor(graphics)
        local accent::Int32 = (now < this.flashUntil_pGDWeaponHud ? this.flashColor_pGDWeaponHud : (slot.magazine >= (0 % Int32) && jMul(slot.magazine, (4 % Int32)) <= slot.capacity ? staticGet_LOW(GDWeaponHud) : staticGet_ACTIVE(GDWeaponHud)))
        AllBinary.box(GDSettingsDialog, graphics, x, y, this.width_pGDWeaponHud, this.height_pGDWeaponHud, staticGet_PANEL(GDWeaponHud))
        local label = (slot.magazine < (0 % Int32) ? "Unlimited" : jstr(jstr(slot.magazine) * jstr(" / ")) * jstr(((slot.reserve < (0 % Int32) ? "Unlimited" : slot.reserve))))
        AllBinary.text(GDSettingsDialog, graphics, slot.name, x + (8 % Int32), y + jDivide(this.height_pGDWeaponHud, (6 % Int32)), staticGet_TEXT(GDWeaponHud))
        AllBinary.text(GDSettingsDialog, graphics, label, x + (8 % Int32), y + jDivide(this.height_pGDWeaponHud * (2 % Int32), (5 % Int32)), accent)
        local fill::Float64 = (this.remaining_pGDWeaponHud > 0.0 && this.duration_pGDWeaponHud > 0.0 ? Base.max((0 % Int32), 1.0 - jDivide(this.remaining_pGDWeaponHud, this.duration_pGDWeaponHud)) : (slot.magazine < (0 % Int32) ? (1 % Int32) : jDivide(Float64(slot.magazine), slot.capacity)))
        AllBinary.setColor(graphics, (0xff000000 % Int32) | accent)
        AllBinary.fillRect(graphics, x + (8 % Int32), y + jDivide(this.height_pGDWeaponHud * (11 % Int32), (20 % Int32)), (jToInt32((Float64((this.width_pGDWeaponHud - (16 % Int32))) * fill)) % Int32), (4 % Int32))
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.slots_pGDWeaponHud)
            local at::Int32 = (2 % Int32) + (4 % Int32) * i
            local left::Int32 = x + this.bounds_pGDWeaponHud[at + 1]
            local top::Int32 = y + this.bounds_pGDWeaponHud[at + (1 % Int32) + 1]
            local w::Int32 = this.bounds_pGDWeaponHud[at + (2 % Int32) + 1]
            local h::Int32 = this.bounds_pGDWeaponHud[at + (3 % Int32) + 1]
            AllBinary.box(GDSettingsDialog, graphics, left, top, w, h, (this.selected_pGDWeaponHud == i + (1 % Int32) ? accent : staticGet_DISABLED(GDWeaponHud)))
            AllBinary.text(GDSettingsDialog, graphics, (AllBinary.get(this.slots_pGDWeaponHud, i).locked ? "-" : jstr(i + (1 % Int32))), left + jDivide(w, (2 % Int32)) - (4 % Int32), top + jDivide(h, (2 % Int32)), (this.selected_pGDWeaponHud == i + (1 % Int32) ? staticGet_PANEL(GDWeaponHud) : staticGet_TEXT(GDWeaponHud)))
                i += Int32(1)
            end
        end
        AllBinary.setColor(graphics, color)
        nothing
end

mutable struct Slot <: JObject
    name::Any
    magazine::Int32
    capacity::Int32
    reserve::Int32
    locked::Bool
    Slot() = new(nothing, Int32(0), Int32(0), Int32(0), false)
end


function initFieldsSlot(this::Slot)
        this.name = ""
        
        
        
        
    nothing
end

function initSlot(this::Slot)
    initFieldsSlot(this)
end

function newSlot()
    this = Slot()
    initSlot(this)
    this
end

