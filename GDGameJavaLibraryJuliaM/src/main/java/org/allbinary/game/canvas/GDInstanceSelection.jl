# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.IdentityHashMap
# java-import java.util.Random
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Picks are scoped by the generated condition/action IDs, including parent event picks. 
mutable struct GDInstanceSelection <: JObject
    members_pGDInstanceSelection::Any
    GDInstanceSelection() = new(nothing)
end


function initFieldsGDInstanceSelection(this::GDInstanceSelection)
    this.members_pGDInstanceSelection = AllBinary.newIdentityHashMap()
    nothing
end

function initGDInstanceSelection(this::GDInstanceSelection)
    initFieldsGDInstanceSelection(this)
end

function newGDInstanceSelection()
    this = GDInstanceSelection()
    initGDInstanceSelection(this)
    this
end


function reset(this::GDInstanceSelection)
        AllBinary.clear(this.members_pGDInstanceSelection)
        nothing
end


function include_(this::GDInstanceSelection, layer::jOverloadType(:GDGameLayer))
        AllBinary.put(this.members_pGDInstanceSelection, layer, true)
        nothing
end


function includes(this::GDInstanceSelection, layer::jOverloadType(:GDGameLayer))
        return AllBinary.equals(true, AllBinary.get(this.members_pGDInstanceSelection, layer))
end


function consider(this::GDInstanceSelection, layer::jOverloadType(:GDGameLayer))
        if !AllBinary.containsKey(this.members_pGDInstanceSelection, layer)
            AllBinary.put(this.members_pGDInstanceSelection, layer, false)
        end
        nothing
end


function restrict(this::GDInstanceSelection, layers::jOverloadType(:ArrayList))
        let
            local i::Int32 = AllBinary.size(layers) - (1 % Int32)
            while i >= (0 % Int32)
            local layer = AllBinary.get(layers, i)
            if AllBinary.equals(false, AllBinary.get(this.members_pGDInstanceSelection, layer))
                AllBinary.remove(layers, i)
            end
                i -= Int32(1)
            end
        end
        nothing
end


function choose(this::GDInstanceSelection, layers::jOverloadType(:ArrayList), random::jOverloadType(:Random))
        local live::Int32 = (0 % Int32)
        for layer in jIterable(layers)
            AllBinary.consider(this, layer)
            if !AllBinary.isDestroyed(layer)
                live += Int32(1)
            end
        end
        if live == (0 % Int32)
            return false
        end
        local index::Int32 = AllBinary.nextInt(random, live)
        for layer in jIterable(layers)
            if !AllBinary.isDestroyed(layer) && (let old = index; index -= Int32(1); old end) == (0 % Int32)
                AllBinary.include_(this, layer)
                return true
            end
        end
        return false
end


function facing(this::GDInstanceSelection, subjects::jOverloadType(:ArrayList), targets::jOverloadType(:ArrayList), tolerance, inverted)
        tolerance = jAs(Float64, tolerance)
        local matched::Bool = false
        if !inverted
            for layer in jIterable(targets)
                AllBinary.consider(this, layer)
            end
        end
        for first in jIterable(subjects)
            AllBinary.consider(this, first)
            if AllBinary.isDestroyed(first)
                continue
            end
            local subject = first.gdObject
            local x::Float64 = jAdd(AllBinary.X(subject), jMul(subject.width, 0.5))
            local y::Float64 = jAdd(AllBinary.Y(subject), jMul(subject.height, 0.5))
            local any::Bool = false
            for second in jIterable(targets)
                if first === second || AllBinary.isDestroyed(second)
                    continue
                end
                local target = second.gdObject
                local dx::Float64 = jSub(jAdd(AllBinary.X(target), jMul(target.width, 0.5)), x)
                local dy::Float64 = jSub(jAdd(AllBinary.Y(target), jMul(target.height, 0.5)), y)
                local angle::Float64 = jMath_toDegrees(jMath_atan2(dy, dx))
                local delta::Float64 = jMath_IEEEremainder(jSub(AllBinary.Angle(subject), angle), 360.0)
                if Base.abs(delta) <= tolerance * 0.5
                    any = true
                    if !inverted
                        AllBinary.include_(this, second)
                    end
                end
            end
            if any != inverted
                AllBinary.include_(this, first)
                matched = true
            end
        end
        return matched
end

