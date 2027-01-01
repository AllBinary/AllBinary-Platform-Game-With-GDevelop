# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Per-emitter history in update frames, independent of render frequency. 
mutable struct GDShadowClones <: JObject
    owner_pGDShadowClones::Any
    clones_pGDShadowClones::Any
    history_pGDShadowClones::Any
    head_pGDShadowClones::Int32
    GDShadowClones() = new(nothing, nothing, nothing, Int32(0))
end


function initFieldsGDShadowClones(this::GDShadowClones)
    
    this.clones_pGDShadowClones = AllBinary.newArrayList()
    this.history_pGDShadowClones = AllBinary.newArrayList()
    
    nothing
end


function initGDShadowClones(this::GDShadowClones, owner::jOverloadType(:GDGameLayer))
        initFieldsGDShadowClones(this)
        this.owner_pGDShadowClones = owner
        nothing
end

function newGDShadowClones(owner::jOverloadType(:GDGameLayer))
    initializeJavaClass(GDShadowClones)
    this = GDShadowClones()
    initGDShadowClones(this, owner)
    this
end


function trim(this::GDShadowClones, count)
        while AllBinary.size(this.clones_pGDShadowClones) > count
            local clone = AllBinary.remove(this.clones_pGDShadowClones, AllBinary.size(this.clones_pGDShadowClones) - (1 % Int32))
            AllBinary.remove(this.owner_pGDShadowClones.linkedGDGameLayerList, clone)
            AllBinary.remove(clone.linkedGDGameLayerList, this.owner_pGDShadowClones)
            if !AllBinary.isDestroyed(clone)
                AllBinary.setDestroyed(clone, true)
            end
        end
        nothing
end


function expired(this::GDShadowClones)
        if !AllBinary.isDestroyed(this.owner_pGDShadowClones)
            return false
        end
        AllBinary.trim(this, (0 % Int32))
        return true
end


function scale(::Type{GDShadowClones}, value, end_, ratio, copyScale, copyFlip)
        value = jAs(Float32, value)
        end_ = jAs(Float64, end_)
        ratio = jAs(Float64, ratio)
        local magnitude::Float64 = (end_ != 1.0 ? jAdd(jMul(Base.abs(value), (1.0 - ratio)), end_ * ratio) : (copyScale ? Base.abs(value) : (1 % Int32)))
        return Float32(((copyFlip && value < 0.0f0 ? -magnitude : magnitude)))
end


