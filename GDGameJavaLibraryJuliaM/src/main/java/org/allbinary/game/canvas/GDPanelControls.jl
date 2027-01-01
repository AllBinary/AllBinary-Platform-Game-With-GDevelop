# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.util.BasicArrayList

# Translate panel slider limits and steps to the native 0..100 thumb position. 
mutable struct GDPanelControls <: JObject
    values_pGDPanelControls::Any
    pending_pGDPanelControls::Any
    GDPanelControls() = new(nothing, nothing)
end


function initFieldsGDPanelControls(this::GDPanelControls)
    this.values_pGDPanelControls = AllBinary.newWeakHashMap()
    this.pending_pGDPanelControls = AllBinary.newWeakHashMap()
    nothing
end

function initGDPanelControls(this::GDPanelControls)
    initFieldsGDPanelControls(this)
end

function newGDPanelControls()
    this = GDPanelControls()
    initGDPanelControls(this)
    this
end


function update(this::GDPanelControls, state::jOverloadType(:GDInstructionState), sliders::jOverloadType(:BasicArrayList), min, max, step, initial)
        min = jAs(Float64, min)
        max = jAs(Float64, max)
        step = jAs(Float64, step)
        initial = jAs(Float64, initial)
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(sliders)
            local slider = (AllBinary.get(sliders, i))
            if !AllBinary.containsKey(this.values_pGDPanelControls, slider)
                local range = AllBinary.newRange(min, max, step)
                AllBinary.put(this.values_pGDPanelControls, slider, range)
                AllBinary.assign(range, slider, (AllBinary.containsKey(this.pending_pGDPanelControls, slider) ? AllBinary.remove(this.pending_pGDPanelControls, slider) : initial))
            end
            range = AllBinary.get(this.values_pGDPanelControls, slider)
            if !AllBinary.enabled(state, slider, "PanelSpriteSlider")
                if AllBinary.Value(slider) != range.percent
                    AllBinary.setValue(slider, range.percent)
                end
                @goto jNext1
            end
            if AllBinary.pressing(state, slider)
                local x::Int32 = AllBinary.pressingX(state, slider)
                local width::Int32 = Base.max((1 % Int32), jSub(AllBinary.getX2(slider), AllBinary.getXP(slider)))
                AllBinary.assign(range, slider, jAdd(min, jDivide(jMul((max - min), (jSub(x, AllBinary.getXP(slider)))), width)))
            elseif AllBinary.Value(slider) != range.percent
                AllBinary.assign(range, slider, jAdd(min, jDivide(jMul((max - min), AllBinary.Value(slider)), 100.0)))
            end
                @label jNext1
                i += Int32(1)
            end
        end
        nothing
end


function set(this::GDPanelControls, layer::jOverloadType(:GDGameLayer), value)
        value = jAs(Float64, value)
        if AllBinary.containsKey(this.values_pGDPanelControls, layer)
            AllBinary.assign(AllBinary.get(this.values_pGDPanelControls, layer), layer, value)
        else
            AllBinary.put(this.pending_pGDPanelControls, layer, value)
        end
        nothing
end


function get(this::GDPanelControls, layer::jOverloadType(:GDGameLayer))
        return jAs(Float64, (AllBinary.containsKey(this.values_pGDPanelControls, layer) ? AllBinary.get(this.values_pGDPanelControls, layer).value : AllBinary.Value(layer)))
end


function reset(this::GDPanelControls)
        AllBinary.clear(this.values_pGDPanelControls)
        AllBinary.clear(this.pending_pGDPanelControls)
        nothing
end

mutable struct Range <: JObject
    min::Float64
    max::Float64
    step::Float64
    value::Float64
    percent::Int32
    Range() = new(0.0, 0.0, 0.0, 0.0, Int32(0))
end


function initFieldsRange(this::Range)
        
        
        
        
        
    nothing
end
    

function initRange(this::Range, min, max, step)
        min = jAs(Float64, min)
        max = jAs(Float64, max)
        step = jAs(Float64, step)
        initFieldsRange(this)
            this.min = min
            this.max = max
            this.step = step
        nothing
end

function newRange(min, max, step)
    initializeJavaClass(Range)
    this = Range()
    initRange(this, min, max, step)
    this
end
    

function assign(this::Range, layer::jOverloadType(:GDGameLayer), input)
        input = jAs(Float64, input)
            local normalized::Float64 = (this.step > 0.0 ? jAdd(this.min, jMul(jMath_round(jDivide((input - this.min), this.step)), this.step)) : input)
            this.value = Base.max(this.min, Base.min(this.max, normalized))
            this.percent = (this.max > this.min ? jNarrow(Int32, jMath_round(jDivide((this.value - this.min) * 100.0, (this.max - this.min)))) : (0 % Int32))
            AllBinary.setValue(layer, this.percent)
        nothing
end

