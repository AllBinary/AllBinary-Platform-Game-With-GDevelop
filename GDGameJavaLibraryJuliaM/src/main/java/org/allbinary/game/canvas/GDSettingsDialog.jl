# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.json.me.JSONObject

# Original dialog bounds and labels, shared settings by storage name. 
mutable struct GDSettingsDialog <: JObject
    pause_pGDSettingsDialog::Bool
    freeze_pGDSettingsDialog::Bool
    save_pGDSettingsDialog::Bool
    closeOnEscape_pGDSettingsDialog::Bool
    title_pGDSettingsDialog::Any
    storage_pGDSettingsDialog::Any
    resetLabel_pGDSettingsDialog::Any
    bounds_pGDSettingsDialog::Any
    buttons_pGDSettingsDialog::Any
    rows_pGDSettingsDialog::Any
    categories_pGDSettingsDialog::Any
    page_pGDSettingsDialog::Int32
    selection_pGDSettingsDialog::Int32
    first_pGDSettingsDialog::Int32
    previousScale_pGDSettingsDialog::Float64
    lastInput_pGDSettingsDialog::Int64
    changed_pGDSettingsDialog::Int64
    moved_pGDSettingsDialog::Int64
    closed_pGDSettingsDialog::Int64
    clicked_pGDSettingsDialog::Any
    GDSettingsDialog() = new(false, false, false, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), 0.0, Int64(0), Int64(0), Int64(0), Int64(0), nothing)
end

const GDSettingsDialog_EMPTYValue = Ref{Any}(nothing)
const GDSettingsDialog_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDSettingsDialog})
    initializeJavaClass(GDSettingsDialog)
    if !GDSettingsDialog_EMPTYSet[]
        GDSettingsDialog_EMPTYSet[] = true
        GDSettingsDialog_EMPTYValue[] = AllBinary.newGDSettingsDialog(false, false, false, false, "", "", "", jNewArray(Int32, (0 % Int32), Int32(0)), jNewArray(Any, (0 % Int32), nothing))
    end
    GDSettingsDialog_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDSettingsDialog}, value)
    initializeJavaClass(GDSettingsDialog)
    GDSettingsDialog_EMPTYSet[] = true
    GDSettingsDialog_EMPTYValue[] = value
end
const GDSettingsDialog_SLIDERValue = Ref{Int32}(Int32(0))
const GDSettingsDialog_SLIDERSet = Ref(false)
function staticGet_SLIDER(::Type{GDSettingsDialog})
    if !GDSettingsDialog_SLIDERSet[]
        GDSettingsDialog_SLIDERSet[] = true
        GDSettingsDialog_SLIDERValue[] = (0 % Int32)
    end
    GDSettingsDialog_SLIDERValue[]
end
function staticSet_SLIDER(::Type{GDSettingsDialog}, value)
    initializeJavaClass(GDSettingsDialog)
    GDSettingsDialog_SLIDERSet[] = true
    GDSettingsDialog_SLIDERValue[] = value
end
const GDSettingsDialog_TOGGLEValue = Ref{Int32}(Int32(0))
const GDSettingsDialog_TOGGLESet = Ref(false)
function staticGet_TOGGLE(::Type{GDSettingsDialog})
    if !GDSettingsDialog_TOGGLESet[]
        GDSettingsDialog_TOGGLESet[] = true
        GDSettingsDialog_TOGGLEValue[] = (1 % Int32)
    end
    GDSettingsDialog_TOGGLEValue[]
end
function staticSet_TOGGLE(::Type{GDSettingsDialog}, value)
    initializeJavaClass(GDSettingsDialog)
    GDSettingsDialog_TOGGLESet[] = true
    GDSettingsDialog_TOGGLEValue[] = value
end
const GDSettingsDialog_CHOICEValue = Ref{Int32}(Int32(0))
const GDSettingsDialog_CHOICESet = Ref(false)
function staticGet_CHOICE(::Type{GDSettingsDialog})
    if !GDSettingsDialog_CHOICESet[]
        GDSettingsDialog_CHOICESet[] = true
        GDSettingsDialog_CHOICEValue[] = (2 % Int32)
    end
    GDSettingsDialog_CHOICEValue[]
end
function staticSet_CHOICE(::Type{GDSettingsDialog}, value)
    initializeJavaClass(GDSettingsDialog)
    GDSettingsDialog_CHOICESet[] = true
    GDSettingsDialog_CHOICEValue[] = value