function animate(this::GDShadowClones, state::jOverloadType(:GDInstructionState), factory::jOverloadType(:GDExtensionObjectList), count, gap, start, end_, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical)
        count = jAs(Int32, count)
        gap = jAs(Int32, gap)
        start = jAs(Float64, start)
        end_ = jAs(Float64, end_)
        targetScale = jAs(Float64, targetScale)
        if count < (0 % Int32) || gap < (0 % Int32) || jMul(jNarrow(Int64, count), Base.max(gap, (1 % Int32))) >= staticGet_MAX_VALUE(Integer)
            throw(jNewException("IllegalArgumentException", "Invalid shadow history size"))
        end
        local source = this.owner_pGDShadowClones.gdObject
        local size::Int32 = count * gap + (1 % Int32)
        if AllBinary.size(this.history_pGDShadowClones) != size
            AllBinary.clear(this.history_pGDShadowClones)
            this.head_pGDShadowClones = (0 % Int32)
            let
                local i::Int32 = (0 % Int32)
                while i < size
                local initial = AllBinary.newPose()
                AllBinary.read(initial, this.owner_pGDShadowClones)
                AllBinary.add(this.history_pGDShadowClones, initial)
                    i += Int32(1)
                end
            end
        end
        AllBinary.read(AllBinary.get(this.history_pGDShadowClones, this.head_pGDShadowClones), this.owner_pGDShadowClones)
        AllBinary.trim(this, count)
        local lastOpacity::Float64 = Base.max(end_, jDivide((start - end_), Float64((count + (1 % Int32)))))
        local lastScale::Float64 = Base.max(targetScale, jDivide(1.0, Float64((count + (1 % Int32)))))
        let
            i = (0 % Int32)
            while i < count
            local pose = AllBinary.get(this.history_pGDShadowClones, (this.head_pGDShadowClones + size - (i + (1 % Int32)) * gap) % size)
            if AllBinary.size(this.clones_pGDShadowClones) == i || AllBinary.isDestroyed(AllBinary.get(this.clones_pGDShadowClones, i))
                local next = AllBinary.create(factory, state, pose.x_pPose, pose.y_pPose, source.gdLayerName)
                if AllBinary.size(this.clones_pGDShadowClones) == i
                    AllBinary.add(this.clones_pGDShadowClones, next)
                else
                    AllBinary.remove(this.owner_pGDShadowClones.linkedGDGameLayerList, AllBinary.set(this.clones_pGDShadowClones, i, next))
                end
                AllBinary.add(this.owner_pGDShadowClones.linkedGDGameLayerList, next)
                AllBinary.add(next.linkedGDGameLayerList, this.owner_pGDShadowClones)
                next.gdObject.zOrder = jSub(source.zOrder, (1 % Int32))
                AllBinary.moveDXYZ(next, (0 % Int32), (0 % Int32), jSub(next.gdObject.zOrder, AllBinary.getZP(next)))
                AllBinary.updateDepth(state, next)
            end
            local clone = AllBinary.get(this.clones_pGDShadowClones, i)
            local anyType = clone.gdObject
            local ratio::Float64 = jDivide((Float64(i) + 1.0), Float64(count))
            AllBinary.setPosition(clone, pose.x_pPose, pose.y_pPose, anyType.zOrder)
            anyType.opacity = Float32((jMul(source.opacity, (start * (1.0 - ratio) + lastOpacity * ratio))))
            anyType.scaleX = AllBinary.scale(GDShadowClones, pose.scaleX_pPose, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY = AllBinary.scale(GDShadowClones, pose.scaleY_pPose, lastScale, ratio, scaleY, vertical)
            if angle
                AllBinary.setAngle(anyType, pose.angle_pPose, clone)
            end
            if animation && AllBinary.setAnimationByIndex(anyType, pose.animation_pPose)
                AllBinary.resetAnimation(clone)
            end
            if frame
                AllBinary.pauseAnimation(clone)
                AllBinary.changeFrame(clone, pose.frame_pPose)
            end
            AllBinary.updateGDObject(clone, (0 % Int32))
                i += Int32(1)
            end
        end
        this.head_pGDShadowClones = (this.head_pGDShadowClones + (1 % Int32)) % size
        nothing
end

mutable struct Pose <: JObject
    x_pPose::Int32
    y_pPose::Int32
    angle_pPose::Int16
    scaleX_pPose::Float32
    scaleY_pPose::Float32
    animation_pPose::Int32
    frame_pPose::Int32
    Pose() = new(Int32(0), Int32(0), Int16(0), 0.0f0, 0.0f0, Int32(0), Int32(0))
end


function initFieldsPose(this::Pose)
        
        
        
        
        
        
        
    nothing
end

function initPose(this::Pose)
    initFieldsPose(this)
end

function newPose()
    this = Pose()
    initPose(this)
    this
end
    

function read(this::Pose, owner::jOverloadType(:GDGameLayer))
            local anyType = owner.gdObject
            this.x_pPose = AllBinary.X(anyType)
            this.y_pPose = AllBinary.Y(anyType)
            this.angle_pPose = jNarrow(Int16, AllBinary.Angle(anyType))
            this.scaleX_pPose = anyType.scaleX
            this.scaleY_pPose = anyType.scaleY
            this.animation_pPose = anyType.animation
            this.frame_pPose = AllBinary.getFrame(AllBinary.getIndexedAnimationInterface(owner))
        nothing
end

