# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer

# Local queued dialogue and choices. The event sheet owns the results of each choice. 
mutable struct GDDialogueBox <: JObject
    lines_pGDDialogueBox::Any
    ids_pGDDialogueBox::Any
    labels_pGDDialogueBox::Any
    starts_pGDDialogueBox::Any
    ends_pGDDialogueBox::Any
    initialSpeed_pGDDialogueBox::Float64
    openOnAdd_pGDDialogueBox::Bool
    anywhere_pGDDialogueBox::Bool
    initialPause_pGDDialogueBox::Bool
    escape_pGDDialogueBox::Bool
    initialPortrait_pGDDialogueBox::Bool
    closeAtEnd_pGDDialogueBox::Bool
    controls_pGDDialogueBox::Bool
    widthMode_pGDDialogueBox::Any
    spacing_pGDDialogueBox::Int32
    style_pGDDialogueBox::Any
    bounds_pGDDialogueBox::Any
    current_pGDDialogueBox::Int32
    focused_pGDDialogueBox::Int32
    speed_pGDDialogueBox::Float64
    revealed_pGDDialogueBox::Float64
    priorScale_pGDDialogueBox::Float64
    open_pGDDialogueBox::Bool
    pause_pGDDialogueBox::Bool
    portrait_pGDDialogueBox::Bool
    pendingClose_pGDDialogueBox::Bool
    layoutDirty_pGDDialogueBox::Bool
    picked_pGDDialogueBox::Any
    inputFrame_pGDDialogueBox::Int64
    openedFrame_pGDDialogueBox::Int64
    pickedFrame_pGDDialogueBox::Int64
    advancedFrame_pGDDialogueBox::Int64
    typedFrame_pGDDialogueBox::Int64
    finishedFrame_pGDDialogueBox::Int64
    GDDialogueBox() = new(nothing, nothing, nothing, nothing, nothing, 0.0, false, false, false, false, false, false, false, nothing, Int32(0), nothing, nothing, Int32(0), Int32(0), 0.0, 0.0, 0.0, false, false, false, false, false, nothing, Int64(0), Int64(0), Int64(0), Int64(0), Int64(0), Int64(0))
end

