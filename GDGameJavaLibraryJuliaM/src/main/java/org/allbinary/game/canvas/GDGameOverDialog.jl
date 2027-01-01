# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer

# Score and retry controls for the GameOverDialog extension. 
mutable struct GDGameOverDialog <: JObject
    header_pGDGameOverDialog::Any
    highScore_pGDGameOverDialog::Any
    retry_pGDGameOverDialog::Any
    maximum_pGDGameOverDialog::Int32
    bounds_pGDGameOverDialog::Any
    ready_pGDGameOverDialog::Bool
    scoreLabel_pGDGameOverDialog::Any
    challenge_pGDGameOverDialog::Any
    GDGameOverDialog() = new(nothing, nothing, nothing, Int32(0), nothing, false, nothing, nothing)
end

const GDGameOverDialog_EMPTYValue = Ref{Any}(nothing)
const GDGameOverDialog_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDGameOverDialog})
    initializeJavaClass(GDGameOverDialog)
    if !GDGameOverDialog_EMPTYSet[]
        GDGameOverDialog_EMPTYSet[] = true
        GDGameOverDialog_EMPTYValue[] = AllBinary.newGDGameOverDialog("", "", "", (0 % Int32), jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    GDGameOverDialog_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDGameOverDialog}, value)
    initializeJavaClass(GDGameOverDialog)
    GDGameOverDialog_EMPTYSet[] = true
    GDGameOverDialog_EMPTYValue[] = value
end
const GDGameOverDialog_javaInit = JClassInit()
function initializeJavaClass(::Type{GDGameOverDialog})
    GDGameOverDialog_javaInit.state[] == 2 && return nothing
    jInitialize!(GDGameOverDialog_javaInit, GDGameOverDialog) do
        GDGameOverDialog_EMPTYValue[] = nothing
        GDGameOverDialog_EMPTYSet[] = true
        GDGameOverDialog_EMPTYValue[] = AllBinary.newGDGameOverDialog("", "", "", (0 % Int32), jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    nothing
end


function initFieldsGDGameOverDialog(this::GDGameOverDialog)
    
    
    
    
    
    
    this.scoreLabel_pGDGameOverDialog = ""
    this.challenge_pGDGameOverDialog = ""
    nothing
end


function initGDGameOverDialog(this::GDGameOverDialog, header, highScore, retry, maximum, bounds)
        initFieldsGDGameOverDialog(this)
        this.header_pGDGameOverDialog = header
        this.highScore_pGDGameOverDialog = highScore
        this.retry_pGDGameOverDialog = retry
        this.maximum_pGDGameOverDialog = maximum
        this.bounds_pGDGameOverDialog = bounds
        nothing
end

function newGDGameOverDialog(header, highScore, retry, maximum, bounds)
    initializeJavaClass(GDGameOverDialog)
    this = GDGameOverDialog()
    initGDGameOverDialog(this, header, highScore, retry, maximum, bounds)
    this
end


function reset(this::GDGameOverDialog)
        this.ready_pGDGameOverDialog = false
        nothing
end


function setScore(this::GDGameOverDialog, score)
        score = jAs(Int32, score)
        this.scoreLabel_pGDGameOverDialog = jstr(jstr("You got ") * jstr(score)) * jstr(" points!")
        this.challenge_pGDGameOverDialog = (score < this.maximum_pGDGameOverDialog ? jstr(jstr("Can you get ") * jstr(this.maximum_pGDGameOverDialog)) * jstr(" points?") : this.highScore_pGDGameOverDialog)
        this.ready_pGDGameOverDialog = true
        nothing
end


function retryClicked(this::GDGameOverDialog, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        return this.ready_pGDGameOverDialog && AllBinary.isVisible(layer) && AllBinary.titleHit(state, layer, this.bounds_pGDGameOverDialog) == (0 % Int32)
end


function paint(this::GDGameOverDialog, graphics::jOverloadType(:Graphics), x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        if !this.ready_pGDGameOverDialog || width <= (0 % Int32) || height <= (0 % Int32) || this.bounds_pGDGameOverDialog[(0 % Int32) + 1] <= (0 % Int32) || this.bounds_pGDGameOverDialog[(1 % Int32) + 1] <= (0 % Int32)
            return
        end
        local font = AllBinary.getFont(graphics)
        local color::Int32 = AllBinary.getColor(graphics)
        try
            local center::Int32 = x + jDivide(width, (2 % Int32))
            AllBinary.box(GDSettingsDialog, graphics, x, y, width, height, (0x20213b % Int32))
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_BOLD(Font), Base.max((12 % Int32), jDivide(height, (11 % Int32)))))
            AllBinary.center(GDSettingsDialog, graphics, this.header_pGDGameOverDialog, center, y + jDivide(height, (4 % Int32)))
            AllBinary.setFont(graphics, AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), Base.max((10 % Int32), jDivide(height, (16 % Int32)))))
            AllBinary.center(GDSettingsDialog, graphics, this.scoreLabel_pGDGameOverDialog, center, y + jDivide(height * (2 % Int32), (5 % Int32)))
            AllBinary.center(GDSettingsDialog, graphics, this.challenge_pGDGameOverDialog, center, y + jDivide(height * (3 % Int32), (5 % Int32)))
            local left::Int32 = x + jDivide(this.bounds_pGDGameOverDialog[(2 % Int32) + 1] * width, this.bounds_pGDGameOverDialog[(0 % Int32) + 1])
            local top::Int32 = y + jDivide(this.bounds_pGDGameOverDialog[(3 % Int32) + 1] * height, this.bounds_pGDGameOverDialog[(1 % Int32) + 1])
            local w::Int32 = jDivide(this.bounds_pGDGameOverDialog[(4 % Int32) + 1] * width, this.bounds_pGDGameOverDialog[(0 % Int32) + 1])
            local h::Int32 = jDivide(this.bounds_pGDGameOverDialog[(5 % Int32) + 1] * height, this.bounds_pGDGameOverDialog[(1 % Int32) + 1])
            AllBinary.box(GDSettingsDialog, graphics, left, top, w, h, (0x783ac2 % Int32))
            AllBinary.center(GDSettingsDialog, graphics, this.retry_pGDGameOverDialog, left + jDivide(w, (2 % Int32)), top + jDivide(h, (2 % Int32)))
        finally
            AllBinary.setFont(graphics, font)
            AllBinary.setColor(graphics, color)
        end
        nothing
end

