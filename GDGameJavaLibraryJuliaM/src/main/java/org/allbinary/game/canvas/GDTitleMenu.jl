# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.GDGameLayer

# Selection and hit areas for a sprite-backed GDevelop title menu. 
mutable struct GDTitleMenu <: JObject
    horizontal_pGDTitleMenu::Bool
    keyboard_pGDTitleMenu::Bool
    names_pGDTitleMenu::Any
    disabled_pGDTitleMenu::Any
    bounds_pGDTitleMenu::Any
    selected_pGDTitleMenu::Int32
    clicked_pGDTitleMenu::Any
    lastFrame_pGDTitleMenu::Int64
    focused_pGDTitleMenu::Bool
    initialized_pGDTitleMenu::Bool
    initialVisibility_pGDTitleMenu::Bool
    GDTitleMenu() = new(false, false, nothing, nothing, nothing, Int32(0), nothing, Int64(0), false, false, false)
end

const GDTitleMenu_EMPTYValue = Ref{Any}(nothing)
const GDTitleMenu_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDTitleMenu})
    initializeJavaClass(GDTitleMenu)
    if !GDTitleMenu_EMPTYSet[]
        GDTitleMenu_EMPTYSet[] = true
        GDTitleMenu_EMPTYValue[] = AllBinary.newGDTitleMenu(false, false, jNewArray(Any, (0 % Int32), nothing), jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    GDTitleMenu_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDTitleMenu}, value)
    initializeJavaClass(GDTitleMenu)
    GDTitleMenu_EMPTYSet[] = true
    GDTitleMenu_EMPTYValue[] = value
end
const GDTitleMenu_javaInit = JClassInit()
function initializeJavaClass(::Type{GDTitleMenu})
    GDTitleMenu_javaInit.state[] == 2 && return nothing
    jInitialize!(GDTitleMenu_javaInit, GDTitleMenu) do
        GDTitleMenu_EMPTYValue[] = nothing
        GDTitleMenu_EMPTYSet[] = true
        GDTitleMenu_EMPTYValue[] = AllBinary.newGDTitleMenu(false, false, jNewArray(Any, (0 % Int32), nothing), jNewArray(Int32, (0 % Int32), Int32(0)))
    end
    nothing
end


function initFieldsGDTitleMenu(this::GDTitleMenu)
    
    
    
    
    
    
    this.clicked_pGDTitleMenu = ""
    this.lastFrame_pGDTitleMenu = jNarrow(Int64, -(1 % Int32))
    
    
    
    nothing
end


function initGDTitleMenu(this::GDTitleMenu, horizontal, keyboard, names, bounds)
        initFieldsGDTitleMenu(this)
        this.horizontal_pGDTitleMenu = horizontal
        this.keyboard_pGDTitleMenu = keyboard
        this.names_pGDTitleMenu = names
        this.disabled_pGDTitleMenu = jNewArray(Bool, jArrayLength(names), false)
        this.bounds_pGDTitleMenu = bounds
        nothing
end

function newGDTitleMenu(horizontal, keyboard, names, bounds)
    initializeJavaClass(GDTitleMenu)
    this = GDTitleMenu()
    initGDTitleMenu(this, horizontal, keyboard, names, bounds)
    this
end


function clicked(this::GDTitleMenu)
        return this.clicked_pGDTitleMenu
end


function move(this::GDTitleMenu, step)
        step = jAs(Int32, step)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.names_pGDTitleMenu)
            this.selected_pGDTitleMenu = (this.selected_pGDTitleMenu + step + jArrayLength(this.names_pGDTitleMenu)) % jArrayLength(this.names_pGDTitleMenu)
            if !this.disabled_pGDTitleMenu[this.selected_pGDTitleMenu + 1]
                break
            end
                i += Int32(1)
            end
        end
        nothing
end


function enable(this::GDTitleMenu, name, enabled)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.names_pGDTitleMenu)
            if AllBinary.equals(this.names_pGDTitleMenu[i + 1], name)
                this.disabled_pGDTitleMenu[i + 1] = !enabled
                if !enabled && this.selected_pGDTitleMenu == i
                    AllBinary.move(this, (1 % Int32))
                end
            end
                i += Int32(1)
            end
        end
        nothing
end


