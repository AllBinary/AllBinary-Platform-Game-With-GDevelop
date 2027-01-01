# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import org.allbinary.game.layer.GDGameLayer

# Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
mutable struct GDObjectSpawner <: JObject
    children_pGDObjectSpawner::Any
    maximum_pGDObjectSpawner::Int32
    offsetX_pGDObjectSpawner::Int32
    offsetY_pGDObjectSpawner::Int32
    last_pGDObjectSpawner::Int64
    full_pGDObjectSpawner::Bool
    unlimited_pGDObjectSpawner::Bool
    capacity::Int32
    period::Float64
    spawned::Bool
    GDObjectSpawner() = new(nothing, Int32(0), Int32(0), Int32(0), Int64(0), false, false, Int32(0), 0.0, false)
end


function initFieldsGDObjectSpawner(this::GDObjectSpawner)
    this.children_pGDObjectSpawner = AllBinary.newArrayList()
    
    
    
    
    
    
    
    
    
    nothing
end

function initGDObjectSpawner(this::GDObjectSpawner)
    initFieldsGDObjectSpawner(this)
end

function newGDObjectSpawner()
    this = GDObjectSpawner()
    initGDObjectSpawner(this)
    this
end


function configure(this::GDObjectSpawner, period, capacity, maximum, offsetX, offsetY, unlimited)
        period = jAs(Float64, period)
        this.period = period
        this.capacity = capacity
        this.maximum_pGDObjectSpawner = maximum
        this.offsetX_pGDObjectSpawner = offsetX
        this.offsetY_pGDObjectSpawner = offsetY
        this.unlimited_pGDObjectSpawner = unlimited
        nothing
end


function capacity(this::GDObjectSpawner)
        return this.capacity
end


function period(this::GDObjectSpawner)
        return this.period
end


function active(this::GDObjectSpawner)
        return AllBinary.size(this.children_pGDObjectSpawner)
end


function spawn(this::GDObjectSpawner, state::jOverloadType(:GDInstructionState), owner::jOverloadType(:GDGameLayer), target::jOverloadType(:GDExtensionObjectList))
        this.spawned = false
        local now::Int64 = AllBinary.sceneTime(state)
        let
            local i::Int32 = AllBinary.size(this.children_pGDObjectSpawner) - (1 % Int32)
            while i >= (0 % Int32)
            local child = AllBinary.get(this.children_pGDObjectSpawner, i)
            if AllBinary.isDestroyed(child) || !AllBinary.contains(target.instances, child)
                AllBinary.remove(this.children_pGDObjectSpawner, i)
            end
                i -= Int32(1)
            end
        end
        if this.maximum_pGDObjectSpawner > (0 % Int32) && AllBinary.size(this.children_pGDObjectSpawner) >= this.maximum_pGDObjectSpawner
            this.full_pGDObjectSpawner = true
            return
        end
        if this.full_pGDObjectSpawner || now < this.last_pGDObjectSpawner
            this.last_pGDObjectSpawner = now
            this.full_pGDObjectSpawner = false
        end
        if (!this.unlimited_pGDObjectSpawner && this.capacity <= (0 % Int32)) || Float64(now - this.last_pGDObjectSpawner) <= 1000.0 * this.period
            return
        end
        child = AllBinary.create(target, state, jAdd(AllBinary.BoundingBoxCenterX(owner.gdObject), this.offsetX_pGDObjectSpawner), jAdd(AllBinary.BoundingBoxCenterY(owner.gdObject), this.offsetY_pGDObjectSpawner), owner.gdObject.gdLayerName)
        AllBinary.add(child.linkedGDGameLayerList, owner)
        AllBinary.add(owner.linkedGDGameLayerList, child)
        AllBinary.add(this.children_pGDObjectSpawner, child)
        if !this.unlimited_pGDObjectSpawner
            this.capacity -= Int32(1)
        end
        this.last_pGDObjectSpawner = now
        this.spawned = true
        nothing
end

