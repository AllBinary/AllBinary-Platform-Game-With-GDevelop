# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layer.GDWorldImage

# CharacterSelector carousel. The selected item is distinct from the currently focused card. 
mutable struct GDCharacterSelector <: JObject
    cards_pGDCharacterSelector::Any
    labels_pGDCharacterSelector::Any
    bounds_pGDCharacterSelector::Any
    animations_pGDCharacterSelector::Any
    focused_pGDCharacterSelector::Int32
    selected_pGDCharacterSelector::Any
    lockedChoice_pGDCharacterSelector::Any
    selectedFrame_pGDCharacterSelector::Int64
    lockedFrame_pGDCharacterSelector::Int64
    inputFrame_pGDCharacterSelector::Int64
    GDCharacterSelector() = new(nothing, nothing, nothing, nothing, Int32(0), nothing, nothing, Int64(0), Int64(0), Int64(0))
end

const GDCharacterSelector_EMPTYValue = Ref{Any}(nothing)
const GDCharacterSelector_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDCharacterSelector})
    initializeJavaClass(GDCharacterSelector)
    if !GDCharacterSelector_EMPTYSet[]
        GDCharacterSelector_EMPTYSet[] = true
        GDCharacterSelector_EMPTYValue[] = AllBinary.newGDCharacterSelector(jNewArray(Any, (0 % Int32), nothing), jNewArray(Int32, (0 % Int32), Int32(0)), jNewArray(Any, (0 % Int32), nothing))
    end
    GDCharacterSelector_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDCharacterSelector}, value)
    initializeJavaClass(GDCharacterSelector)
    GDCharacterSelector_EMPTYSet[] = true
    GDCharacterSelector_EMPTYValue[] = value
end
const GDCharacterSelector_javaInit = JClassInit()
function initializeJavaClass(::Type{GDCharacterSelector})
    GDCharacterSelector_javaInit.state[] == 2 && return nothing
    jInitialize!(GDCharacterSelector_javaInit, GDCharacterSelector) do
        GDCharacterSelector_EMPTYValue[] = nothing
        GDCharacterSelector_EMPTYSet[] = true
        GDCharacterSelector_EMPTYValue[] = AllBinary.newGDCharacterSelector(jNewArray(Any, (0 % Int32), nothing), jNewArray(Int32, (0 % Int32), Int32(0)), jNewArray(Any, (0 % Int32), nothing))
    end
    nothing
end


function initFieldsGDCharacterSelector(this::GDCharacterSelector)
    this.cards_pGDCharacterSelector = AllBinary.newArrayList()
    
    
    
    
    this.selected_pGDCharacterSelector = ""
    this.lockedChoice_pGDCharacterSelector = ""
    this.selectedFrame_pGDCharacterSelector = jNarrow(Int64, -(1 % Int32))
    this.lockedFrame_pGDCharacterSelector = jNarrow(Int64, -(1 % Int32))
    this.inputFrame_pGDCharacterSelector = jNarrow(Int64, -(1 % Int32))
    nothing
end


function initGDCharacterSelector(this::GDCharacterSelector, labels, bounds, animations)
        initFieldsGDCharacterSelector(this)
        this.labels_pGDCharacterSelector = labels
        this.bounds_pGDCharacterSelector = bounds
        this.animations_pGDCharacterSelector = animations
        nothing
end

function newGDCharacterSelector(labels, bounds, animations)
    initializeJavaClass(GDCharacterSelector)
    this = GDCharacterSelector()
    initGDCharacterSelector(this, labels, bounds, animations)
    this
end


function reset(this::GDCharacterSelector)
        AllBinary.clear(this.cards_pGDCharacterSelector)
        this.focused_pGDCharacterSelector = (0 % Int32)
        this.selected_pGDCharacterSelector = ""
        this.lockedChoice_pGDCharacterSelector = ""
        this.selectedFrame_pGDCharacterSelector = jNarrow(Int64, -(1 % Int32))
        this.lockedFrame_pGDCharacterSelector = jNarrow(Int64, -(1 % Int32))
        this.inputFrame_pGDCharacterSelector = jNarrow(Int64, -(1 % Int32))
        nothing
end


