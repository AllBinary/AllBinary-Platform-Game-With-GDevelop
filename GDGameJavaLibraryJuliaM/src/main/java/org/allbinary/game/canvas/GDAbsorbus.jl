# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Native implementation of the supplied Absorbus event functions. 
mutable struct GDAbsorbus <: JObject
    GDAbsorbus() = new()
end

const GDAbsorbus_REFERENCE_DIAMETERValue = Ref{Float32}(0.0f0)
const GDAbsorbus_REFERENCE_DIAMETERSet = Ref(false)
function staticGet_REFERENCE_DIAMETER(::Type{GDAbsorbus})
    if !GDAbsorbus_REFERENCE_DIAMETERSet[]
        GDAbsorbus_REFERENCE_DIAMETERSet[] = true
        GDAbsorbus_REFERENCE_DIAMETERValue[] = 124.0f0
    end
    GDAbsorbus_REFERENCE_DIAMETERValue[]
end
function staticSet_REFERENCE_DIAMETER(::Type{GDAbsorbus}, value)
    GDAbsorbus_REFERENCE_DIAMETERSet[] = true
    GDAbsorbus_REFERENCE_DIAMETERValue[] = value
end

function initFieldsGDAbsorbus(this::GDAbsorbus)
    nothing
end


function initGDAbsorbus(this::GDAbsorbus)
        initFieldsGDAbsorbus(this)
        nothing
        nothing
end

function newGDAbsorbus()
    initializeJavaClass(GDAbsorbus)
    this = GDAbsorbus()
    initGDAbsorbus(this)
    this
end


function selected(::Type{GDAbsorbus}, candidates::jOverloadType(:ArrayList), picked, slot, newest)
        if slot >= (0 % Int32) && slot < jArrayLength(picked) && AllBinary.contains(candidates, picked[slot + 1])
            return picked[slot + 1]
        end
        for candidate in jIterable(picked)
            if candidate !== nothing && AllBinary.contains(candidates, candidate)
                return candidate
            end
        end
        return AllBinary.get(candidates, (newest ? AllBinary.size(candidates) - (1 % Int32) : (0 % Int32)))
end


function execute(::Type{GDAbsorbus}, data::jOverloadType(:GDInstruction), action, picked, sourceSlot, targetSlot)
        sourceSlot = jAs(Int32, sourceSlot)
        targetSlot = jAs(Int32, targetSlot)
        local place::Bool = (action == "Absorbus::PlaceImage")
        local remove::Bool = (action == "Absorbus::RemoveWithImage")
        local sources = AllBinary.newArrayList()
        local targets = AllBinary.newArrayList()
        AllBinary.collect(data, AllBinary.p(data, (1 % Int32)), sources)
        AllBinary.collect(data, AllBinary.p(data, (place || remove ? (2 % Int32) : (3 % Int32))), targets)
        if AllBinary.isEmpty(sources) || AllBinary.isEmpty(targets)
            return false
        end
        local first = AllBinary.selected(GDAbsorbus, sources, picked, sourceSlot, place)
        if AllBinary.isDestroyed(first)
            return false
        end
        if remove
            local attached::Bool = false
            for image in jIterable(targets)
                if !AllBinary.isDestroyed(image) && AllBinary.attached(data.state, image, first)
                    AllBinary.setDestroyed(image, true)
                    attached = true
                end
            end
            if attached
                AllBinary.setDestroyed(first, true)
            end
            return attached
        end
        local second = AllBinary.selected(GDAbsorbus, targets, picked, targetSlot, place)
        if second === first || AllBinary.isDestroyed(second)
            return false
        end
        if place
            local scale::Float32 = jDivide(first.gdObject.width, staticGet_REFERENCE_DIAMETER(GDAbsorbus))
            second.gdObject.scaleX = scale
            second.gdObject.scaleY = scale
            AllBinary.setScalable(second)
            AllBinary.center(GDAbsorbus, second, AllBinary.CenterX(first.gdObject), AllBinary.CenterY(first.gdObject))
            return true
        end
        local physics = AllBinary.physics(data.state)
        if !AllBinary.ready(physics)
            return false
        end
        local dx::Float64 = jSub(AllBinary.CenterX(second.gdObject), AllBinary.CenterX(first.gdObject))
        local dy::Float64 = jSub(AllBinary.CenterY(second.gdObject), AllBinary.CenterY(first.gdObject))
        local vx::Float64 = AllBinary.velocity(physics, first, true)
        local vy::Float64 = AllBinary.velocity(physics, first, false)
        local otherX::Float64 = AllBinary.velocity(physics, second, true)
        local otherY::Float64 = AllBinary.velocity(physics, second, false)
        if (action == "Absorbus::AreGoingNearer")
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        end
        local diameter::Float64 = first.gdObject.width
        local other::Float64 = second.gdObject.width
        local reduced::Float64 = Base.max((0 % Int32), 2.0 * jMath_hypot(dx, dy) - diameter)
        if reduced >= other || diameter <= 0.0
            return false
        end
        local original::Float64 = diameter * diameter
        local transferred::Float64 = other * other - reduced * reduced
        local total::Float64 = original + transferred
        AllBinary.resize(GDAbsorbus, physics, first, jNarrow(Int32, jMath_round(jMath_sqrt(total))))
        AllBinary.resize(GDAbsorbus, physics, second, jNarrow(Int32, jMath_round(reduced)))
        AllBinary.velocity(physics, first, jDivide((vx * original + otherX * transferred), total), jDivide((vy * original + otherY * transferred), total))
        return true
end


function center(::Type{GDAbsorbus}, layer::jOverloadType(:GDGameLayer), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        AllBinary.setPosition(layer, jSub(jAdd(AllBinary.getXP(layer), x), AllBinary.CenterX(layer.gdObject)), jSub(jAdd(AllBinary.getYP(layer), y), AllBinary.CenterY(layer.gdObject)), AllBinary.getZP(layer))
        AllBinary.updateGDObject(layer, (0 % Int32))
        nothing
end


function resize(::Type{GDAbsorbus}, physics::jOverloadType(:GDPhysicsWorld), layer::jOverloadType(:GDGameLayer), size)
        size = jAs(Int32, size)
        local anyType = layer.gdObject
        local x::Int32 = AllBinary.CenterX(anyType)
        local y::Int32 = AllBinary.CenterY(anyType)
        anyType.scaleX = jCompound(jMul, anyType.scaleX, jDivide(Float32(size), Base.max((1 % Int32), anyType.width)))
        anyType.scaleY = jCompound(jMul, anyType.scaleY, jDivide(Float32(size), Base.max((1 % Int32), anyType.height)))
        AllBinary.updateSize(anyType, size, size)
        AllBinary.updateSize(layer)
        AllBinary.setScalable(layer)
        AllBinary.center(GDAbsorbus, layer, x, y)
        AllBinary.resizeCircle(physics, layer, size)
        nothing
end

