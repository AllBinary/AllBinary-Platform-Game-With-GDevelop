# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashSet
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Tracks the drag preview independently of the committed selection. 
mutable struct GDRtsSelection <: JObject
    selected_pGDRtsSelection::Any
    preview_pGDRtsSelection::Any
    startX_pGDRtsSelection::Int32
    startY_pGDRtsSelection::Int32
    dragging_pGDRtsSelection::Bool
    additive_pGDRtsSelection::Bool
    subtractive_pGDRtsSelection::Bool
    GDRtsSelection() = new(nothing, nothing, Int32(0), Int32(0), false, false, false)
end


function initFieldsGDRtsSelection(this::GDRtsSelection)
    this.selected_pGDRtsSelection = AllBinary.newHashSet()
    this.preview_pGDRtsSelection = AllBinary.newHashSet()
    
    
    
    
    
    nothing
end

function initGDRtsSelection(this::GDRtsSelection)
    initFieldsGDRtsSelection(this)
end

function newGDRtsSelection()
    this = GDRtsSelection()
    initGDRtsSelection(this)
    this
end


function reset(this::GDRtsSelection)
        AllBinary.clear(this.selected_pGDRtsSelection)
        AllBinary.clear(this.preview_pGDRtsSelection)
        this.dragging_pGDRtsSelection = false
        nothing
end


function contains(this::GDRtsSelection, unit::jOverloadType(:GDGameLayer), pending)
        return AllBinary.contains(((pending ? this.preview_pGDRtsSelection : this.selected_pGDRtsSelection)), unit)
end


function update(this::GDRtsSelection, state::jOverloadType(:GDInstructionState), units::jOverloadType(:ArrayList), painter::jOverloadType(:GDGameLayer), x, y, button, add, subtract, color)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        color = jAs(Int32, color)
        AllBinary.beginFrame(AllBinary.control(painter))
        local pressed::Bool = AllBinary.pointerDown(state, button)
        if pressed && !this.dragging_pGDRtsSelection
            this.dragging_pGDRtsSelection = true
            this.startX_pGDRtsSelection = x
            this.startY_pGDRtsSelection = y
            this.additive_pGDRtsSelection = AllBinary.held(state, add)
            this.subtractive_pGDRtsSelection = AllBinary.held(state, subtract)
            if !this.additive_pGDRtsSelection && !this.subtractive_pGDRtsSelection
                AllBinary.clear(this.selected_pGDRtsSelection)
            end
        end
        if !this.dragging_pGDRtsSelection
            return
        end
        local left::Int32 = Base.min(this.startX_pGDRtsSelection, x)
        local right::Int32 = Base.max(this.startX_pGDRtsSelection, x)
        local top::Int32 = Base.min(this.startY_pGDRtsSelection, y)
        local bottom::Int32 = Base.max(this.startY_pGDRtsSelection, y)
        local box::Bool = left != right && top != bottom
        if pressed && box
            AllBinary.rectangle(AllBinary.control(painter), left, top, right, bottom, color)
        end
        AllBinary.clear(this.preview_pGDRtsSelection)
        for unit in jIterable(units)
            if AllBinary.isDestroyed(unit)
                AllBinary.remove(this.selected_pGDRtsSelection, unit)
                continue
            end
            local anyType = unit.gdObject
            local centerX::Int32 = jSub(AllBinary.CenterX(anyType), AllBinary.spriteOriginX(unit))
            local centerY::Int32 = jSub(AllBinary.CenterY(anyType), AllBinary.spriteOriginY(unit))
            local contains::Bool = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : AllBinary.pathContains(unit, x, y))
            if contains
                AllBinary.add(this.preview_pGDRtsSelection, unit)
            end
        end
        if !pressed
            if this.subtractive_pGDRtsSelection
                AllBinary.removeAll(this.selected_pGDRtsSelection, this.preview_pGDRtsSelection)
            else
                AllBinary.addAll(this.selected_pGDRtsSelection, this.preview_pGDRtsSelection)
            end
            AllBinary.clear(this.preview_pGDRtsSelection)
            this.dragging_pGDRtsSelection = false
        end
        nothing
end