end
const GDSettingsDialog_javaInit = JClassInit()
function initializeJavaClass(::Type{GDSettingsDialog})
    GDSettingsDialog_javaInit.state[] == 2 && return nothing
    jInitialize!(GDSettingsDialog_javaInit, GDSettingsDialog) do
        GDSettingsDialog_EMPTYValue[] = nothing
        GDSettingsDialog_EMPTYSet[] = true
        GDSettingsDialog_SLIDERValue[] = (0 % Int32)
        GDSettingsDialog_SLIDERSet[] = true
        GDSettingsDialog_TOGGLEValue[] = (1 % Int32)
        GDSettingsDialog_TOGGLESet[] = true
        GDSettingsDialog_CHOICEValue[] = (2 % Int32)
        GDSettingsDialog_CHOICESet[] = true
        GDSettingsDialog_EMPTYValue[] = AllBinary.newGDSettingsDialog(false, false, false, false, "", "", "", jNewArray(Int32, (0 % Int32), Int32(0)), jNewArray(Any, (0 % Int32), nothing))
        GDSettingsDialog_SLIDERValue[] = (0 % Int32)
        GDSettingsDialog_TOGGLEValue[] = (1 % Int32)
        GDSettingsDialog_CHOICEValue[] = (2 % Int32)
    end
    nothing
end


function initFieldsGDSettingsDialog(this::GDSettingsDialog)
    
    
    
    
    
    
    
    
    
    this.rows_pGDSettingsDialog = AllBinary.newArrayList()
    this.categories_pGDSettingsDialog = AllBinary.newArrayList()
    
    
    
    this.previousScale_pGDSettingsDialog = 1.0
    this.lastInput_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
    this.changed_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
    this.moved_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
    this.closed_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
    this.clicked_pGDSettingsDialog = ""
    nothing
end


function initGDSettingsDialog(this::GDSettingsDialog, pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)
        initFieldsGDSettingsDialog(this)
        this.pause_pGDSettingsDialog = pause
        this.freeze_pGDSettingsDialog = freeze
        this.save_pGDSettingsDialog = save
        this.closeOnEscape_pGDSettingsDialog = closeOnEscape
        this.title_pGDSettingsDialog = title
        this.storage_pGDSettingsDialog = storage
        this.resetLabel_pGDSettingsDialog = resetLabel
        this.bounds_pGDSettingsDialog = bounds
        this.buttons_pGDSettingsDialog = buttons
        nothing
end

function newGDSettingsDialog(pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)
    initializeJavaClass(GDSettingsDialog)
    this = GDSettingsDialog()
    initGDSettingsDialog(this, pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons)
    this
end


function add(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), item::jOverloadType(:Item), caption, category)
        for row in jIterable(this.rows_pGDSettingsDialog)
            if AllBinary.equals(row.item.id, item.id)
                return
            end
        end
        local shared = AllBinary.register(state.dialogs, state, this, item)
        AllBinary.add(this.rows_pGDSettingsDialog, AllBinary.newRow(shared, caption, category))
        if !AllBinary.contains(this.categories_pGDSettingsDialog, category)
            AllBinary.add(this.categories_pGDSettingsDialog, category)
        end
        nothing
end


function slider(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), id, label, low, high, initial, step, suffix, group)
        low = jAs(Float64, low)
        high = jAs(Float64, high)
        initial = jAs(Float64, initial)
        step = jAs(Float64, step)
        AllBinary.add(this, state, AllBinary.newItem(staticGet_SLIDER(GDSettingsDialog), id, low, high, step, initial, jNewArray(Any, (0 % Int32), nothing), suffix), label, group)
        nothing
end


function toggle(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), id, label, on, group)
        AllBinary.add(this, state, AllBinary.newItem(staticGet_TOGGLE(GDSettingsDialog), id, (0 % Int32), (1 % Int32), (1 % Int32), (on ? (1 % Int32) : (0 % Int32)), jNewArray(Any, (0 % Int32), nothing), ""), label, group)
        nothing
end


function choice(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), id, label, values, initial, group)
        initial = jAs(Int32, initial)
        local options = jSplit(values, ",")
        AllBinary.add(this, state, AllBinary.newItem(staticGet_CHOICE(GDSettingsDialog), id, (0 % Int32), jArrayLength(options) - (1 % Int32), (1 % Int32), initial, options, ""), label, group)
        nothing
end


function describe(this::GDSettingsDialog, id, text)
        for row in jIterable(this.rows_pGDSettingsDialog)
            if AllBinary.equals(row.item.id, id)
                row.description = text
            end
        end
        nothing
end


