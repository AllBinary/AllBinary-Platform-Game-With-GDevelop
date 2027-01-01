# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer

# Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
mutable struct GDUpgradePicker <: JObject
    cards_pGDUpgradePicker::Any
    originalTitle_pGDUpgradePicker::Any
    originalSubtitle_pGDUpgradePicker::Any
    originalRerollText_pGDUpgradePicker::Any
    originalCount_pGDUpgradePicker::Int32
    spacing_pGDUpgradePicker::Int32
    pause_pGDUpgradePicker::Bool
    darken_pGDUpgradePicker::Bool
    escape_pGDUpgradePicker::Bool
    lastFrame_pGDUpgradePicker::Int64
    pickedFrame_pGDUpgradePicker::Int64
    rerollFrame_pGDUpgradePicker::Int64
    picked_pGDUpgradePicker::Any
    focused_pGDUpgradePicker::Int32
    bounds_pGDUpgradePicker::Any
    opened_pGDUpgradePicker::Bool
    previousScale_pGDUpgradePicker::Float64
    title::Any
    subtitle::Any
    rerollText::Any
    rerolls::Int32
    GDUpgradePicker() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), false, false, false, Int64(0), Int64(0), Int64(0), nothing, Int32(0), nothing, false, 0.0, nothing, nothing, nothing, Int32(0))
end

const GDUpgradePicker_EMPTYValue = Ref{Any}(nothing)
const GDUpgradePicker_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDUpgradePicker})
    initializeJavaClass(GDUpgradePicker)
    if !GDUpgradePicker_EMPTYSet[]
        GDUpgradePicker_EMPTYSet[] = true
        GDUpgradePicker_EMPTYValue[] = AllBinary.newGDUpgradePicker("", "", "", (0 % Int32), (0 % Int32), false, false, false)
    end
    GDUpgradePicker_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDUpgradePicker}, value)
    initializeJavaClass(GDUpgradePicker)
    GDUpgradePicker_EMPTYSet[] = true
    GDUpgradePicker_EMPTYValue[] = value
end
const GDUpgradePicker_javaInit = JClassInit()
function initializeJavaClass(::Type{GDUpgradePicker})
    GDUpgradePicker_javaInit.state[] == 2 && return nothing
    jInitialize!(GDUpgradePicker_javaInit, GDUpgradePicker) do
        GDUpgradePicker_EMPTYValue[] = nothing
        GDUpgradePicker_EMPTYSet[] = true
        GDUpgradePicker_EMPTYValue[] = AllBinary.newGDUpgradePicker("", "", "", (0 % Int32), (0 % Int32), false, false, false)
    end
    nothing
end


function initFieldsGDUpgradePicker(this::GDUpgradePicker)
    this.cards_pGDUpgradePicker = AllBinary.newArrayList()
    
    
    
    
    
    
    
    
    this.lastFrame_pGDUpgradePicker = jNarrow(Int64, -(1 % Int32))
    this.pickedFrame_pGDUpgradePicker = jNarrow(Int64, -(1 % Int32))
    this.rerollFrame_pGDUpgradePicker = jNarrow(Int64, -(1 % Int32))
    this.picked_pGDUpgradePicker = ""
    
    this.bounds_pGDUpgradePicker = jNewArray(Int32, (0 % Int32), Int32(0))
    
    this.previousScale_pGDUpgradePicker = 1.0
    
    
    
    
    nothing
end


