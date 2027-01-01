# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.ArrayList
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image

# Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
mutable struct GDAbilityBar <: JObject
    slots_pGDAbilityBar::Any
    icons_pGDAbilityBar::Any
    startX_pGDAbilityBar::Int32
    startY_pGDAbilityBar::Int32
    stepX_pGDAbilityBar::Int32
    stepY_pGDAbilityBar::Int32
    size_pGDAbilityBar::Int32
    width_pGDAbilityBar::Int32
    height_pGDAbilityBar::Int32
    stride_pGDAbilityBar::Int32
    pixels_pGDAbilityBar::Any
    useKeys_pGDAbilityBar::Bool
    time_pGDAbilityBar::Int64
    GDAbilityBar() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, false, Int64(0))
end

const GDAbilityBar_EMPTYValue = Ref{Any}(nothing)
const GDAbilityBar_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDAbilityBar})
    initializeJavaClass(GDAbilityBar)
    if !GDAbilityBar_EMPTYSet[]
        GDAbilityBar_EMPTYSet[] = true
        GDAbilityBar_EMPTYValue[] = AllBinary.newGDAbilityBar()
    end
    GDAbilityBar_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDAbilityBar}, value)
    initializeJavaClass(GDAbilityBar)
    GDAbilityBar_EMPTYSet[] = true
    GDAbilityBar_EMPTYValue[] = value
end
const GDAbilityBar_javaInit = JClassInit()
function initializeJavaClass(::Type{GDAbilityBar})
    GDAbilityBar_javaInit.state[] == 2 && return nothing
    jInitialize!(GDAbilityBar_javaInit, GDAbilityBar) do
        GDAbilityBar_EMPTYValue[] = nothing
        GDAbilityBar_EMPTYSet[] = true
        GDAbilityBar_EMPTYValue[] = AllBinary.newGDAbilityBar()
    end
    nothing
end


function initFieldsGDAbilityBar(this::GDAbilityBar)
    this.slots_pGDAbilityBar = AllBinary.newArrayList()
    this.icons_pGDAbilityBar = AllBinary.newArrayList()
    
    
    
    
    
    
    
    
    this.pixels_pGDAbilityBar = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    nothing
end


function initGDAbilityBar(this::GDAbilityBar)
        initFieldsGDAbilityBar(this)
        nothing
        nothing
end

function newGDAbilityBar()
    initializeJavaClass(GDAbilityBar)
    this = GDAbilityBar()
    initGDAbilityBar(this)
    this
end


function initGDAbilityBar(this::GDAbilityBar, atlas, names, width, height, x, y, size, spacing, vertical, keys)
        size = jAs(Int32, size)
        spacing = jAs(Int32, spacing)
        initFieldsGDAbilityBar(this)
        this.width_pGDAbilityBar = width
        this.height_pGDAbilityBar = height
        this.startX_pGDAbilityBar = x
        this.startY_pGDAbilityBar = y
        this.size_pGDAbilityBar = size
        this.stepX_pGDAbilityBar = (vertical ? (0 % Int32) : size + spacing)
        this.stepY_pGDAbilityBar = (vertical ? size + spacing : (0 % Int32))
        this.useKeys_pGDAbilityBar = keys
        for icon in jIterable(jSplit(names, ","))
            AllBinary.add(this.icons_pGDAbilityBar, icon)
        end
        local image = AllBinary.load(GDWorldImage, atlas)
        this.stride_pGDAbilityBar = AllBinary.getWidth(image)
        this.pixels_pGDAbilityBar = jNewArray(Int32, jMul(this.stride_pGDAbilityBar, AllBinary.getHeight(image)), Int32(0))
        AllBinary.getRGB(image, this.pixels_pGDAbilityBar, (0 % Int32), this.stride_pGDAbilityBar, (0 % Int32), (0 % Int32), this.stride_pGDAbilityBar, AllBinary.getHeight(image))
        nothing
end

function newGDAbilityBar(atlas, names, width, height, x, y, size, spacing, vertical, keys)
    initializeJavaClass(GDAbilityBar)
    this = GDAbilityBar()
    initGDAbilityBar(this, atlas, names, width, height, x, y, size, spacing, vertical, keys)
    this
end


function slot(this::GDAbilityBar, id)
        for slot in jIterable(this.slots_pGDAbilityBar)
            if AllBinary.equals(slot.id, id)
                return slot
            end
        end
        throw(jNewException("IllegalArgumentException", jstr("Unknown ability ") * jstr(id)))
end