function reset(this::GDSettingsDialog, layer::jOverloadType(:GDGameLayer))
        AllBinary.clear(this.rows_pGDSettingsDialog)
        AllBinary.clear(this.categories_pGDSettingsDialog)
        this.lastInput_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
        this.closed_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
        this.moved_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
        this.changed_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
        this.clicked_pGDSettingsDialog = ""
        AllBinary.setVisible(layer, false)
        nothing
end


function open(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        if !AllBinary.isVisible(layer) && this.freeze_pGDSettingsDialog
            this.previousScale_pGDSettingsDialog = state.timeScale
            state.timeScale = (0 % Int32)
        end
        if !this.pause_pGDSettingsDialog
            jField(state.dialogs, Val(:active_pValues), Val(:active))[] = this.storage_pGDSettingsDialog
        end
        this.page_pGDSettingsDialog = (0 % Int32)
        this.selection_pGDSettingsDialog = (0 % Int32)
        this.first_pGDSettingsDialog = (0 % Int32)
        this.lastInput_pGDSettingsDialog = AllBinary.frameIndex(state)
        this.closed_pGDSettingsDialog = jNarrow(Int64, -(1 % Int32))
        this.clicked_pGDSettingsDialog = ""
        AllBinary.setVisible(layer, true)
        nothing
end


function close(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        if this.freeze_pGDSettingsDialog
            state.timeScale = this.previousScale_pGDSettingsDialog
        end
        this.closed_pGDSettingsDialog = AllBinary.frameIndex(state)
        AllBinary.setVisible(layer, false)
        nothing
end


function page(this::GDSettingsDialog)
        return this.page_pGDSettingsDialog
end


function rowCount(this::GDSettingsDialog)
        return AllBinary.size(this.rows_pGDSettingsDialog)
end


function wasClosed(this::GDSettingsDialog, frame)
        frame = jAs(Int64, frame)
        return this.closed_pGDSettingsDialog == frame
end


function moved(this::GDSettingsDialog, frame)
        frame = jAs(Int64, frame)
        return this.moved_pGDSettingsDialog == frame
end


function changed(this::GDSettingsDialog, frame)
        frame = jAs(Int64, frame)
        return this.changed_pGDSettingsDialog == frame
end


function clicked(this::GDSettingsDialog, name)
        return !Base.isempty(name) && jEqualsIgnoreCase(this.clicked_pGDSettingsDialog, name)
end


function count(this::GDSettingsDialog)
        if this.pause_pGDSettingsDialog
            return jArrayLength(this.buttons_pGDSettingsDialog)
        end
        if AllBinary.isEmpty(this.categories_pGDSettingsDialog)
            return (0 % Int32)
        end
        local count::Int32 = (0 % Int32)
        local category = AllBinary.get(this.categories_pGDSettingsDialog, this.page_pGDSettingsDialog)
        for row in jIterable(this.rows_pGDSettingsDialog)
            if AllBinary.equals(row.category, category)
                count += Int32(1)
            end
        end
        return count
end


function row(this::GDSettingsDialog, index)
        index = jAs(Int32, index)
        local category = AllBinary.get(this.categories_pGDSettingsDialog, this.page_pGDSettingsDialog)
        local current::Int32 = (0 % Int32)
        for row in jIterable(this.rows_pGDSettingsDialog)
            if AllBinary.equals(row.category, category) && (let old = current; current += Int32(1); old end) == index
                return row
            end
        end
        throw(jNewException("IndexOutOfBoundsException", jstr("Settings row ") * jstr(index)))
end


function capacity(this::GDSettingsDialog)
        if this.pause_pGDSettingsDialog
            return jArrayLength(this.buttons_pGDSettingsDialog)
        end
        return jAs(Int32, Base.max((1 % Int32), jDivide((this.bounds_pGDSettingsDialog[(22 % Int32) + 1] + this.bounds_pGDSettingsDialog[(2 % Int32) + 1]), (this.bounds_pGDSettingsDialog[(6 % Int32) + 1] + this.bounds_pGDSettingsDialog[(2 % Int32) + 1]))))
end


function top(this::GDSettingsDialog, index)
        index = jAs(Int32, index)
        return this.bounds_pGDSettingsDialog[(4 % Int32) + 1] + (index - this.first_pGDSettingsDialog) * (this.bounds_pGDSettingsDialog[(6 % Int32) + 1] + this.bounds_pGDSettingsDialog[(2 % Int32) + 1])
end


function contains(::Type{GDSettingsDialog}, bounds, offset, x, y)
        initializeJavaClass(GDSettingsDialog)
        offset = jAs(Int32, offset)
        return x >= bounds[offset + 1] && y >= bounds[offset + (1 % Int32) + 1] && x < bounds[offset + 1] + bounds[offset + (2 % Int32) + 1] && y < bounds[offset + (1 % Int32) + 1] + bounds[offset + (3 % Int32) + 1]
end


function adjust(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), item::jOverloadType(:Item), desired)
        desired = jAs(Float64, desired)
        local previous::Float64 = item.value
        AllBinary.assign(item, desired)
        if previous != item.value
            this.changed_pGDSettingsDialog = AllBinary.frameIndex(state)
            AllBinary.write(state.dialogs, state, this, item)
        end
        nothing
end


function select(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), index)
        index = jAs(Int32, index)
        if this.selection_pGDSettingsDialog != index
            this.moved_pGDSettingsDialog = AllBinary.frameIndex(state)
        end
        this.selection_pGDSettingsDialog = index
        this.first_pGDSettingsDialog = Base.max((0 % Int32), Base.min(this.first_pGDSettingsDialog, index))
        if index >= this.first_pGDSettingsDialog + AllBinary.capacity(this)
            this.first_pGDSettingsDialog = index - AllBinary.capacity(this) + (1 % Int32)
        end
        nothing