const GDDialogueBox_EMPTYValue = Ref{Any}(nothing)
const GDDialogueBox_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDDialogueBox})
    initializeJavaClass(GDDialogueBox)
    if !GDDialogueBox_EMPTYSet[]
        GDDialogueBox_EMPTYSet[] = true
        GDDialogueBox_EMPTYValue[] = AllBinary.newGDDialogueBox((0 % Int32), false, false, false, false, false, false, false, "", (0 % Int32), jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    GDDialogueBox_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_EMPTYSet[] = true
    GDDialogueBox_EMPTYValue[] = value
end
const GDDialogueBox_WIDTHValue = Ref{Int32}(Int32(0))
const GDDialogueBox_WIDTHSet = Ref(false)
function staticGet_WIDTH(::Type{GDDialogueBox})
    if !GDDialogueBox_WIDTHSet[]
        GDDialogueBox_WIDTHSet[] = true
        GDDialogueBox_WIDTHValue[] = (0 % Int32)
    end
    GDDialogueBox_WIDTHValue[]
end
function staticSet_WIDTH(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_WIDTHSet[] = true
    GDDialogueBox_WIDTHValue[] = value
end
const GDDialogueBox_HEIGHTValue = Ref{Int32}(Int32(0))
const GDDialogueBox_HEIGHTSet = Ref(false)
function staticGet_HEIGHT(::Type{GDDialogueBox})
    if !GDDialogueBox_HEIGHTSet[]
        GDDialogueBox_HEIGHTSet[] = true
        GDDialogueBox_HEIGHTValue[] = (1 % Int32)
    end
    GDDialogueBox_HEIGHTValue[]
end
function staticSet_HEIGHT(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_HEIGHTSet[] = true
    GDDialogueBox_HEIGHTValue[] = value
end
const GDDialogueBox_BODY_LEFTValue = Ref{Int32}(Int32(0))
const GDDialogueBox_BODY_LEFTSet = Ref(false)
function staticGet_BODY_LEFT(::Type{GDDialogueBox})
    if !GDDialogueBox_BODY_LEFTSet[]
        GDDialogueBox_BODY_LEFTSet[] = true
        GDDialogueBox_BODY_LEFTValue[] = (2 % Int32)
    end
    GDDialogueBox_BODY_LEFTValue[]
end
function staticSet_BODY_LEFT(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_BODY_LEFTSet[] = true
    GDDialogueBox_BODY_LEFTValue[] = value
end
const GDDialogueBox_BODY_TOPValue = Ref{Int32}(Int32(0))
const GDDialogueBox_BODY_TOPSet = Ref(false)
function staticGet_BODY_TOP(::Type{GDDialogueBox})
    if !GDDialogueBox_BODY_TOPSet[]
        GDDialogueBox_BODY_TOPSet[] = true
        GDDialogueBox_BODY_TOPValue[] = (3 % Int32)
    end
    GDDialogueBox_BODY_TOPValue[]
end
function staticSet_BODY_TOP(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_BODY_TOPSet[] = true
    GDDialogueBox_BODY_TOPValue[] = value
end
const GDDialogueBox_BODY_WIDTHValue = Ref{Int32}(Int32(0))
const GDDialogueBox_BODY_WIDTHSet = Ref(false)
function staticGet_BODY_WIDTH(::Type{GDDialogueBox})
    if !GDDialogueBox_BODY_WIDTHSet[]
        GDDialogueBox_BODY_WIDTHSet[] = true
        GDDialogueBox_BODY_WIDTHValue[] = (4 % Int32)
    end
    GDDialogueBox_BODY_WIDTHValue[]
end
function staticSet_BODY_WIDTH(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_BODY_WIDTHSet[] = true
    GDDialogueBox_BODY_WIDTHValue[] = value
end
const GDDialogueBox_FULL_LEFTValue = Ref{Int32}(Int32(0))
const GDDialogueBox_FULL_LEFTSet = Ref(false)
function staticGet_FULL_LEFT(::Type{GDDialogueBox})
    if !GDDialogueBox_FULL_LEFTSet[]
        GDDialogueBox_FULL_LEFTSet[] = true
        GDDialogueBox_FULL_LEFTValue[] = (5 % Int32)
    end
    GDDialogueBox_FULL_LEFTValue[]
end
function staticSet_FULL_LEFT(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_FULL_LEFTSet[] = true
    GDDialogueBox_FULL_LEFTValue[] = value
end
const GDDialogueBox_BUTTON_WIDTHValue = Ref{Int32}(Int32(0))
const GDDialogueBox_BUTTON_WIDTHSet = Ref(false)
function staticGet_BUTTON_WIDTH(::Type{GDDialogueBox})
    if !GDDialogueBox_BUTTON_WIDTHSet[]
        GDDialogueBox_BUTTON_WIDTHSet[] = true
        GDDialogueBox_BUTTON_WIDTHValue[] = (6 % Int32)
    end
    GDDialogueBox_BUTTON_WIDTHValue[]
end
function staticSet_BUTTON_WIDTH(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_BUTTON_WIDTHSet[] = true
    GDDialogueBox_BUTTON_WIDTHValue[] = value
end
const GDDialogueBox_BUTTON_HEIGHTValue = Ref{Int32}(Int32(0))
const GDDialogueBox_BUTTON_HEIGHTSet = Ref(false)
function staticGet_BUTTON_HEIGHT(::Type{GDDialogueBox})
    if !GDDialogueBox_BUTTON_HEIGHTSet[]
        GDDialogueBox_BUTTON_HEIGHTSet[] = true
        GDDialogueBox_BUTTON_HEIGHTValue[] = (7 % Int32)
    end
    GDDialogueBox_BUTTON_HEIGHTValue[]
end
function staticSet_BUTTON_HEIGHT(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_BUTTON_HEIGHTSet[] = true
    GDDialogueBox_BUTTON_HEIGHTValue[] = value
end
const GDDialogueBox_SIDE_MARGINValue = Ref{Int32}(Int32(0))
const GDDialogueBox_SIDE_MARGINSet = Ref(false)
function staticGet_SIDE_MARGIN(::Type{GDDialogueBox})
    if !GDDialogueBox_SIDE_MARGINSet[]
        GDDialogueBox_SIDE_MARGINSet[] = true
        GDDialogueBox_SIDE_MARGINValue[] = (8 % Int32)
    end
    GDDialogueBox_SIDE_MARGINValue[]
end
function staticSet_SIDE_MARGIN(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_SIDE_MARGINSet[] = true
    GDDialogueBox_SIDE_MARGINValue[] = value
end
const GDDialogueBox_MINIMUM_WIDTHValue = Ref{Int32}(Int32(0))
const GDDialogueBox_MINIMUM_WIDTHSet = Ref(false)
function staticGet_MINIMUM_WIDTH(::Type{GDDialogueBox})
    if !GDDialogueBox_MINIMUM_WIDTHSet[]
        GDDialogueBox_MINIMUM_WIDTHSet[] = true
        GDDialogueBox_MINIMUM_WIDTHValue[] = (9 % Int32)
    end
    GDDialogueBox_MINIMUM_WIDTHValue[]
end
function staticSet_MINIMUM_WIDTH(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_MINIMUM_WIDTHSet[] = true
    GDDialogueBox_MINIMUM_WIDTHValue[] = value
end
const GDDialogueBox_GAPValue = Ref{Int32}(Int32(0))
const GDDialogueBox_GAPSet = Ref(false)
function staticGet_GAP(::Type{GDDialogueBox})
    if !GDDialogueBox_GAPSet[]
        GDDialogueBox_GAPSet[] = true
        GDDialogueBox_GAPValue[] = (10 % Int32)
    end
    GDDialogueBox_GAPValue[]
end
function staticSet_GAP(::Type{GDDialogueBox}, value)
    initializeJavaClass(GDDialogueBox)
    GDDialogueBox_GAPSet[] = true
    GDDialogueBox_GAPValue[] = value
end
const GDDialogueBox_javaInit = JClassInit()
function initializeJavaClass(::Type{GDDialogueBox})
    GDDialogueBox_javaInit.state[] == 2 && return nothing
    jInitialize!(GDDialogueBox_javaInit, GDDialogueBox) do
        GDDialogueBox_EMPTYValue[] = nothing
        GDDialogueBox_EMPTYSet[] = true
        GDDialogueBox_WIDTHValue[] = (0 % Int32)
        GDDialogueBox_WIDTHSet[] = true
        GDDialogueBox_HEIGHTValue[] = (1 % Int32)
        GDDialogueBox_HEIGHTSet[] = true
        GDDialogueBox_BODY_LEFTValue[] = (2 % Int32)
        GDDialogueBox_BODY_LEFTSet[] = true
        GDDialogueBox_BODY_TOPValue[] = (3 % Int32)
        GDDialogueBox_BODY_TOPSet[] = true
        GDDialogueBox_BODY_WIDTHValue[] = (4 % Int32)
        GDDialogueBox_BODY_WIDTHSet[] = true
        GDDialogueBox_FULL_LEFTValue[] = (5 % Int32)
        GDDialogueBox_FULL_LEFTSet[] = true
        GDDialogueBox_BUTTON_WIDTHValue[] = (6 % Int32)
        GDDialogueBox_BUTTON_WIDTHSet[] = true
        GDDialogueBox_BUTTON_HEIGHTValue[] = (7 % Int32)
        GDDialogueBox_BUTTON_HEIGHTSet[] = true
        GDDialogueBox_SIDE_MARGINValue[] = (8 % Int32)
        GDDialogueBox_SIDE_MARGINSet[] = true
        GDDialogueBox_MINIMUM_WIDTHValue[] = (9 % Int32)
        GDDialogueBox_MINIMUM_WIDTHSet[] = true
        GDDialogueBox_GAPValue[] = (10 % Int32)
        GDDialogueBox_GAPSet[] = true
        GDDialogueBox_EMPTYValue[] = AllBinary.newGDDialogueBox((0 % Int32), false, false, false, false, false, false, false, "", (0 % Int32), jNewArray(Int32, (0 % Int32), Int32(0)))
        GDDialogueBox_WIDTHValue[] = (0 % Int32)
        GDDialogueBox_HEIGHTValue[] = (1 % Int32)
        GDDialogueBox_BODY_LEFTValue[] = (2 % Int32)
        GDDialogueBox_BODY_TOPValue[] = (3 % Int32)
        GDDialogueBox_BODY_WIDTHValue[] = (4 % Int32)
        GDDialogueBox_FULL_LEFTValue[] = (5 % Int32)
        GDDialogueBox_BUTTON_WIDTHValue[] = (6 % Int32)
        GDDialogueBox_BUTTON_HEIGHTValue[] = (7 % Int32)
        GDDialogueBox_SIDE_MARGINValue[] = (8 % Int32)
        GDDialogueBox_MINIMUM_WIDTHValue[] = (9 % Int32)
        GDDialogueBox_GAPValue[] = (10 % Int32)
    end
    nothing
end


function initFieldsGDDialogueBox(this::GDDialogueBox)
    this.lines_pGDDialogueBox = AllBinary.newArrayList()
    this.ids_pGDDialogueBox = AllBinary.newArrayList()
    this.labels_pGDDialogueBox = AllBinary.newArrayList()
    this.starts_pGDDialogueBox = AllBinary.newArrayList()
    this.ends_pGDDialogueBox = AllBinary.newArrayList()
    
    
    
    
    
    
    
    
    
    
    
    this.bounds_pGDDialogueBox = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    
    this.priorScale_pGDDialogueBox = 1.0
    
    
    
    
    
    this.picked_pGDDialogueBox = ""
    this.inputFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
    this.openedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
    this.pickedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
    this.advancedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
    this.typedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
    this.finishedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
    nothing
end


function initGDDialogueBox(this::GDDialogueBox, speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style)
        speed = jAs(Float64, speed)
        initFieldsGDDialogueBox(this)
        this.initialSpeed_pGDDialogueBox = speed
        this.openOnAdd_pGDDialogueBox = openOnAdd
        this.anywhere_pGDDialogueBox = anywhere
        this.initialPause_pGDDialogueBox = pause
        this.escape_pGDDialogueBox = escape
        this.initialPortrait_pGDDialogueBox = portrait
        this.closeAtEnd_pGDDialogueBox = closeAtEnd
        this.controls_pGDDialogueBox = controls
        this.widthMode_pGDDialogueBox = widthMode
        this.spacing_pGDDialogueBox = spacing
        this.style_pGDDialogueBox = style
        AllBinary.reset(this)
        nothing
end

function newGDDialogueBox(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style)
    initializeJavaClass(GDDialogueBox)
    this = GDDialogueBox()
    initGDDialogueBox(this, speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style)
    this
end


function reset(this::GDDialogueBox)
        AllBinary.clear(this)
        this.open_pGDDialogueBox = false
        this.pause_pGDDialogueBox = this.initialPause_pGDDialogueBox
        this.portrait_pGDDialogueBox = this.initialPortrait_pGDDialogueBox
        this.speed_pGDDialogueBox = this.initialSpeed_pGDDialogueBox
        this.inputFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
        this.openedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
        this.pickedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
        this.finishedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
        this.advancedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
        this.typedFrame_pGDDialogueBox = jNarrow(Int64, -(1 % Int32))
        this.picked_pGDDialogueBox = ""
        nothing
end


function clear(this::GDDialogueBox)
        AllBinary.clear(this.lines_pGDDialogueBox)
        AllBinary.clear(this.ids_pGDDialogueBox)
        AllBinary.clear(this.labels_pGDDialogueBox)
        this.current_pGDDialogueBox = (0 % Int32)
        this.focused_pGDDialogueBox = (0 % Int32)
        this.revealed_pGDDialogueBox = 0.0
        this.layoutDirty_pGDDialogueBox = true
        this.bounds_pGDDialogueBox = jNewArray(Int32, (0 % Int32), Int32(0))
        nothing
end


function setPause(this::GDDialogueBox, state::jOverloadType(:GDInstructionState), pause)
        if this.open_pGDDialogueBox && this.pause_pGDDialogueBox != pause
            if pause
                this.priorScale_pGDDialogueBox = state.timeScale
                state.timeScale = (0 % Int32)
            else
                state.timeScale = this.priorScale_pGDDialogueBox
            end
        end
        this.pause_pGDDialogueBox = pause
        nothing
end


function setPortrait(this::GDDialogueBox, portrait)
        this.portrait_pGDDialogueBox = portrait
        this.layoutDirty_pGDDialogueBox = true
        nothing
end


function setSpeed(this::GDDialogueBox, speed)
        speed = jAs(Float64, speed)
        this.speed_pGDDialogueBox = speed
        if speed <= 0.0
            AllBinary.skip(this)
        end
        nothing
end


function open(this::GDDialogueBox, state::jOverloadType(:GDInstructionState))
        if !this.open_pGDDialogueBox && this.pause_pGDDialogueBox
            this.priorScale_pGDDialogueBox = state.timeScale
            state.timeScale = (0 % Int32)
        end
        this.open_pGDDialogueBox = true
        this.openedFrame_pGDDialogueBox = AllBinary.frameIndex(state)
        this.inputFrame_pGDDialogueBox = this.openedFrame_pGDDialogueBox
        this.pendingClose_pGDDialogueBox = false
        this.current_pGDDialogueBox = (0 % Int32)
        AllBinary.loadLine(this)
        nothing
end


function close(this::GDDialogueBox, state::jOverloadType(:GDInstructionState))
        if this.open_pGDDialogueBox && this.pause_pGDDialogueBox
            state.timeScale = this.priorScale_pGDDialogueBox
        end
        this.open_pGDDialogueBox = false
        this.pendingClose_pGDDialogueBox = false
        nothing
end


function addLine(this::GDDialogueBox, state::jOverloadType(:GDInstructionState), speaker, body, portrait, replace)
        if replace
            AllBinary.clear(this)
        end
        AllBinary.add(this.lines_pGDDialogueBox, AllBinary.newLine(speaker, body, portrait))
        this.pendingClose_pGDDialogueBox = false
        if !this.open_pGDDialogueBox && (this.openOnAdd_pGDDialogueBox || replace)
            AllBinary.open(this, state)
        elseif AllBinary.size(this.lines_pGDDialogueBox) == (1 % Int32)
            AllBinary.loadLine(this)
        end
        nothing
end


function addChoice(this::GDDialogueBox, id, label)
        AllBinary.add(this.ids_pGDDialogueBox, id)
        AllBinary.add(this.labels_pGDDialogueBox, label)
        this.layoutDirty_pGDDialogueBox = true
        nothing
end


function loadLine(this::GDDialogueBox)
        this.focused_pGDDialogueBox = (0 % Int32)
        this.revealed_pGDDialogueBox = 0.0
        this.layoutDirty_pGDDialogueBox = true
        if this.speed_pGDDialogueBox <= 0.0
            AllBinary.skip(this)
        end
        nothing
end


function skip(this::GDDialogueBox)
        if this.current_pGDDialogueBox < AllBinary.size(this.lines_pGDDialogueBox)
            this.revealed_pGDDialogueBox = Float64(AllBinary.length(jField(AllBinary.get(this.lines_pGDDialogueBox, this.current_pGDDialogueBox), Val(:body_pLine), Val(:body))[]))
        end
        nothing
end


function typing(this::GDDialogueBox)
        return this.open_pGDDialogueBox && this.current_pGDDialogueBox < AllBinary.size(this.lines_pGDDialogueBox) && this.revealed_pGDDialogueBox < Float64(AllBinary.length(jField(AllBinary.get(this.lines_pGDDialogueBox, this.current_pGDDialogueBox), Val(:body_pLine), Val(:body))[]))
end


function waiting(this::GDDialogueBox)
        return this.open_pGDDialogueBox && !AllBinary.typing(this) && this.current_pGDDialogueBox + (1 % Int32) == AllBinary.size(this.lines_pGDDialogueBox) && !AllBinary.isEmpty(this.ids_pGDDialogueBox)
end


function isOpen(this::GDDialogueBox)
        return this.open_pGDDialogueBox
end


function finished(this::GDDialogueBox, frame)
        frame = jAs(Int64, frame)
        return this.finishedFrame_pGDDialogueBox == frame
end


function advanced(this::GDDialogueBox, frame)
        frame = jAs(Int64, frame)
        return this.advancedFrame_pGDDialogueBox == frame
end


function typed(this::GDDialogueBox, frame)
        frame = jAs(Int64, frame)
        return this.typedFrame_pGDDialogueBox == frame
end


function chose(this::GDDialogueBox, frame)
        frame = jAs(Int64, frame)
        return this.pickedFrame_pGDDialogueBox == frame
end


function picked(this::GDDialogueBox, frame)
        frame = jAs(Int64, frame)
        return (AllBinary.chose(this, frame) ? this.picked_pGDDialogueBox : "")
end


function focusedChoice(this::GDDialogueBox)
        return (AllBinary.waiting(this) ? AllBinary.get(this.ids_pGDDialogueBox, this.focused_pGDDialogueBox) : "")
end


function speaker(this::GDDialogueBox)
        return (AllBinary.isEmpty(this.lines_pGDDialogueBox) ? "" : jField(AllBinary.get(this.lines_pGDDialogueBox, this.current_pGDDialogueBox), Val(:speaker_pLine), Val(:speaker))[])
end


function portrait(this::GDDialogueBox)
        return (AllBinary.isEmpty(this.lines_pGDDialogueBox) ? "" : jField(AllBinary.get(this.lines_pGDDialogueBox, this.current_pGDDialogueBox), Val(:portrait_pLine), Val(:portrait))[])
end


function lineIndex(this::GDDialogueBox)
        return this.current_pGDDialogueBox
end


function lineCount(this::GDDialogueBox)
        return AllBinary.size(this.lines_pGDDialogueBox)
end


function advance(this::GDDialogueBox, state::jOverloadType(:GDInstructionState))
        if !this.open_pGDDialogueBox || AllBinary.isEmpty(this.lines_pGDDialogueBox)
            return
        end
        if AllBinary.typing(this)
            AllBinary.skip(this)
        elseif AllBinary.waiting(this)
            this.picked_pGDDialogueBox = AllBinary.get(this.ids_pGDDialogueBox, this.focused_pGDDialogueBox)
            this.pickedFrame_pGDDialogueBox = AllBinary.frameIndex(state)
            AllBinary.clear(this)
            this.pendingClose_pGDDialogueBox = this.closeAtEnd_pGDDialogueBox
        elseif this.current_pGDDialogueBox + (1 % Int32) < AllBinary.size(this.lines_pGDDialogueBox)
            this.current_pGDDialogueBox += Int32(1)
            this.advancedFrame_pGDDialogueBox = AllBinary.frameIndex(state)
            AllBinary.loadLine(this)
        else
            this.finishedFrame_pGDDialogueBox = AllBinary.frameIndex(state)
            AllBinary.clear(this)
            if this.closeAtEnd_pGDDialogueBox
                AllBinary.close(this, state)
            end
        end
        nothing
end


function input(this::GDDialogueBox, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        local frame::Int64 = AllBinary.frameIndex(state)
        if !this.open_pGDDialogueBox || this.inputFrame_pGDDialogueBox == frame
            return
        end
        this.inputFrame_pGDDialogueBox = frame
        if this.pendingClose_pGDDialogueBox
            AllBinary.close(this, state)
            return
        end
        if AllBinary.typing(this)
            local before::Int32 = (jToInt32(this.revealed_pGDDialogueBox) % Int32)
            this.revealed_pGDDialogueBox = Base.min(AllBinary.length(jField(AllBinary.get(this.lines_pGDDialogueBox, this.current_pGDDialogueBox), Val(:body_pLine), Val(:body))[]), jAdd(this.revealed_pGDDialogueBox, jMul(this.speed_pGDDialogueBox, state.dialogueDelta)))
            if (jToInt32(this.revealed_pGDDialogueBox) % Int32) > before
                this.typedFrame_pGDDialogueBox = frame
            end
        end
        if !this.controls_pGDDialogueBox || !AllBinary.isVisible(layer) || !AllBinary.layerVisible(state, layer.gdObject.gdLayerName) || frame - this.openedFrame_pGDDialogueBox < Int64(2)
            return
        end
        if this.escape_pGDDialogueBox && AllBinary.justPressed(state, "Escape")
            AllBinary.close(this, state)
            return
        end
        if AllBinary.waiting(this)
            if jArrayLength(this.bounds_pGDDialogueBox) != (2 % Int32) + (4 % Int32) * AllBinary.size(this.ids_pGDDialogueBox)
                AllBinary.choiceBounds(this, AllBinary.getYP(layer), jNewArray(Int32, (0 % Int32), Int32(0)))
            end
            local hit::Int32 = AllBinary.titleHit(state, layer, this.bounds_pGDDialogueBox)
            if hit >= (0 % Int32)
                this.focused_pGDDialogueBox = hit
                AllBinary.advance(this, state)
                return
            end
            if AllBinary.justPressed(state, "Up") || AllBinary.justPressed(state, "w")
                this.focused_pGDDialogueBox = (this.focused_pGDDialogueBox + AllBinary.size(this.ids_pGDDialogueBox) - (1 % Int32)) % AllBinary.size(this.ids_pGDDialogueBox)
            elseif AllBinary.justPressed(state, "Down") || AllBinary.justPressed(state, "s")
                this.focused_pGDDialogueBox = (this.focused_pGDDialogueBox + (1 % Int32)) % AllBinary.size(this.ids_pGDDialogueBox)
            end
        elseif (this.anywhere_pGDDialogueBox ? AllBinary.hasDialogueClick(state) : AllBinary.clicked(state, layer))
            AllBinary.advance(this, state)
            return
        end
        if AllBinary.justPressed(state, "Space") || AllBinary.justPressed(state, "Return")
            AllBinary.advance(this, state)
        end
        nothing
end


function choiceBounds(this::GDDialogueBox, originY, measured)
        local width::Int32 = this.style_pGDDialogueBox[staticGet_WIDTH(GDDialogueBox) + 1]
        local height::Int32 = this.style_pGDDialogueBox[staticGet_HEIGHT(GDDialogueBox) + 1]
        local margin::Int32 = this.style_pGDDialogueBox[staticGet_SIDE_MARGIN(GDDialogueBox) + 1]
        local h::Int32 = this.style_pGDDialogueBox[staticGet_BUTTON_HEIGHT(GDDialogueBox) + 1]
        local stack::Int32 = AllBinary.size(this.ids_pGDDialogueBox) * (h + this.spacing_pGDDialogueBox) - this.spacing_pGDDialogueBox
        local gap::Int32 = this.style_pGDDialogueBox[staticGet_GAP(GDDialogueBox) + 1]
        local top::Int32 = (originY >= stack + gap + (8 % Int32) ? -stack - gap : height + gap)
        local shape = jArrayLocal(Int32, jNewArray(Int32, (2 % Int32) + (4 % Int32) * AllBinary.size(this.ids_pGDDialogueBox), Int32(0)))
        shape[(0 % Int32) + 1] = width
        shape[(1 % Int32) + 1] = height
        local widest::Int32 = (0 % Int32)
        for label in jIterable(measured)
            widest = Base.max(widest, label)
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(this.ids_pGDDialogueBox)
            local w::Int32 = this.style_pGDDialogueBox[staticGet_BUTTON_WIDTH(GDDialogueBox) + 1]
            if i < jArrayLength(measured) && jStartsWith(this.widthMode_pGDDialogueBox, "Fit to")
                local text::Int32 = ((this.widthMode_pGDDialogueBox == "Fit to each label") ? measured[i + 1] : widest)
                w = Base.min(width - (2 % Int32) * margin, Base.max(this.style_pGDDialogueBox[staticGet_MINIMUM_WIDTH(GDDialogueBox) + 1], text + h))
            end
            local start::Int32 = (2 % Int32) + i * (4 % Int32)
            shape[start + 1] = width - margin - w
            shape[start + (1 % Int32) + 1] = top + i * (h + this.spacing_pGDDialogueBox)
            shape[start + (2 % Int32) + 1] = w
            shape[start + (3 % Int32) + 1] = h
                i += Int32(1)
            end
        end
        this.bounds_pGDDialogueBox = shape
        nothing
end


function layoutBodyText(this::GDDialogueBox, text, font::jOverloadType(:Font), width)
        AllBinary.clear(this.starts_pGDDialogueBox)
        AllBinary.clear(this.ends_pGDDialogueBox)
        local first::Int32 = (0 % Int32)
        while first < jLength(text)
            local end_::Int32 = first
            local space::Int32 = -(1 % Int32)
            while end_ < jLength(text) && jCharAt(text, end_) != UInt16('\n')
                if end_ > first && AllBinary.stringWidth(font, jSubstring(text, first, end_ + (1 % Int32))) > width
                    break
                end
                if jCharAt(text, end_) == UInt16(' ')
                    space = end_
                end
                end_ += Int32(1)
            end
            if end_ < jLength(text) && jCharAt(text, end_) != UInt16('\n') && space > first
                end_ = space
            end
            AllBinary.add(this.starts_pGDDialogueBox, first)
            AllBinary.add(this.ends_pGDDialogueBox, end_)
            first = end_
            while first < jLength(text) && jCharAt(text, first) == UInt16(' ')
                first += Int32(1)
            end
            if first < jLength(text) && jCharAt(text, first) == UInt16('\n')
                first += Int32(1)
            end
        end
        nothing
end


function paint(this::GDDialogueBox, graphics::jOverloadType(:Graphics), x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if !this.open_pGDDialogueBox || AllBinary.isEmpty(this.lines_pGDDialogueBox) || width <= (0 % Int32) || height <= (0 % Int32)
            return
        end
        local line = AllBinary.get(this.lines_pGDDialogueBox, this.current_pGDDialogueBox)
        local previous = AllBinary.getFont(graphics)
        local color::Int32 = AllBinary.getColor(graphics)
        local sx::Float64 = jDivide(Float64(width), Float64(this.style_pGDDialogueBox[staticGet_WIDTH(GDDialogueBox) + 1]))
        local sy::Float64 = jDivide(Float64(height), Float64(this.style_pGDDialogueBox[staticGet_HEIGHT(GDDialogueBox) + 1]))
        local hasPortrait::Bool = this.portrait_pGDDialogueBox && !AllBinary.isEmpty(line.portrait_pLine) && this.style_pGDDialogueBox[staticGet_FULL_LEFT(GDDialogueBox) + 1] < this.style_pGDDialogueBox[staticGet_BODY_LEFT(GDDialogueBox) + 1]
        local left::Int32 = (hasPortrait ? this.style_pGDDialogueBox[staticGet_BODY_LEFT(GDDialogueBox) + 1] : this.style_pGDDialogueBox[staticGet_FULL_LEFT(GDDialogueBox) + 1])
        local textWidth::Int32 = Base.max((1 % Int32), (jToInt32((Float64((this.style_pGDDialogueBox[staticGet_BODY_WIDTH(GDDialogueBox) + 1] + this.style_pGDDialogueBox[staticGet_BODY_LEFT(GDDialogueBox) + 1] - left)) * sx)) % Int32))
        local top::Int32 = y + (jToInt32((Float64(this.style_pGDDialogueBox[staticGet_BODY_TOP(GDDialogueBox) + 1]) * sy)) % Int32)
        local accent::Int32 = (this.style_pGDDialogueBox[staticGet_WIDTH(GDDialogueBox) + 1] > (800 % Int32) ? (0x296451 % Int32) : (0x246181 % Int32))
        try
            local normal = AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), Base.max((10 % Int32), jDivide(height, (11 % Int32))))
            local bold = AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), Base.max((10 % Int32), jDivide(height, (11 % Int32))))
            if this.layoutDirty_pGDDialogueBox
                AllBinary.layoutBodyText(this, line.body_pLine, normal, textWidth)
                local widths = jArrayLocal(Int32, jNewArray(Int32, AllBinary.size(this.labels_pGDDialogueBox), Int32(0)))
                let
                    local i::Int32 = (0 % Int32)
                    while i < jArrayLength(widths)
                    widths[i + 1] = (jToInt32(jMath_ceil(jDivide(AllBinary.stringWidth(bold, AllBinary.get(this.labels_pGDDialogueBox, i)), sx))) % Int32)
                        i += Int32(1)
                    end
                end
                AllBinary.choiceBounds(this, (jToInt32((jDivide(Float64(y), sy))) % Int32), widths)
                this.layoutDirty_pGDDialogueBox = false
            end
            AllBinary.box(GDSettingsDialog, graphics, x, y + jDivide(height, (8 % Int32)), width, jDivide(height * (7 % Int32), (8 % Int32)), accent)
            AllBinary.box(GDSettingsDialog, graphics, x + (4 % Int32), y + jDivide(height, (8 % Int32)) + (4 % Int32), width - (8 % Int32), jDivide(height * (7 % Int32), (8 % Int32)) - (8 % Int32), (0x162338 % Int32))
            AllBinary.setFont(graphics, bold)
            if !AllBinary.isEmpty(line.speaker_pLine)
                local plate::Int32 = Base.min(jDivide(width * (4 % Int32), (5 % Int32)), Base.max(jDivide(width, (4 % Int32)), jAdd(AllBinary.stringWidth(bold, line.speaker_pLine), (40 % Int32))))
                AllBinary.box(GDSettingsDialog, graphics, x + jDivide(width, (16 % Int32)), y, plate, jDivide(height, (4 % Int32)), accent)
                AllBinary.center(GDSettingsDialog, graphics, line.speaker_pLine, x + jDivide(width, (16 % Int32)) + jDivide(plate, (2 % Int32)), y + jDivide(height, (8 % Int32)))
            end
            if hasPortrait
                local inset::Int32 = x + (jToInt32((Float64(this.style_pGDDialogueBox[staticGet_FULL_LEFT(GDDialogueBox) + 1]) * sx)) % Int32)
                local size::Int32 = (jToInt32((Float64((left - this.style_pGDDialogueBox[staticGet_FULL_LEFT(GDDialogueBox) + 1])) * sx)) % Int32) - (14 % Int32)
                AllBinary.box(GDSettingsDialog, graphics, inset, top, size, size, accent)
                AllBinary.center(GDSettingsDialog, graphics, line.portrait_pLine, inset + jDivide(size, (2 % Int32)), top + jDivide(size, (2 % Int32)))
            end
            AllBinary.setFont(graphics, normal)
            let
                i = (0 % Int32)
                while i < AllBinary.size(this.starts_pGDDialogueBox)
                local start::Int32 = AllBinary.get(this.starts_pGDDialogueBox, i)
                local end_::Int32 = Base.min(AllBinary.get(this.ends_pGDDialogueBox, i), (jToInt32(this.revealed_pGDDialogueBox) % Int32))
                if end_ <= start
                    @goto jNext7
                end
                AllBinary.text(GDSettingsDialog, graphics, AllBinary.substring(line.body_pLine, start, end_), x + (jToInt32((Float64(left) * sx)) % Int32), jAdd(jAdd(top, jMul(i, AllBinary.getHeight(normal))), jDivide(AllBinary.getHeight(normal), (2 % Int32))), (0xffffff % Int32))
                    @label jNext7
                    i += Int32(1)
                end
            end
            if AllBinary.waiting(this)
                AllBinary.setFont(graphics, bold)
                let
                    i = (0 % Int32)
                    while i < AllBinary.size(this.ids_pGDDialogueBox)
                    start = (2 % Int32) + (4 % Int32) * i
                    local bx::Int32 = x + (jToInt32((Float64(this.bounds_pGDDialogueBox[start + 1]) * sx)) % Int32)
                    local by::Int32 = y + (jToInt32((Float64(this.bounds_pGDDialogueBox[start + (1 % Int32) + 1]) * sy)) % Int32)
                    local w::Int32 = (jToInt32((Float64(this.bounds_pGDDialogueBox[start + (2 % Int32) + 1]) * sx)) % Int32)
                    local h::Int32 = (jToInt32((Float64(this.bounds_pGDDialogueBox[start + (3 % Int32) + 1]) * sy)) % Int32)
                    AllBinary.box(GDSettingsDialog, graphics, bx, by, w, h, (i == this.focused_pGDDialogueBox ? (0x8c5b26 % Int32) : accent))
                    AllBinary.center(GDSettingsDialog, graphics, AllBinary.get(this.labels_pGDDialogueBox, i), bx + jDivide(w, (2 % Int32)), by + jDivide(h, (2 % Int32)))
                        i += Int32(1)
                    end
                end
            elseif !AllBinary.typing(this)
                AllBinary.text(GDSettingsDialog, graphics, ">", x + width - (46 % Int32), y + height - (34 % Int32), (0xffdc84 % Int32))
            end
        finally
            AllBinary.setFont(graphics, previous)
            AllBinary.setColor(graphics, color)
        end
        nothing
end

mutable struct Line <: JObject
    speaker_pLine::Any
    body_pLine::Any
    portrait_pLine::Any
    Line() = new(nothing, nothing, nothing)
end


function initFieldsLine(this::Line)
        
        
        
    nothing
end
    

function initLine(this::Line, speaker, body, portrait)
        initFieldsLine(this)
            this.speaker_pLine = speaker
            this.body_pLine = body
            this.portrait_pLine = portrait
        nothing
end

function newLine(speaker, body, portrait)
    initializeJavaClass(Line)
    this = Line()
    initLine(this, speaker, body, portrait)
    this
end

