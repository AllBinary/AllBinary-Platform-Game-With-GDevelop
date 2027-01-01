# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.graphics.color.BasicColor

# One running flash per behavior and object, advanced in layer time. 
mutable struct GDFlash <: JObject
    kind_pGDFlash::Any
    halfPeriod_pGDFlash::Float64
    elapsed_pGDFlash::Int64
    duration_pGDFlash::Int64
    running_pGDFlash::Bool
    original_pGDFlash::Bool
    opacity_pGDFlash::Float32
    target_pGDFlash::Float64
    color_pGDFlash::Any
    tint_pGDFlash::Any
    effect_pGDFlash::Any
    GDFlash() = new(nothing, 0.0, Int64(0), Int64(0), false, false, 0.0f0, 0.0, nothing, nothing, nothing)
end


function initFieldsGDFlash(this::GDFlash)
    
    
    
    
    
    
    
    
    
    
    this.effect_pGDFlash = ""
    nothing
end


function initGDFlash(this::GDFlash, kind, period)
        period = jAs(Float64, period)
        initFieldsGDFlash(this)
        this.kind_pGDFlash = kind
        this.halfPeriod_pGDFlash = period
        nothing
end

function newGDFlash(kind, period)
    initializeJavaClass(GDFlash)
    this = GDFlash()
    initGDFlash(this, kind, period)
    this
end


function running(this::GDFlash)
        return this.running_pGDFlash
end


function period(this::GDFlash)
        return this.halfPeriod_pGDFlash
end


function period(this::GDFlash, seconds)
        seconds = jAs(Float64, seconds)
        this.halfPeriod_pGDFlash = Base.max(0.001, seconds)
        nothing
end


function start(this::GDFlash, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), seconds, tint::jOverloadType(:BasicColor), target, effect)
        seconds = jAs(Float64, seconds)
        target = jAs(Float64, target)
        if this.running_pGDFlash && !(this.effect_pGDFlash == effect)
            AllBinary.stop(this, layer, state)
        end
        if !this.running_pGDFlash
            this.color_pGDFlash = layer.gdObject.basicColor
            this.opacity_pGDFlash = jField(layer.gdObject, Val(:opacity_pGDFlash), Val(:opacity))[]
            this.original_pGDFlash = ((this.kind_pGDFlash == "FlashEffect") ? (AllBinary.getOrDefault(AllBinary.effects(state, layer), effect, "false") == "true") : AllBinary.isVisible(layer))
            this.running_pGDFlash = true
            this.elapsed_pGDFlash = Int64(0)
        end
        this.tint_pGDFlash = tint
        this.effect_pGDFlash = effect
        this.target_pGDFlash = Base.max((0 % Int32), Base.min((255 % Int32), target))
        this.duration_pGDFlash = (seconds > 0.0 ? jAdd(this.elapsed_pGDFlash, Base.max((1 % Int64), jMath_round(seconds * 1000.0))) : (0 % Int32))
        AllBinary.step(this, layer, state, (0 % Int32))
        nothing
end


function stop(this::GDFlash, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState))
        if this.running_pGDFlash
            this.running_pGDFlash = false
            AllBinary.apply(this, layer, state, false, (0 % Int32))
        end
        nothing
end


function step(this::GDFlash, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), delta)
        delta = jAs(Int64, delta)
        if !this.running_pGDFlash
            return
        end
        this.elapsed_pGDFlash += delta
        if this.duration_pGDFlash > Int64(0) && this.elapsed_pGDFlash >= this.duration_pGDFlash
            AllBinary.stop(this, layer, state)
            return
        end
        local phase::Float64 = jDivide(this.elapsed_pGDFlash, Base.max(1.0, 1000.0 * this.halfPeriod_pGDFlash)) % (2 % Int32)
        local t::Float64 = (phase <= 1.0 ? phase : 2.0 - phase)
        local ease::Float64 = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t))
        AllBinary.apply(this, layer, state, phase < 1.0, ease)
        nothing
end


function apply(this::GDFlash, layer::jOverloadType(:GDGameLayer), state::jOverloadType(:GDInstructionState), on, ease)
        ease = jAs(Float64, ease)
        let selector = this.kind_pGDFlash
            if selector == "Flash"
                AllBinary.setVisible(layer, on != this.original_pGDFlash)
                nothing
            elseif selector == "FlashColor"
                layer.gdObject.basicColor = (on ? this.tint_pGDFlash : this.color_pGDFlash)
                AllBinary.setBasicColor(layer, layer.gdObject.basicColor)
                nothing
            elseif selector == "FlashOpacity"
                jField(layer.gdObject, Val(:opacity_pGDFlash), Val(:opacity))[] = Float32((Float64(this.opacity_pGDFlash) + (this.target_pGDFlash - Float64(this.opacity_pGDFlash)) * ease))
                AllBinary.updateGDObject(layer, (0 % Int32))
                nothing
            elseif selector == "FlashEffect"
                AllBinary.put(AllBinary.effects(state, layer), this.effect_pGDFlash, jstr(on != this.original_pGDFlash))
                nothing
            end
        end
        nothing
end