function show(this::GDTitleMenu, layer::jOverloadType(:GDGameLayer), visible)
        if !this.initialized_pGDTitleMenu
            this.initialVisibility_pGDTitleMenu = visible
            this.initialized_pGDTitleMenu = true
        end
        AllBinary.setVisible(layer, visible)
        this.clicked_pGDTitleMenu = ""
        this.focused_pGDTitleMenu = false
        this.selected_pGDTitleMenu = (0 % Int32)
        if jArrayLength(this.disabled_pGDTitleMenu) > (0 % Int32) && this.disabled_pGDTitleMenu[(0 % Int32) + 1]
            AllBinary.move(this, (1 % Int32))
        end
        nothing
end


function reset(this::GDTitleMenu, layer::jOverloadType(:GDGameLayer))
        this.lastFrame_pGDTitleMenu = jNarrow(Int64, -(1 % Int32))
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.disabled_pGDTitleMenu)
            this.disabled_pGDTitleMenu[i + 1] = false
                i += Int32(1)
            end
        end
        AllBinary.show(this, layer, this.initialVisibility_pGDTitleMenu)
        nothing
end


function input(this::GDTitleMenu, state::jOverloadType(:GDInstructionState), layer::jOverloadType(:GDGameLayer))
        if !AllBinary.isVisible(layer) || jArrayLength(this.names_pGDTitleMenu) == (0 % Int32)
            return false
        end
        if this.lastFrame_pGDTitleMenu == AllBinary.frameIndex(state)
            return !Base.isempty(this.clicked_pGDTitleMenu)
        end
        this.lastFrame_pGDTitleMenu = AllBinary.frameIndex(state)
        this.clicked_pGDTitleMenu = ""
        local hit::Int32 = AllBinary.titleHit(state, layer, this.bounds_pGDTitleMenu)
        if hit >= (0 % Int32) && !this.disabled_pGDTitleMenu[hit + 1]
            this.selected_pGDTitleMenu = hit
            this.focused_pGDTitleMenu = true
            this.clicked_pGDTitleMenu = this.names_pGDTitleMenu[hit + 1]
        elseif this.keyboard_pGDTitleMenu
            local next::Bool = AllBinary.justPressed(state, (this.horizontal_pGDTitleMenu ? "Right" : "Down")) || AllBinary.justPressed(state, (this.horizontal_pGDTitleMenu ? "d" : "s"))
            local previous::Bool = AllBinary.justPressed(state, (this.horizontal_pGDTitleMenu ? "Left" : "Up")) || AllBinary.justPressed(state, (this.horizontal_pGDTitleMenu ? "a" : "w"))
            if next || previous
                AllBinary.move(this, (next ? (1 % Int32) : -(1 % Int32)))
                this.focused_pGDTitleMenu = true
            end
            if !this.disabled_pGDTitleMenu[this.selected_pGDTitleMenu + 1] && (AllBinary.justPressed(state, "Return") || AllBinary.justPressed(state, "Space"))
                this.clicked_pGDTitleMenu = this.names_pGDTitleMenu[this.selected_pGDTitleMenu + 1]
            end
        end
        return !Base.isempty(this.clicked_pGDTitleMenu)
end


function paint(this::GDTitleMenu, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.names_pGDTitleMenu)
            local index::Int32 = (2 % Int32) + (4 % Int32) * i
            local left::Int32 = x + this.bounds_pGDTitleMenu[index + 1]
            local top::Int32 = y + this.bounds_pGDTitleMenu[index + (1 % Int32) + 1]
            local width::Int32 = this.bounds_pGDTitleMenu[index + (2 % Int32) + 1]
            local height::Int32 = this.bounds_pGDTitleMenu[index + (3 % Int32) + 1]
            if this.disabled_pGDTitleMenu[i + 1]
                AllBinary.setColor(graphics, (0x393939 % Int32))
                let
                    local row::Int32 = (0 % Int32)
                    while row < height
                    AllBinary.fillRect(graphics, left, top + row, width, (1 % Int32))
                        row += (3 % Int32)
                    end
                end
            elseif this.focused_pGDTitleMenu && i == this.selected_pGDTitleMenu
                AllBinary.setColor(graphics, (0xffffff % Int32))
                AllBinary.drawRect(graphics, left - (2 % Int32), top - (2 % Int32), width + (3 % Int32), height + (3 % Int32))
            end
                i += Int32(1)
            end
        end
        nothing
end