function initGDUpgradePicker(this::GDUpgradePicker, title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
        rerolls = jAs(Int32, rerolls)
        spacing = jAs(Int32, spacing)
        initFieldsGDUpgradePicker(this)
        this.originalTitle_pGDUpgradePicker = title
        this.originalSubtitle_pGDUpgradePicker = subtitle
        this.originalRerollText_pGDUpgradePicker = rerollText
        this.originalCount_pGDUpgradePicker = Base.max((0 % Int32), rerolls)
        this.spacing_pGDUpgradePicker = Base.max((0 % Int32), spacing)
        this.pause_pGDUpgradePicker = pause
        this.darken_pGDUpgradePicker = darken
        this.escape_pGDUpgradePicker = escape
        AllBinary.reset(this)
        nothing
end

function newGDUpgradePicker(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    initializeJavaClass(GDUpgradePicker)
    this = GDUpgradePicker()
    initGDUpgradePicker(this, title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
    this
end


function reset(this::GDUpgradePicker)
        AllBinary.clear(this)
        this.title = this.originalTitle_pGDUpgradePicker
        this.subtitle = this.originalSubtitle_pGDUpgradePicker
        this.rerollText = this.originalRerollText_pGDUpgradePicker
        this.rerolls = this.originalCount_pGDUpgradePicker
        this.opened_pGDUpgradePicker = false
        this.lastFrame_pGDUpgradePicker = jNarrow(Int64, -(1 % Int32))
        this.pickedFrame_pGDUpgradePicker = jNarrow(Int64, -(1 % Int32))
        this.rerollFrame_pGDUpgradePicker = jNarrow(Int64, -(1 % Int32))
        this.picked_pGDUpgradePicker = ""
        nothing
end


function clear(this::GDUpgradePicker)
        AllBinary.clear(this.cards_pGDUpgradePicker)
        this.focused_pGDUpgradePicker = (0 % Int32)
        this.bounds_pGDUpgradePicker = jNewArray(Int32, (0 % Int32), Int32(0))
        nothing
end


function add(this::GDUpgradePicker, id, title, description, icon, rarity, badge, stat)
        AllBinary.add(this.cards_pGDUpgradePicker, AllBinary.newCard(id, title, description, icon, rarity, badge, stat))
        nothing
end


function count(this::GDUpgradePicker)
        return AllBinary.size(this.cards_pGDUpgradePicker)
end


function isOpen(this::GDUpgradePicker)
        return this.opened_pGDUpgradePicker
end


function rerolled(this::GDUpgradePicker, frame)
        frame = jAs(Int64, frame)
        return this.rerollFrame_pGDUpgradePicker == frame
end


function wasPicked(this::GDUpgradePicker, frame)
        frame = jAs(Int64, frame)
        return this.pickedFrame_pGDUpgradePicker == frame
end


function picked(this::GDUpgradePicker, frame, id)
        frame = jAs(Int64, frame)
        return AllBinary.wasPicked(this, frame) && (this.picked_pGDUpgradePicker == id)
end


function open(this::GDUpgradePicker, state::jOverloadType(:GDInstructionState))
        if !this.opened_pGDUpgradePicker && this.pause_pGDUpgradePicker
            this.previousScale_pGDUpgradePicker = state.timeScale
            state.timeScale = (0 % Int32)
        end
        this.opened_pGDUpgradePicker = true
        this.lastFrame_pGDUpgradePicker = AllBinary.frameIndex(state)
        this.focused_pGDUpgradePicker = (0 % Int32)
        nothing
end


function close(this::GDUpgradePicker, state::jOverloadType(:GDInstructionState))
        if this.opened_pGDUpgradePicker && this.pause_pGDUpgradePicker
            state.timeScale = this.previousScale_pGDUpgradePicker
        end
        this.opened_pGDUpgradePicker = false
        nothing
end


function layout(this::GDUpgradePicker, width, height)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        local count::Int32 = AllBinary.size(this.cards_pGDUpgradePicker)
        local length::Int32 = (2 % Int32) + (4 % Int32) * (count + (1 % Int32))
        if jArrayLength(this.bounds_pGDUpgradePicker) == length && this.bounds_pGDUpgradePicker[(0 % Int32) + 1] == width && this.bounds_pGDUpgradePicker[(1 % Int32) + 1] == height
            return
        end
        this.bounds_pGDUpgradePicker = jNewArray(Int32, length, Int32(0))
        this.bounds_pGDUpgradePicker[(0 % Int32) + 1] = width
        this.bounds_pGDUpgradePicker[(1 % Int32) + 1] = height
        local gap::Int32 = Base.min(this.spacing_pGDUpgradePicker, jDivide(width, ((3 % Int32) * (count + (1 % Int32)))))
        local cardWidth::Int32 = jDivide((width - (count + (1 % Int32)) * gap), Base.max((1 % Int32), count))
        let
            local i::Int32 = (0 % Int32)
            while i < count
            local start::Int32 = (2 % Int32) + (4 % Int32) * i
            this.bounds_pGDUpgradePicker[start + 1] = gap + i * (cardWidth + gap)
            this.bounds_pGDUpgradePicker[start + (1 % Int32) + 1] = jDivide(height, (5 % Int32))
            this.bounds_pGDUpgradePicker[start + (2 % Int32) + 1] = cardWidth
            this.bounds_pGDUpgradePicker[start + (3 % Int32) + 1] = jDivide(height * (3 % Int32), (5 % Int32))
                i += Int32(1)
            end
        end
        this.bounds_pGDUpgradePicker[length - (4 % Int32) + 1] = jDivide(width, (3 % Int32))
        this.bounds_pGDUpgradePicker[length - (3 % Int32) + 1] = jDivide(height * (5 % Int32), (6 % Int32))
        this.bounds_pGDUpgradePicker[length - (2 % Int32) + 1] = jDivide(width, (3 % Int32))
        this.bounds_pGDUpgradePicker[length - (1 % Int32) + 1] = jDivide(height, (8 % Int32))
        nothing
end


function input(this::GDUpgradePicker, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        local frame::Int64 = AllBinary.frameIndex(state)
        if !this.opened_pGDUpgradePicker || this.lastFrame_pGDUpgradePicker == frame || AllBinary.isEmpty(this.cards_pGDUpgradePicker) || !AllBinary.isVisible(layer)
            return
        end
        this.lastFrame_pGDUpgradePicker = frame
        AllBinary.layout(this, layer.gdObject.width, layer.gdObject.height)
        local hit::Int32 = AllBinary.titleHit(state, layer, this.bounds_pGDUpgradePicker)
        local count::Int32 = AllBinary.size(this.cards_pGDUpgradePicker)
        if this.escape_pGDUpgradePicker && AllBinary.justPressed(state, "Escape")
            AllBinary.close(this, state)
            return
        end
        local selection::Int32 = hit
        if selection < (0 % Int32)
            let
                local i::Int32 = (0 % Int32)
                while i < Base.min((4 % Int32), count)
                if AllBinary.justPressed(state, jstr("Num") * jstr((i + (1 % Int32))))
                    selection = i
                    break
                end
                    i += Int32(1)
                end
            end
        end
        if this.rerolls > (0 % Int32) && (hit == count || (selection < (0 % Int32) && AllBinary.justPressed(state, "r")))
            this.rerolls -= Int32(1)
            this.rerollFrame_pGDUpgradePicker = frame
            return
        end
        if selection < (0 % Int32)
            if AllBinary.justPressed(state, "Right") || AllBinary.justPressed(state, "d")
                this.focused_pGDUpgradePicker = (this.focused_pGDUpgradePicker + (1 % Int32)) % count
            elseif AllBinary.justPressed(state, "Left") || AllBinary.justPressed(state, "a")
                this.focused_pGDUpgradePicker = (this.focused_pGDUpgradePicker + count - (1 % Int32)) % count
            end
            if AllBinary.justPressed(state, "Space") || AllBinary.justPressed(state, "Return")
                selection = this.focused_pGDUpgradePicker
            end
        end
        if selection >= (0 % Int32) && selection < count
            this.picked_pGDUpgradePicker = AllBinary.get(this.cards_pGDUpgradePicker, selection).id
            this.pickedFrame_pGDUpgradePicker = frame
            AllBinary.close(this, state)
        end
        nothing
end


function description(::Type{GDUpgradePicker}, graphics::jOverloadType(:Graphics), text, center, y, width)
        initializeJavaClass(GDUpgradePicker)
        center = jAs(Int32, center)
        y = jAs(Int32, y)
        local font = AllBinary.getFont(graphics)
        local start::Int32 = (0 % Int32)
        let
            local row::Int32 = (0 % Int32)
            while row < (3 % Int32) && start < jLength(text)
            local end_::Int32 = jLength(text)
            while end_ > start + (1 % Int32) && AllBinary.stringWidth(font, jSubstring(text, start, end_)) > width
                end_ -= Int32(1)
            end
            if end_ < jLength(text)
                local space::Int32 = jLastIndexOf(text, UInt16(' '), end_)
                if space > start
                    end_ = space
                end
            end
            AllBinary.center(GDSettingsDialog, graphics, jSubstring(text, start, end_), center, jAdd(y, jMul(row, AllBinary.getHeight(font))))
            start = end_
            while start < jLength(text) && jCharAt(text, start) == UInt16(' ')
                start += Int32(1)
            end
                row += Int32(1)
            end
        end
        nothing
end


function paint(this::GDUpgradePicker, graphics::jOverloadType(:Graphics), x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if !this.opened_pGDUpgradePicker || width <= (0 % Int32) || height <= (0 % Int32)
            return
        end
        AllBinary.layout(this, width, height)
        local font = AllBinary.getFont(graphics)
        local color::Int32 = AllBinary.getColor(graphics)
        try
            if this.darken_pGDUpgradePicker
                AllBinary.box(GDSettingsDialog, graphics, x, y, width, height, (0x141a30 % Int32))
            end
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), Base.max((12 % Int32), jDivide(height, (16 % Int32)))))
            AllBinary.center(GDSettingsDialog, graphics, this.title, x + jDivide(width, (2 % Int32)), y + jDivide(height, (15 % Int32)))
            local regular = AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), Base.max((10 % Int32), jDivide(height, (30 % Int32))))
            AllBinary.setFont(graphics, regular)
            AllBinary.center(GDSettingsDialog, graphics, this.subtitle, x + jDivide(width, (2 % Int32)), y + jDivide(height, (7 % Int32)))
            let
                local i::Int32 = (0 % Int32)
                while i < AllBinary.size(this.cards_pGDUpgradePicker)
                local card = AllBinary.get(this.cards_pGDUpgradePicker, i)
                local offset::Int32 = (2 % Int32) + (4 % Int32) * i
                local left::Int32 = x + this.bounds_pGDUpgradePicker[offset + 1]
                local top::Int32 = y + this.bounds_pGDUpgradePicker[offset + (1 % Int32) + 1]
                local w::Int32 = this.bounds_pGDUpgradePicker[offset + (2 % Int32) + 1]
                local h::Int32 = this.bounds_pGDUpgradePicker[offset + (3 % Int32) + 1]
                local center::Int32 = left + jDivide(w, (2 % Int32))
                AllBinary.box(GDSettingsDialog, graphics, left, top, w, h, (i == this.focused_pGDUpgradePicker ? (0xffffff % Int32) : AllBinary.color(card)))
                AllBinary.box(GDSettingsDialog, graphics, left + (4 % Int32), top + (4 % Int32), w - (8 % Int32), h - (8 % Int32), (i == this.focused_pGDUpgradePicker ? (0x394575 % Int32) : (0x283253 % Int32)))
                AllBinary.text(GDSettingsDialog, graphics, jstr(jstr((i + (1 % Int32))) * jstr("  ")) * jstr(card.rarity), left + (14 % Int32), top + jDivide(h, (10 % Int32)), AllBinary.color(card))
                AllBinary.center(GDSettingsDialog, graphics, card.badge, center, top + jDivide(h, (4 % Int32)))
                AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), Base.max((11 % Int32), Base.min(jDivide(w, (10 % Int32)), jDivide(h, (13 % Int32))))))
                AllBinary.center(GDSettingsDialog, graphics, card.title, center, top + jDivide(h * (2 % Int32), (5 % Int32)))
                AllBinary.setFont(graphics, regular)
                AllBinary.description(GDUpgradePicker, graphics, card.description, center, top + jDivide(h * (11 % Int32), (20 % Int32)), w - (26 % Int32))
                AllBinary.center(GDSettingsDialog, graphics, card.stat, center, top + jDivide(h * (7 % Int32), (8 % Int32)))
                    i += Int32(1)
                end
            end
            local button::Int32 = jArrayLength(this.bounds_pGDUpgradePicker) - (4 % Int32)
            AllBinary.box(GDSettingsDialog, graphics, x + this.bounds_pGDUpgradePicker[button + 1], y + this.bounds_pGDUpgradePicker[button + (1 % Int32) + 1], this.bounds_pGDUpgradePicker[button + (2 % Int32) + 1], this.bounds_pGDUpgradePicker[button + (3 % Int32) + 1], (this.rerolls > (0 % Int32) ? (0x395d90 % Int32) : (0x3e4353 % Int32)))
            AllBinary.center(GDSettingsDialog, graphics, jstr(jstr(jstr(this.rerollText) * jstr(" (")) * jstr(this.rerolls)) * jstr(")"), x + jDivide(width, (2 % Int32)), y + this.bounds_pGDUpgradePicker[button + (1 % Int32) + 1] + jDivide(this.bounds_pGDUpgradePicker[button + (3 % Int32) + 1], (2 % Int32)))
        finally
            AllBinary.setFont(graphics, font)
            AllBinary.setColor(graphics, color)
        end
        nothing
end

mutable struct Card <: JObject
    id::Any
    title::Any
    description::Any
    icon::Any
    rarity::Any
    badge::Any
    stat::Any
    Card() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsCard(this::Card)
        
        
        
        
        
        
        
    nothing
end
    

function initCard(this::Card, id, title, description, icon, rarity, badge, stat)
        initFieldsCard(this)
            this.id = id
            this.title = title
            this.description = description
            this.icon = icon
            this.rarity = rarity
            this.badge = badge
            this.stat = stat
        nothing
end

function newCard(id, title, description, icon, rarity, badge, stat)
    initializeJavaClass(Card)
    this = Card()
    initCard(this, id, title, description, icon, rarity, badge, stat)
    this
end
    

function color(this::Card)
            if jEqualsIgnoreCase("Legendary", this.rarity)
                return (0xffbd42 % Int32)
            end
            if jEqualsIgnoreCase("Epic", this.rarity)
                return (0xc48aff % Int32)
            end
            if jEqualsIgnoreCase("Rare", this.rarity)
                return (0x61c9ff % Int32)
            end
            return (0x7be3b2 % Int32)
end