function find(this::GDCharacterSelector, id)
        let
            local index::Int32 = (0 % Int32)
            while index < AllBinary.size(this.cards_pGDCharacterSelector)
            if (id == AllBinary.get(this.cards_pGDCharacterSelector, index).id)
                return index
            end
                index += Int32(1)
            end
        end
        return -(1 % Int32)
end


function add(this::GDCharacterSelector, state::jOverloadType(:GDInstructionState), card::jOverloadType(:Card))
        for frames in jIterable(this.animations_pGDCharacterSelector)
            if jArrayLength(frames) > (1 % Int32) && AllBinary.equals(frames[(0 % Int32) + 1], card.animation)
                card.images = jNewArray(Any, jArrayLength(frames) - (1 % Int32), nothing)
                let
                    local i::Int32 = (1 % Int32)
                    while i < jArrayLength(frames)
                    let jA = card.images, jI = i - (1 % Int32); jA[jI + 1] = AllBinary.worldImage(state, frames[i + 1])[(0 % Int32) + 1]; end
                        i += Int32(1)
                    end
                end
                break
            end
        end
        local index::Int32 = AllBinary.find(this, card.id)
        if index < (0 % Int32)
            AllBinary.add(this.cards_pGDCharacterSelector, card)
        else
            AllBinary.set(this.cards_pGDCharacterSelector, index, card)
        end
        nothing
end


function confirm(this::GDCharacterSelector, card::jOverloadType(:Card), frame)
        frame = jAs(Int64, frame)
        if card.locked
            this.lockedChoice_pGDCharacterSelector = card.id
            this.lockedFrame_pGDCharacterSelector = frame
        else
            this.selected_pGDCharacterSelector = card.id
            this.selectedFrame_pGDCharacterSelector = frame
        end
        nothing
end