end


function input(this::GDSettingsDialog, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        local frame::Int64 = AllBinary.frameIndex(state)
        if this.lastInput_pGDSettingsDialog == frame
            return
        end
        this.lastInput_pGDSettingsDialog = frame
        this.clicked_pGDSettingsDialog = ""
        if !AllBinary.isVisible(layer)
            return
        end
        local px::Int32 = AllBinary.dialogCoordinate(state, layer, true)
        local py::Int32 = AllBinary.dialogCoordinate(state, layer, false)
        if (this.closeOnEscape_pGDSettingsDialog && AllBinary.justPressed(state, "Escape")) || (!this.pause_pGDSettingsDialog && AllBinary.contains(GDSettingsDialog, this.bounds_pGDSettingsDialog, (11 % Int32), px, py))
            AllBinary.close(this, state, layer)
            return
        end
        if !this.pause_pGDSettingsDialog
            if AllBinary.contains(GDSettingsDialog, this.bounds_pGDSettingsDialog, (15 % Int32), px, py)
                for row in jIterable(this.rows_pGDSettingsDialog)
                    AllBinary.adjust(this, state, row.item, row.item.initial)
                end
                return
            end
            if AllBinary.size(this.categories_pGDSettingsDialog) > (1 % Int32) && py >= this.bounds_pGDSettingsDialog[(8 % Int32) + 1] && py < this.bounds_pGDSettingsDialog[(8 % Int32) + 1] + this.bounds_pGDSettingsDialog[(10 % Int32) + 1] && px >= this.bounds_pGDSettingsDialog[(7 % Int32) + 1]
                local requested::Int32 = jDivide((px - this.bounds_pGDSettingsDialog[(7 % Int32) + 1]), (this.bounds_pGDSettingsDialog[(9 % Int32) + 1] + this.bounds_pGDSettingsDialog[(2 % Int32) + 1]))
                if requested < AllBinary.size(this.categories_pGDSettingsDialog) && requested != this.page_pGDSettingsDialog
                    this.page_pGDSettingsDialog = requested
                    this.first_pGDSettingsDialog = (0 % Int32)
                    this.selection_pGDSettingsDialog = (0 % Int32)
                    this.moved_pGDSettingsDialog = frame
                end
                return
            end
        end
        local count::Int32 = AllBinary.count(this)
        if count == (0 % Int32)
            return
        end
        if AllBinary.justPressed(state, "Up") || AllBinary.justPressed(state, "w")
            AllBinary.select(this, state, (this.selection_pGDSettingsDialog + count - (1 % Int32)) % count)
        end
        if AllBinary.justPressed(state, "Down") || AllBinary.justPressed(state, "s")
            AllBinary.select(this, state, (this.selection_pGDSettingsDialog + (1 % Int32)) % count)
        end
        local left::Int32 = this.bounds_pGDSettingsDialog[(3 % Int32) + 1]
        local width::Int32 = this.bounds_pGDSettingsDialog[(5 % Int32) + 1]
        local hit::Bool = false
        if px >= left && px < left + width
            let
                local i::Int32 = this.first_pGDSettingsDialog
                while i < Base.min(count, this.first_pGDSettingsDialog + AllBinary.capacity(this))
                if py >= AllBinary.top(this, i) && py < AllBinary.top(this, i) + this.bounds_pGDSettingsDialog[(6 % Int32) + 1]
                    AllBinary.select(this, state, i)
                    hit = true
                    break
                end
                    i += Int32(1)
                end
            end
        end
        local confirm::Bool = AllBinary.justPressed(state, "Return") || AllBinary.justPressed(state, "Space")
        if this.pause_pGDSettingsDialog
            if hit || confirm
                this.clicked_pGDSettingsDialog = this.buttons_pGDSettingsDialog[this.selection_pGDSettingsDialog + 1]
                AllBinary.close(this, state, layer)
            end
            return
        end
        local previous::Bool = AllBinary.justPressed(state, "Left") || AllBinary.justPressed(state, "a")
        local next::Bool = AllBinary.justPressed(state, "Right") || AllBinary.justPressed(state, "d")
        if !hit && !previous && !next && !confirm
            return
        end
        local item = AllBinary.row(this, this.selection_pGDSettingsDialog).item
        if item.kind == staticGet_TOGGLE(GDSettingsDialog)
            AllBinary.adjust(this, state, item, (item.value >= 0.5 ? (0 % Int32) : (1 % Int32)))
        elseif item.kind == staticGet_CHOICE(GDSettingsDialog)
            local step::Int32 = (previous || hit && px < left + jDivide(width * (3 % Int32), (5 % Int32)) ? -(1 % Int32) : (1 % Int32))
            local size::Int32 = jArrayLength(item.choices)
            if size > (0 % Int32)
                AllBinary.adjust(this, state, item, (jNarrow(Int32, item.value) + size + step) % size)
            end
        elseif hit
            local sliderLeft::Int32 = left + jDivide(width, (2 % Int32))
            local fraction::Float64 = jDivide(Float64((px - sliderLeft)), Float64(Base.max((1 % Int32), jDivide(width, (2 % Int32)) - (100 % Int32))))
            AllBinary.adjust(this, state, item, jAdd(item.low, jMul((jSub(item.high, item.low)), Base.max((0 % Int32), Base.min((1 % Int32), fraction)))))
        elseif !confirm
            AllBinary.adjust(this, state, item, jAdd(item.value, ((previous ? jNeg(item.step) : item.step))))
        end
        nothing
end


function box(::Type{GDSettingsDialog}, g::jOverloadType(:Graphics), left, top, w, h, color)
        initializeJavaClass(GDSettingsDialog)
        left = jAs(Int32, left)
        top = jAs(Int32, top)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        color = jAs(Int32, color)
        if w <= (0 % Int32) || h <= (0 % Int32)
            return
        end
        AllBinary.setColor(g, (0xff000000 % Int32) | color)
        if w < (12 % Int32) || h < (12 % Int32)
            AllBinary.fillRect(g, left, top, w, h)
            return
        end
        AllBinary.fillRect(g, left, top + (4 % Int32), w, h - (8 % Int32))
        AllBinary.fillRect(g, left + (1 % Int32), top + (2 % Int32), w - (2 % Int32), (2 % Int32))
        AllBinary.fillRect(g, left + (1 % Int32), top + h - (4 % Int32), w - (2 % Int32), (2 % Int32))
        AllBinary.fillRect(g, left + (2 % Int32), top + (1 % Int32), w - (4 % Int32), (1 % Int32))
        AllBinary.fillRect(g, left + (2 % Int32), top + h - (2 % Int32), w - (4 % Int32), (1 % Int32))
        AllBinary.fillRect(g, left + (4 % Int32), top, w - (8 % Int32), (1 % Int32))
        AllBinary.fillRect(g, left + (4 % Int32), top + h - (1 % Int32), w - (8 % Int32), (1 % Int32))
        nothing
end


function text(::Type{GDSettingsDialog}, g::jOverloadType(:Graphics), label, left, middle, color)
        initializeJavaClass(GDSettingsDialog)
        left = jAs(Int32, left)
        middle = jAs(Int32, middle)
        color = jAs(Int32, color)
        AllBinary.setColor(g, (0xff000000 % Int32) | color)
        AllBinary.drawString(g, label, left, jSub(middle, jDivide(AllBinary.getHeight(AllBinary.getFont(g)), (2 % Int32))), staticGet_TOP(Graphics) | staticGet_LEFT(Graphics))
        nothing
end


function center(::Type{GDSettingsDialog}, g::jOverloadType(:Graphics), label, x, middle)
        initializeJavaClass(GDSettingsDialog)
        x = jAs(Int32, x)
        middle = jAs(Int32, middle)
        AllBinary.text(GDSettingsDialog, g, label, jSub(x, jDivide(AllBinary.stringWidth(AllBinary.getFont(g), label), (2 % Int32))), middle, (0xffffff % Int32))
        nothing
end


function paint(this::GDSettingsDialog, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local original = AllBinary.getFont(graphics)
        local color::Int32 = AllBinary.getColor(graphics)
        local width::Int32 = this.bounds_pGDSettingsDialog[(0 % Int32) + 1]
        local height::Int32 = this.bounds_pGDSettingsDialog[(1 % Int32) + 1]
        local accent::Int32 = (this.pause_pGDSettingsDialog ? (0x9959ba % Int32) : (0x316eaf % Int32))
        try
            AllBinary.box(GDSettingsDialog, graphics, x + (16 % Int32), y + (16 % Int32), width - (32 % Int32), height - (32 % Int32), (0x172640 % Int32))
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (30 % Int32)))
            AllBinary.center(GDSettingsDialog, graphics, this.title_pGDSettingsDialog, x + jDivide(width, (2 % Int32)), y + (58 % Int32))
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (22 % Int32)))
            if !this.pause_pGDSettingsDialog
                AllBinary.box(GDSettingsDialog, graphics, x + this.bounds_pGDSettingsDialog[(11 % Int32) + 1], y + this.bounds_pGDSettingsDialog[(12 % Int32) + 1], this.bounds_pGDSettingsDialog[(13 % Int32) + 1], this.bounds_pGDSettingsDialog[(14 % Int32) + 1], (0x953a64 % Int32))
                AllBinary.center(GDSettingsDialog, graphics, "X", x + this.bounds_pGDSettingsDialog[(11 % Int32) + 1] + jDivide(this.bounds_pGDSettingsDialog[(13 % Int32) + 1], (2 % Int32)), y + this.bounds_pGDSettingsDialog[(12 % Int32) + 1] + jDivide(this.bounds_pGDSettingsDialog[(14 % Int32) + 1], (2 % Int32)))
                if AllBinary.size(this.categories_pGDSettingsDialog) > (1 % Int32)
                    let
                        local i::Int32 = (0 % Int32)
                        while i < AllBinary.size(this.categories_pGDSettingsDialog)
                        local left::Int32 = x + this.bounds_pGDSettingsDialog[(7 % Int32) + 1] + i * (this.bounds_pGDSettingsDialog[(9 % Int32) + 1] + this.bounds_pGDSettingsDialog[(2 % Int32) + 1])
                        AllBinary.box(GDSettingsDialog, graphics, left, y + this.bounds_pGDSettingsDialog[(8 % Int32) + 1], this.bounds_pGDSettingsDialog[(9 % Int32) + 1], this.bounds_pGDSettingsDialog[(10 % Int32) + 1], (i == this.page_pGDSettingsDialog ? accent : (0x324763 % Int32)))
                        AllBinary.center(GDSettingsDialog, graphics, AllBinary.get(this.categories_pGDSettingsDialog, i), left + jDivide(this.bounds_pGDSettingsDialog[(9 % Int32) + 1], (2 % Int32)), y + this.bounds_pGDSettingsDialog[(8 % Int32) + 1] + jDivide(this.bounds_pGDSettingsDialog[(10 % Int32) + 1], (2 % Int32)))
                            i += Int32(1)
                        end
                    end
                end
                AllBinary.box(GDSettingsDialog, graphics, x + this.bounds_pGDSettingsDialog[(15 % Int32) + 1], y + this.bounds_pGDSettingsDialog[(16 % Int32) + 1], this.bounds_pGDSettingsDialog[(17 % Int32) + 1], this.bounds_pGDSettingsDialog[(18 % Int32) + 1], (0x804666 % Int32))
                AllBinary.center(GDSettingsDialog, graphics, this.resetLabel_pGDSettingsDialog, x + this.bounds_pGDSettingsDialog[(15 % Int32) + 1] + jDivide(this.bounds_pGDSettingsDialog[(17 % Int32) + 1], (2 % Int32)), y + this.bounds_pGDSettingsDialog[(16 % Int32) + 1] + jDivide(this.bounds_pGDSettingsDialog[(18 % Int32) + 1], (2 % Int32)))
                if AllBinary.count(this) > (0 % Int32) && !AllBinary.isEmpty(AllBinary.row(this, this.selection_pGDSettingsDialog).description) && width > (700 % Int32)
                    AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), (18 % Int32)))
                    AllBinary.text(GDSettingsDialog, graphics, AllBinary.row(this, this.selection_pGDSettingsDialog).description, x + this.bounds_pGDSettingsDialog[(15 % Int32) + 1] + this.bounds_pGDSettingsDialog[(17 % Int32) + 1] + (14 % Int32), y + this.bounds_pGDSettingsDialog[(16 % Int32) + 1] + jDivide(this.bounds_pGDSettingsDialog[(18 % Int32) + 1], (2 % Int32)), (0xbbcde4 % Int32))
                    AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), (22 % Int32)))
                end
            end
            left = x + this.bounds_pGDSettingsDialog[(3 % Int32) + 1]
            local w::Int32 = this.bounds_pGDSettingsDialog[(5 % Int32) + 1]
            local h::Int32 = this.bounds_pGDSettingsDialog[(6 % Int32) + 1]
            let
                i = this.first_pGDSettingsDialog
                while i < Base.min(AllBinary.count(this), this.first_pGDSettingsDialog + AllBinary.capacity(this))
                local top::Int32 = y + AllBinary.top(this, i)
                local middle::Int32 = top + jDivide(h, (2 % Int32))
                AllBinary.box(GDSettingsDialog, graphics, left, top, w, h, (i == this.selection_pGDSettingsDialog ? accent : (0x2a415e % Int32)))
                if this.pause_pGDSettingsDialog
                    AllBinary.center(GDSettingsDialog, graphics, this.buttons_pGDSettingsDialog[i + 1], left + jDivide(w, (2 % Int32)), middle)
                else
                    local row = AllBinary.row(this, i)
                    local item = row.item
                    AllBinary.text(GDSettingsDialog, graphics, row.caption, left + (16 % Int32), middle, (0xffffff % Int32))
                    if item.kind == staticGet_SLIDER(GDSettingsDialog)
                        local track::Int32 = left + jDivide(w, (2 % Int32))
                        local range::Int32 = jDivide(w, (2 % Int32)) - (100 % Int32)
                        local fill::Int32 = jNarrow(Int32, jMath_round(jDivide(jMul(range, (jSub(item.value, item.low))), Base.max(0.000001, jSub(item.high, item.low)))))
                        AllBinary.box(GDSettingsDialog, graphics, track, middle - (4 % Int32), range, (8 % Int32), (0x101c2b % Int32))
                        if fill > (0 % Int32)
                            AllBinary.box(GDSettingsDialog, graphics, track, middle - (4 % Int32), fill, (8 % Int32), (0x88d9ed % Int32))
                        end
                        AllBinary.setColor(graphics, (0xffffffff % Int32))
                        AllBinary.fillArc(graphics, track + fill - (8 % Int32), middle - (8 % Int32), (16 % Int32), (16 % Int32), (0 % Int32), (360 % Int32))
                        AllBinary.center(GDSettingsDialog, graphics, AllBinary.label(item), left + w - (51 % Int32), middle)
                    elseif item.kind == staticGet_TOGGLE(GDSettingsDialog)
                        AllBinary.box(GDSettingsDialog, graphics, left + w - (108 % Int32), top + (14 % Int32), (90 % Int32), h - (28 % Int32), (item.value >= 0.5 ? (0x267958 % Int32) : (0x536079 % Int32)))
                        AllBinary.center(GDSettingsDialog, graphics, AllBinary.label(item), left + w - (63 % Int32), middle)
                    else
                        AllBinary.center(GDSettingsDialog, graphics, jstr(jstr("<  ") * jstr(AllBinary.label(item))) * jstr("  >"), left + jDivide((3 % Int32) * w, (4 % Int32)), middle)
                    end
                end
                    i += Int32(1)
                end
            end
        finally
            AllBinary.setFont(graphics, original)
            AllBinary.setColor(graphics, color)
        end
        nothing