function add(this::GDAbilityBar, id, name, icon, key, seconds, maximum)
        seconds = jAs(Float64, seconds)
        maximum = jAs(Int32, maximum)
        if this == staticGet_EMPTY(GDAbilityBar)
            throw(jNewException("IllegalStateException", "Uninitialized ability bar"))
        end
        local found::Bool = false
        for existing in jIterable(this.slots_pGDAbilityBar)
            if AllBinary.equals(existing.id, id)
                found = true
                break
            end
        end
        local slot = (found ? AllBinary.slot(this, id) : AllBinary.newSlot())
        slot.id = id
        slot.name = name
        slot.key = key
        slot.icon = AllBinary.indexOf(this.icons_pGDAbilityBar, icon)
        if slot.icon < (0 % Int32)
            throw(jNewException("IllegalArgumentException", jstr("Missing ability icon ") * jstr(icon)))
        end
        slot.interval = Base.max((0 % Int64), jMath_round(seconds * 1000.0))
        slot.maximum = Base.max((0 % Int32), maximum)
        AllBinary.reset(slot)
        if !found
            AllBinary.add(this.slots_pGDAbilityBar, slot)
        end
        nothing
end


function reset(this::GDAbilityBar)
        for item in jIterable(this.slots_pGDAbilityBar)
            AllBinary.reset(item)
        end
        nothing
end


function lock(this::GDAbilityBar, id, locked)
        let jO = AllBinary.slot(this, id); jO.locked = locked; end
        nothing
end


function highlight(this::GDAbilityBar, id, active)
        let jO = AllBinary.slot(this, id); jO.highlighted = active; end
        nothing
end


function triggered(this::GDAbilityBar, id)
        return AllBinary.slot(this, id).triggered
end


function locked(this::GDAbilityBar, id)
        return AllBinary.slot(this, id).locked
end


function charges(this::GDAbilityBar, id)
        return jAs(Int32, AllBinary.slot(this, id).charges)
end


function count(this::GDAbilityBar)
        return AllBinary.size(this.slots_pGDAbilityBar)
end


function key(this::GDAbilityBar, index)
        index = jAs(Int32, index)
        return AllBinary.get(this.slots_pGDAbilityBar, index).key
end


function keys(this::GDAbilityBar)
        return this.useKeys_pGDAbilityBar
end


function remaining(this::GDAbilityBar, id)
        return jAs(Int64, Base.max((0 % Int32), jSub(AllBinary.slot(this, id).deadline, this.time_pGDAbilityBar)))
end


function begin_(this::GDAbilityBar, now)
        now = jAs(Int64, now)
        this.time_pGDAbilityBar = now
        for item in jIterable(this.slots_pGDAbilityBar)
            AllBinary.advance(item, now)
        end
        nothing
end


function input(this::GDAbilityBar, index, held, pressed)
        index = jAs(Int32, index)
        local slot = AllBinary.get(this.slots_pGDAbilityBar, index)
        if pressed || (held && !slot.held)
            AllBinary.trigger(slot, this.time_pGDAbilityBar)
        end
        slot.held = held
        nothing
end