function input(this::GDCharacterSelector, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        local frame::Int64 = AllBinary.frameIndex(state)
        if this.inputFrame_pGDCharacterSelector == frame || AllBinary.isEmpty(this.cards_pGDCharacterSelector) || !AllBinary.isVisible(layer)
            return
        end
        this.inputFrame_pGDCharacterSelector = frame
        local hit::Int32 = AllBinary.titleHit(state, layer, this.bounds_pGDCharacterSelector)
        if hit == (0 % Int32) || AllBinary.justPressed(state, "Left") || AllBinary.justPressed(state, "a")
            this.focused_pGDCharacterSelector = (this.focused_pGDCharacterSelector + AllBinary.size(this.cards_pGDCharacterSelector) - (1 % Int32)) % AllBinary.size(this.cards_pGDCharacterSelector)
        elseif hit == (1 % Int32) || AllBinary.justPressed(state, "Right") || AllBinary.justPressed(state, "d")
            this.focused_pGDCharacterSelector = (this.focused_pGDCharacterSelector + (1 % Int32)) % AllBinary.size(this.cards_pGDCharacterSelector)
        end
        if hit == (2 % Int32) || AllBinary.justPressed(state, "Return") || AllBinary.justPressed(state, "Space") || AllBinary.justPressed(state, "NumpadReturn")
            AllBinary.confirm(this, AllBinary.get(this.cards_pGDCharacterSelector, this.focused_pGDCharacterSelector), frame)
        end
        nothing
end


function process(this::GDCharacterSelector, data::jOverloadType(:GDInstruction), layer::jOverloadType(:GDGameLayer), operation)
        local frame::Int64 = AllBinary.frameIndex(data.state)
        if ("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation)
            AllBinary.input(this, data.state, layer)
            return (("WasItemSelected" == operation) ? this.selectedFrame_pGDCharacterSelector == frame : this.lockedFrame_pGDCharacterSelector == frame)
        end
        local id = AllBinary.text(data, AllBinary.p(data, (1 % Int32)))
        if ("AddItem" == operation)
            AllBinary.add(this, data.state, AllBinary.newCard(id, AllBinary.text(data, AllBinary.p(data, (2 % Int32))), AllBinary.text(data, AllBinary.p(data, (3 % Int32))), AllBinary.text(data, AllBinary.p(data, (4 % Int32)))))
            return true
        end
        local index::Int32 = AllBinary.find(this, id)
        if index < (0 % Int32)
            return false
        end
        local card = AllBinary.get(this.cards_pGDCharacterSelector, index)
        let selector = operation
            if selector == "SetItemStats"
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(card.stats)
                    let jA = card.stats, jI = i; jA[jI + 1] = Base.max((0 % Int32), Base.min((100 % Int32), jNarrow(Int32, jMath_round(AllBinary.n(data, i + (2 % Int32)))))); end
                        i += Int32(1)
                    end
                end
                nothing
            elseif selector == "LockItem"
                card.locked = jEqualsIgnoreCase("yes", AllBinary.p(data, (2 % Int32))) || jEqualsIgnoreCase("true", AllBinary.p(data, (2 % Int32)))
                card.price = jNarrow(Int32, AllBinary.n(data, (3 % Int32)))
                nothing
            elseif selector == "SelectItem"
                this.selected_pGDCharacterSelector = id
                this.focused_pGDCharacterSelector = index
                nothing
            elseif selector == "FocusItem"
                this.focused_pGDCharacterSelector = index
                nothing
            elseif selector == "ChooseItem"
                AllBinary.confirm(this, card, frame)
                nothing
            elseif selector == "IsItemLocked"
                return card.locked
            else
                return false
            end
        end
        return true
end


function selected(this::GDCharacterSelector)
        return this.selected_pGDCharacterSelector
end


function lockedChoice(this::GDCharacterSelector)
        return this.lockedChoice_pGDCharacterSelector
end


function focused(this::GDCharacterSelector)
        return (AllBinary.isEmpty(this.cards_pGDCharacterSelector) ? "" : AllBinary.get(this.cards_pGDCharacterSelector, this.focused_pGDCharacterSelector).id)
end


function button(::Type{GDCharacterSelector}, g::jOverloadType(:Graphics), bounds, index, x, y, label)
        initializeJavaClass(GDCharacterSelector)
        index = jAs(Int32, index)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local start::Int32 = (2 % Int32) + index * (4 % Int32)
        local left::Int32 = x + bounds[start + 1]
        local top::Int32 = y + bounds[start + (1 % Int32) + 1]
        local width::Int32 = bounds[start + (2 % Int32) + 1]
        local height::Int32 = bounds[start + (3 % Int32) + 1]
        AllBinary.box(GDSettingsDialog, g, left, top, width, height, (0x3967a0 % Int32))
        AllBinary.center(GDSettingsDialog, g, label, left + jDivide(width, (2 % Int32)), top + jDivide(height, (2 % Int32)))
        nothing
end


function paint(this::GDCharacterSelector, g::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        if AllBinary.isEmpty(this.cards_pGDCharacterSelector)
            return
        end
        local original = AllBinary.getFont(g)
        local color::Int32 = AllBinary.getColor(g)
        try
            local center::Int32 = x + jDivide(this.bounds_pGDCharacterSelector[(0 % Int32) + 1], (2 % Int32))
            AllBinary.box(GDSettingsDialog, g, x, y, this.bounds_pGDCharacterSelector[(0 % Int32) + 1], this.bounds_pGDCharacterSelector[(1 % Int32) + 1], (0x14263e % Int32))
            AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (32 % Int32)))
            AllBinary.center(GDSettingsDialog, g, this.labels_pGDCharacterSelector[(0 % Int32) + 1], center, y + (66 % Int32))
            let
                local delta::Int32 = -(1 % Int32)
                while delta <= (1 % Int32)
                if Base.abs(delta) >= AllBinary.size(this.cards_pGDCharacterSelector)
                    @goto jNext6
                end
                local card = AllBinary.get(this.cards_pGDCharacterSelector, jMath_floorMod(this.focused_pGDCharacterSelector + delta, AllBinary.size(this.cards_pGDCharacterSelector)))
                local mid::Int32 = center + delta * (258 % Int32)
                local top::Int32 = jAdd(y + (128 % Int32), jMul((28 % Int32), Base.abs(delta)))
                local width::Int32 = (delta == (0 % Int32) ? (268 % Int32) : (190 % Int32))
                local height::Int32 = (delta == (0 % Int32) ? (362 % Int32) : (304 % Int32))
                AllBinary.box(GDSettingsDialog, g, mid - jDivide(width, (2 % Int32)) - (3 % Int32), top - (3 % Int32), width + (6 % Int32), height + (6 % Int32), (delta == (0 % Int32) ? (0xe9c064 % Int32) : (0x344869 % Int32)))
                AllBinary.box(GDSettingsDialog, g, mid - jDivide(width, (2 % Int32)), top, width, height, (0x223957 % Int32))
                if jArrayLength(card.images) > (0 % Int32)
                    local image = card.images[jNarrow(Int32, ((jDivide(jCurrentTimeMillis(), Int64(120))) % jNarrow(Int64, jArrayLength(card.images)))) + 1]
                    local size::Int32 = (delta == (0 % Int32) ? (128 % Int32) : (92 % Int32))
                    local imageWidth::Int32 = AllBinary.getWidth(AllBinary.getSource(image))
                    local imageHeight::Int32 = AllBinary.getHeight(AllBinary.getSource(image))
                    local largest::Int32 = Base.max((1 % Int32), Base.max(imageWidth, imageHeight))
                    local w::Int32 = jDivide(imageWidth * size, largest)
                    local h::Int32 = jDivide(imageHeight * size, largest)
                    AllBinary.draw(image, g, mid - jDivide(w, (2 % Int32)), top + (20 % Int32) + jDivide((size - h), (2 % Int32)), (0 % Int32), w, h)
                end
                AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (21 % Int32)))
                AllBinary.center(GDSettingsDialog, g, card.name, mid, top + height - (176 % Int32))
                AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), (15 % Int32)))
                AllBinary.center(GDSettingsDialog, g, card.description, mid, top + height - (148 % Int32))
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(card.stats)
                    local row::Int32 = top + height - (112 % Int32) + (27 % Int32) * i
                    local start::Int32 = mid - jDivide(width, (2 % Int32)) + (82 % Int32)
                    AllBinary.center(GDSettingsDialog, g, this.labels_pGDCharacterSelector[i + (1 % Int32) + 1], mid - jDivide(width, (2 % Int32)) + (44 % Int32), row)
                    AllBinary.box(GDSettingsDialog, g, start, row - (5 % Int32), width - (100 % Int32), (10 % Int32), (0x14263e % Int32))
                    AllBinary.box(GDSettingsDialog, g, start, row - (5 % Int32), jDivide(jMul((width - (100 % Int32)), card.stats[i + 1]), (100 % Int32)), (10 % Int32), (0x50d6bc % Int32))
                        i += Int32(1)
                    end
                end
                if card.locked || (this.selected_pGDCharacterSelector == card.id)
                    AllBinary.center(GDSettingsDialog, g, (card.locked ? jstr(jstr(this.labels_pGDCharacterSelector[(6 % Int32) + 1]) * jstr(" ")) * jstr(card.price) : this.labels_pGDCharacterSelector[(5 % Int32) + 1]), mid, top + height - (24 % Int32))
                end
                    @label jNext6
                    delta += Int32(1)
                end
            end
            AllBinary.setFont(g, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (23 % Int32)))
            AllBinary.button(GDCharacterSelector, g, this.bounds_pGDCharacterSelector, (0 % Int32), x, y, "<")
            AllBinary.button(GDCharacterSelector, g, this.bounds_pGDCharacterSelector, (1 % Int32), x, y, ">")
            AllBinary.button(GDCharacterSelector, g, this.bounds_pGDCharacterSelector, (2 % Int32), x, y, (AllBinary.get(this.cards_pGDCharacterSelector, this.focused_pGDCharacterSelector).locked ? this.labels_pGDCharacterSelector[(6 % Int32) + 1] : this.labels_pGDCharacterSelector[(4 % Int32) + 1]))
        finally
            AllBinary.setFont(g, original)
            AllBinary.setColor(g, color)
        end
        nothing
end

mutable struct Card <: JObject
    id::Any
    name::Any
    description::Any
    animation::Any
    stats::Any
    images::Any
    locked::Bool
    price::Int32
    Card() = new(nothing, nothing, nothing, nothing, nothing, nothing, false, Int32(0))
end


function initFieldsCard(this::Card)
        
        
        
        
        this.stats = jNewArray(Int32, (3 % Int32), Int32(0))
        this.images = jNewArray(Any, (0 % Int32), nothing)
        
        
    nothing
end
    

function initCard(this::Card, id, name, description, animation)
        initFieldsCard(this)
            this.id = id
            this.name = name
            this.description = description
            this.animation = animation
        nothing
end

function newCard(id, name, description, animation)
    initializeJavaClass(Card)
    this = Card()
    initCard(this, id, name, description, animation)
    this
end