end

mutable struct Values <: JObject
    settings_pValues::Any
    active_pValues::Any
    client_pValues::Any
    Values() = new(nothing, nothing, nothing)
end


function initFieldsValues(this::Values)
        this.settings_pValues = AllBinary.newHashMap()
        this.active_pValues = ""
        
    nothing
end

function initValues(this::Values)
    initFieldsValues(this)
end

function newValues()
    this = Values()
    initValues(this)
    this
end
    

function bind(this::Values, client::jOverloadType(:AbeClientInformationInterface))
            this.client_pValues = client
        nothing
end
    

function clear(this::Values)
            AllBinary.clear(this.settings_pValues)
            this.active_pValues = ""
        nothing
end
    

function register(this::Values, state::jOverloadType(:GDInstructionState), dialog::jOverloadType(:GDSettingsDialog), item::jOverloadType(:Item))
            this.active_pValues = dialog.storage_pGDSettingsDialog
            local key = jstr(jstr(this.active_pValues) * jstr("/")) * jstr(item.id)
            if AllBinary.containsKey(this.settings_pValues, key)
                return AllBinary.get(this.settings_pValues, key)
            end
            if dialog.save_pGDSettingsDialog && !Base.isempty(this.active_pValues)
                local record = AllBinary.load(state, this.active_pValues, this.client_pValues, true)
                if AllBinary.has(record, item.id)
                    local entry = AllBinary.get(record, item.id)
                    local number = (Base.isa(entry, JSONObject) ? AllBinary.get(((entry)), "value") : entry)
                    AllBinary.assign(item, Base.parse(Float64, AllBinary.toString(number)))
                end
            end
            AllBinary.put(this.settings_pValues, key, item)
            return item