function at(this::GDAbilityBar, x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(this.slots_pGDAbilityBar)
            local dx::Int32 = x - this.startX_pGDAbilityBar - index * this.stepX_pGDAbilityBar
            local dy::Int32 = y - this.startY_pGDAbilityBar - index * this.stepY_pGDAbilityBar
            if dx >= (0 % Int32) && dx < this.size_pGDAbilityBar && dy >= (0 % Int32) && dy < this.size_pGDAbilityBar
                return index
            end
                index += Int32(1)
            end
        end
        return -(1 % Int32)
end


function click(this::GDAbilityBar, x1, y1, x2, y2)
        x1 = jAs(Int32, x1)
        y1 = jAs(Int32, y1)
        x2 = jAs(Int32, x2)
        y2 = jAs(Int32, y2)
        local index::Int32 = AllBinary.at(this, x1, y1)
        if index >= (0 % Int32) && index == AllBinary.at(this, x2, y2)
            AllBinary.trigger(AllBinary.get(this.slots_pGDAbilityBar, index), this.time_pGDAbilityBar)
        end
        nothing
end


function draw(this::GDAbilityBar, graphics::jOverloadType(:Graphics), index, x, y, rows)
        index = jAs(Int32, index)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        rows = jAs(Int32, rows)
        local start::Int32 = this.size_pGDAbilityBar - rows
        if rows > (0 % Int32)
            local offset::Int32 = (this.height_pGDAbilityBar + jDivide(index, (4 % Int32)) * this.size_pGDAbilityBar + start) * this.stride_pGDAbilityBar + index % (4 % Int32) * this.size_pGDAbilityBar
            AllBinary.drawRGB(graphics, this.pixels_pGDAbilityBar, offset, this.stride_pGDAbilityBar, x, y + start, this.size_pGDAbilityBar, rows, true)
        end
        nothing
end


function label(this::GDAbilityBar, graphics::jOverloadType(:Graphics), value, kind, x, y)
        kind = jAs(Int32, kind)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local first::Int32 = this.height_pGDAbilityBar + this.size_pGDAbilityBar * (jDivide((AllBinary.size(this.icons_pGDAbilityBar) + (6 % Int32)), (4 % Int32)))
        let
            local i::Int32 = (0 % Int32)
            while i < jLength(value)
            local glyph::Int32 = jIndexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", AllBinary.toUpperCase(Character, jCharAt(value, i)))
            if glyph < (0 % Int32)
                @goto jNext7
            end
            local offset::Int32 = (first + (kind + jDivide(glyph, (10 % Int32))) * (30 % Int32)) * this.stride_pGDAbilityBar + glyph % (10 % Int32) * (28 % Int32)
            AllBinary.drawRGB(graphics, this.pixels_pGDAbilityBar, offset, this.stride_pGDAbilityBar, x + i * (16 % Int32), y, (28 % Int32), (30 % Int32), true)
                @label jNext7
                i += Int32(1)
            end
        end
        nothing
end


function paint(this::GDAbilityBar, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        AllBinary.drawRGB(graphics, this.pixels_pGDAbilityBar, (0 % Int32), this.stride_pGDAbilityBar, x, y, this.width_pGDAbilityBar, this.height_pGDAbilityBar, true)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(this.slots_pGDAbilityBar)
            local slot = AllBinary.get(this.slots_pGDAbilityBar, index)
            local left::Int32 = x + this.startX_pGDAbilityBar + index * this.stepX_pGDAbilityBar
            local top::Int32 = y + this.startY_pGDAbilityBar + index * this.stepY_pGDAbilityBar
            AllBinary.draw(this, graphics, slot.icon, left, top, this.size_pGDAbilityBar)
            if slot.highlighted
                AllBinary.draw(this, graphics, AllBinary.size(this.icons_pGDAbilityBar) + (1 % Int32), left, top, this.size_pGDAbilityBar)
            end
            if slot.locked
                AllBinary.draw(this, graphics, AllBinary.size(this.icons_pGDAbilityBar), left, top, this.size_pGDAbilityBar)
            end
            local remaining::Int64 = Base.max((0 % Int32), jSub(slot.deadline, this.time_pGDAbilityBar))
            if remaining > Int64(0) && slot.interval > (0 % Int32)
                AllBinary.draw(this, graphics, AllBinary.size(this.icons_pGDAbilityBar) + (2 % Int32), left, top, jNarrow(Int32, Base.min(this.size_pGDAbilityBar, jDivide(remaining * jNarrow(Int64, this.size_pGDAbilityBar), slot.interval))))
                AllBinary.label(this, graphics, jstr(jDivide((remaining + Int64(999)), Int64(1000))), (5 % Int32), left + jDivide(this.size_pGDAbilityBar, (2 % Int32)) - (14 % Int32), top + jDivide(this.size_pGDAbilityBar, (2 % Int32)) - (12 % Int32))
            end
            if this.useKeys_pGDAbilityBar
                AllBinary.label(this, graphics, slot.key, (0 % Int32), left, top - (3 % Int32))
            end
            if slot.maximum > (0 % Int32)
                AllBinary.label(this, graphics, jstr(slot.charges), (4 % Int32), left + this.size_pGDAbilityBar - (29 % Int32), top + this.size_pGDAbilityBar - (31 % Int32))
            end
                index += Int32(1)
            end
        end
        nothing
end

mutable struct Slot <: JObject
    id::Any
    name::Any
    key::Any
    icon::Int32
    interval::Int64
    deadline::Int64
    maximum::Int32
    charges::Int32
    locked::Bool
    highlighted::Bool
    triggered::Bool
    held::Bool
    Slot() = new(nothing, nothing, nothing, Int32(0), Int64(0), Int64(0), Int32(0), Int32(0), false, false, false, false)
end


function initFieldsSlot(this::Slot)
        this.id = ""
        this.name = ""
        this.key = ""
        
        
        
        
        
        
        
        
        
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
    

function reset(this::Slot)
            this.deadline = Int64(0)
            this.charges = this.maximum
        nothing
end
    

function advance(this::Slot, now)
        now = jAs(Int64, now)
            this.triggered = false
            if this.deadline == Int64(0) || this.deadline > now
                return
            end
            if this.maximum > (0 % Int32) && this.charges < this.maximum
                this.charges += Int32(1)
            end
            this.deadline = (this.charges < this.maximum ? now + this.interval : Int64(0))
        nothing
end
    

function trigger(this::Slot, now)
        now = jAs(Int64, now)
            if this.locked || this.triggered || ((this.maximum == (0 % Int32) ? this.deadline > now : this.charges == (0 % Int32)))
                return
            end
            if this.maximum > (0 % Int32)
                this.charges -= Int32(1)
            end
            if this.interval > Int64(0) && this.deadline == Int64(0)
                this.deadline = now + this.interval
            end
            this.triggered = true
        nothing
end