end
    

function write(this::Values, state::jOverloadType(:GDInstructionState), dialog::jOverloadType(:GDSettingsDialog), item::jOverloadType(:Item))
            this.active_pValues = dialog.storage_pGDSettingsDialog
            if dialog.save_pGDSettingsDialog && !Base.isempty(this.active_pValues)
                AllBinary.storeValue(state, this.active_pValues, AllBinary.load(state, this.active_pValues, this.client_pValues, false), item.id, item.value, this.client_pValues)
            end
        nothing
end
    

function number(this::Values, id)
            local key = jstr(jstr(this.active_pValues) * jstr("/")) * jstr(id)
            return jAs(Float64, (AllBinary.containsKey(this.settings_pValues, key) ? AllBinary.get(this.settings_pValues, key).value : (0 % Int32)))
end
    

function label(this::Values, id)
            local key = jstr(jstr(this.active_pValues) * jstr("/")) * jstr(id)
            return (AllBinary.containsKey(this.settings_pValues, key) ? AllBinary.label(AllBinary.get(this.settings_pValues, key)) : "")
end

mutable struct Item <: JObject
    kind::Int32
    id::Any
    low::Float64
    high::Float64
    step::Float64
    initial::Float64
    choices::Any
    suffix::Any
    value::Float64
    Item() = new(Int32(0), nothing, 0.0, 0.0, 0.0, 0.0, nothing, nothing, 0.0)
end


function initFieldsItem(this::Item)
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initItem(this::Item, kind, id, low, high, step, initial, choices, suffix)
        low = jAs(Float64, low)
        high = jAs(Float64, high)
        step = jAs(Float64, step)
        initial = jAs(Float64, initial)
        initFieldsItem(this)
            this.kind = kind
            this.id = id
            this.low = low
            this.high = Base.max(low, high)
            this.step = (step > 0.0 ? step : 1.0)
            this.initial = initial
            this.choices = choices
            this.suffix = suffix
            AllBinary.assign(this, initial)
        nothing
end

function newItem(kind, id, low, high, step, initial, choices, suffix)
    initializeJavaClass(Item)
    this = Item()
    initItem(this, kind, id, low, high, step, initial, choices, suffix)
    this
end
    

function assign(this::Item, requested)
        requested = jAs(Float64, requested)
            local snapped::Float64 = jAdd(this.low, jMul(jMath_round(jDivide((requested - this.low), this.step)), this.step))
            this.value = Base.max(this.low, Base.min(this.high, jDivide(jMath_round(snapped * 1000000.0), 1000000.0)))
        nothing
end
    

function label(this::Item)
            if this.kind == staticGet_TOGGLE(GDSettingsDialog)
                return (this.value >= 0.5 ? "On" : "Off")
            end
            if this.kind == staticGet_CHOICE(GDSettingsDialog) && jArrayLength(this.choices) > (0 % Int32)
                return AllBinary.trim(this.choices[(jToInt32(this.value) % Int32) + 1])
            end
            return jstr(((this.value == Float64(jToInt64(this.value)) ? jstr(jToInt64(this.value)) : jstr(this.value)))) * jstr(this.suffix)
end

mutable struct Row <: JObject
    item::Any
    caption::Any
    category::Any
    description::Any
    Row() = new(nothing, nothing, nothing, nothing)
end


function initFieldsRow(this::Row)
        
        
        
        this.description = ""
    nothing
end
    

function initRow(this::Row, item::jOverloadType(:Item), caption, category)
        initFieldsRow(this)
            this.item = item
            this.caption = caption
            this.category = category
        nothing
end

function newRow(item::jOverloadType(:Item), caption, category)
    initializeJavaClass(Row)
    this = Row()
    initRow(this, item, caption, category)
    this
end

