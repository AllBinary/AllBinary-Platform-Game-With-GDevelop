# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashSet
# java-import java.util.WeakHashMap
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Updates position relative to the layer's current position, including camera scrolling. 
mutable struct GDPositionTweens <: JObject
    lockObject_pGDPositionTweens::Any
    active_pGDPositionTweens::Any
    sceneTransitions_pGDPositionTweens::Any
    cameraTransitions_pGDPositionTweens::Any
    completed_pGDPositionTweens::Any
    GDPositionTweens() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDPositionTweens(this::GDPositionTweens)
    this.lockObject_pGDPositionTweens = JBaseObject()
    this.active_pGDPositionTweens = AllBinary.newArrayList()
    this.sceneTransitions_pGDPositionTweens = AllBinary.newArrayList()
    this.cameraTransitions_pGDPositionTweens = AllBinary.newArrayList()
    this.completed_pGDPositionTweens = AllBinary.newWeakHashMap()
    nothing
end

function initGDPositionTweens(this::GDPositionTweens)
    initFieldsGDPositionTweens(this)
end

function newGDPositionTweens()
    this = GDPositionTweens()
    initGDPositionTweens(this)
    this
end


function eased(::Type{GDPositionTweens}, t, easing)
        t = jAs(Float64, t)
        local progress::Float64 = 0.0
        if ("swingFrom" == easing) || ("easeInBack" == easing)
            progress = t * t * (2.70158 * t - 1.70158)
        elseif ("swingTo" == easing) || ("easeOutBack" == easing)
            local u::Float64 = t - 1.0
            progress = u * u * (2.70158 * u + 1.70158) + 1.0
        elseif ("bouncePast" == easing)
            local center::Float64 = (t < jDivide(1.0, 2.75) ? 0.0 : (t < jDivide(2.0, 2.75) ? 1.5 : (t < jDivide(2.5, 2.75) ? 2.25 : 2.625)))
            local distance::Float64 = 2.75 * t - center
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance)
        elseif ("easeOutQuad" == easing)
            progress = t * (2.0 - t)
        elseif ("easeInOutQuad" == easing)
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        elseif ("easeInOutCubic" == easing)
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t))
        elseif ("easeInOutSine" == easing)
            progress = jDivide((1.0 - jMath_cos(t * staticGet_PI(Math))), 2.0)
        elseif ("easeOutSine" == easing)
            progress = jMath_sin(jDivide(t * staticGet_PI(Math), 2.0))
        elseif ("easeOutExpo" == easing)
            progress = (t >= 1.0 ? 1.0 : 1.0 - jMath_pow((2 % Int32), Float64(-(10 % Int32)) * t))
        elseif ("easeOutCubic" == easing)
            local inverse::Float64 = 1.0 - t
            progress = 1.0 - inverse * inverse * inverse
        elseif ("easeInCirc" == easing)
            progress = 1.0 - jMath_sqrt(Base.max((0 % Int32), 1.0 - t * t))
        elseif ("easeInCubic" == easing)
            progress = t * t * t
        else
            progress = t
        end
        return progress
end


function startCamera(this::GDPositionTweens, state::jOverloadType(:GDInstructionState), name, layer, x, y, easing, duration)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        duration = jAs(Int64, duration)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            let
                local i::Int32 = AllBinary.size(this.cameraTransitions_pGDPositionTweens) - (1 % Int32)
                while i >= (0 % Int32)
                local prior = AllBinary.get(this.cameraTransitions_pGDPositionTweens, i)
                if AllBinary.equals(prior.name, name) || AllBinary.equals(prior.layer, layer)
                    AllBinary.remove(this.cameraTransitions_pGDPositionTweens, i)
                end
                    i -= Int32(1)
                end
            end
            local camera = AllBinary.newCameraTransition(state, name, layer, x, y, easing, duration)
            if !AllBinary.update(camera, camera.start)
                AllBinary.add(this.cameraTransitions_pGDPositionTweens, camera)
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function startSceneVariable(this::GDPositionTweens, scene::jOverloadType(:GDSceneGlobals), variables::jOverloadType(:GDInstructionVariables), name, path, target, easing, start, duration)
        target = jAs(Float64, target)
        start = jAs(Int64, start)
        duration = jAs(Int64, duration)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            let
                local index::Int32 = AllBinary.size(this.sceneTransitions_pGDPositionTweens) - (1 % Int32)
                while index >= (0 % Int32)
                if AllBinary.equals(jField(AllBinary.get(this.sceneTransitions_pGDPositionTweens, index), Val(:name_pSceneTransition), Val(:name))[], name)
                    AllBinary.remove(this.sceneTransitions_pGDPositionTweens, index)
                end
                    index -= Int32(1)
                end
            end
            local transition = AllBinary.newSceneTransition(scene, variables, name, path, target, easing, start, duration)
            if !AllBinary.update(transition, start)
                AllBinary.add(this.sceneTransitions_pGDPositionTweens, transition)
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function startVariable(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, path, variables::jOverloadType(:GDInstructionVariables), target, easing, start, duration, destroy)
        target = jAs(Float64, target)
        start = jAs(Int64, start)
        duration = jAs(Int64, duration)
        AllBinary.schedule(this, AllBinary.newVariableTransition(layer, name, path, variables, target, easing, start, duration, destroy))
        nothing
end


function stop(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, finish)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            let
                local index::Int32 = AllBinary.size(this.active_pGDPositionTweens) - (1 % Int32)
                while index >= (0 % Int32)
                local item = AllBinary.get(this.active_pGDPositionTweens, index)
                if item.layer == layer && AllBinary.equals(item.name, name)
                    AllBinary.remove(this.active_pGDPositionTweens, index)
                    if finish && AllBinary.update(item, jAdd(item.start, item.duration))
                        AllBinary.complete(this, item)
                    end
                end
                    index -= Int32(1)
                end
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function clear(this::GDPositionTweens)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            AllBinary.clear(this.active_pGDPositionTweens)
            AllBinary.clear(this.sceneTransitions_pGDPositionTweens)
            AllBinary.clear(this.cameraTransitions_pGDPositionTweens)
            AllBinary.clear(this.completed_pGDPositionTweens)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function finished(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            return AllBinary.containsKey(this.completed_pGDPositionTweens, layer.gdObject) && AllBinary.contains(AllBinary.get(this.completed_pGDPositionTweens, layer.gdObject), name)
        finally
            Base.unlock(jMonitorLock)
        end
    end
end


function complete(this::GDPositionTweens, transition::jOverloadType(:Transition))
        if transition.layer.gdObject != transition.owner || AllBinary.isDestroyed(transition.layer)
            AllBinary.remove(this.completed_pGDPositionTweens, transition.owner)
            return
        end
        if !AllBinary.containsKey(this.completed_pGDPositionTweens, transition.layer.gdObject)
            AllBinary.put(this.completed_pGDPositionTweens, transition.layer.gdObject, AllBinary.newHashSet())
        end
        AllBinary.add(AllBinary.get(this.completed_pGDPositionTweens, transition.layer.gdObject), transition.name)
        nothing
end


function progress(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, now)
        now = jAs(Int64, now)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            for item in jIterable(this.active_pGDPositionTweens)
                if item.layer == layer && item.owner == layer.gdObject && AllBinary.equals(item.name, name)
                    return AllBinary.progress(item, now)
                end
            end
            return (AllBinary.finished(this, layer, name) ? 1.0 : 0.0)
        finally
            Base.unlock(jMonitorLock)
        end
    end
end


function playing(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            for item in jIterable(this.active_pGDPositionTweens)
                if item.layer == layer && item.owner == layer.gdObject && AllBinary.equals(item.name, name)
                    return true
                end
            end
            return false
        finally
            Base.unlock(jMonitorLock)
        end
    end
end


function start(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, horizontal, target, easing, now, duration, destroy)
        target = jAs(Float64, target)
        now = jAs(Int64, now)
        duration = jAs(Int64, duration)
        AllBinary.schedule(this, AllBinary.newTransition(layer, name, horizontal, target, easing, now, duration, destroy))
        nothing
end


function startSize(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, width, target, easing, now, duration, destroy)
        target = jAs(Float64, target)
        now = jAs(Int64, now)
        duration = jAs(Int64, duration)
        local item = AllBinary.newTransition(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = true
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height)
        item.distance = jSub(target, item.initialSize)
        AllBinary.schedule(this, item)
        nothing
end


function startOpacity(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, target, easing, now, duration, destroy)
        target = jAs(Float64, target)
        now = jAs(Int64, now)
        duration = jAs(Int64, duration)
        local transition = AllBinary.newTransition(layer, name, true, AllBinary.getXP(layer), easing, now, duration, destroy)
        transition.alpha = true
        transition.initialOpacity = layer.gdObject.opacity
        transition.distance = jSub(Base.max((0 % Int32), Base.min((255 % Int32), target)), transition.initialOpacity)
        AllBinary.schedule(this, transition)
        nothing
end


function startScale(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, x, y, easing, now, duration, destroy)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        now = jAs(Int64, now)
        duration = jAs(Int64, duration)
        local transition = AllBinary.newTransition(layer, name, true, AllBinary.getXP(layer), easing, now, duration, destroy)
        transition.scaling = true
        transition.initialScaleX = layer.gdObject.scaleX
        transition.initialScaleY = layer.gdObject.scaleY
        transition.distance = jSub(x, transition.initialScaleX)
        transition.otherDistance = jSub(y, transition.initialScaleY)
        AllBinary.setScalable(layer)
        AllBinary.schedule(this, transition)
        nothing
end


function startAngle(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, target, easing, now, duration, destroy)
        target = jAs(Float64, target)
        now = jAs(Int64, now)
        duration = jAs(Int64, duration)
        local transition = AllBinary.newTransition(layer, name, true, AllBinary.getXP(layer), easing, now, duration, destroy)
        transition.angular = true
        transition.initialAngle = AllBinary.Angle(layer.gdObject)
        transition.distance = jSub(target, transition.initialAngle)
        AllBinary.schedule(this, transition)
        nothing
end


function startPosition(this::GDPositionTweens, layer::jOverloadType(:GDGameLayer), name, x, y, easing, now, duration, destroy)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        now = jAs(Int64, now)
        duration = jAs(Int64, duration)
        local transition = AllBinary.newTransition(layer, name, true, x, easing, now, duration, destroy)
        transition.otherDistance = jSub(y, AllBinary.getYP(layer))
        AllBinary.schedule(this, transition)
        nothing
end


function schedule(this::GDPositionTweens, next::jOverloadType(:Transition))
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            let
                local index::Int32 = AllBinary.size(this.active_pGDPositionTweens) - (1 % Int32)
                while index >= (0 % Int32)
                local item = AllBinary.get(this.active_pGDPositionTweens, index)
                if item.layer == next.layer && AllBinary.equals(item.name, next.name)
                    AllBinary.remove(this.active_pGDPositionTweens, index)
                end
                    index -= Int32(1)
                end
            end
            if AllBinary.containsKey(this.completed_pGDPositionTweens, next.layer.gdObject)
                AllBinary.remove(AllBinary.get(this.completed_pGDPositionTweens, next.layer.gdObject), next.name)
            end
            if AllBinary.update(next, next.start)
                AllBinary.complete(this, next)
            else
                AllBinary.add(this.active_pGDPositionTweens, next)
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function update(this::GDPositionTweens, now)
        now = jAs(Int64, now)
        let jMonitorLock = jMonitor(this.lockObject_pGDPositionTweens).lock
        Base.lock(jMonitorLock)
        try
            let
                local index::Int32 = AllBinary.size(this.cameraTransitions_pGDPositionTweens) - (1 % Int32)
                while index >= (0 % Int32)
                if AllBinary.update(AllBinary.get(this.cameraTransitions_pGDPositionTweens, index), now)
                    AllBinary.remove(this.cameraTransitions_pGDPositionTweens, index)
                end
                    index -= Int32(1)
                end
            end
            let
                index = AllBinary.size(this.sceneTransitions_pGDPositionTweens) - (1 % Int32)
                while index >= (0 % Int32)
                if AllBinary.update(AllBinary.get(this.sceneTransitions_pGDPositionTweens, index), now)
                    AllBinary.remove(this.sceneTransitions_pGDPositionTweens, index)
                end
                    index -= Int32(1)
                end
            end
            let
                index = AllBinary.size(this.active_pGDPositionTweens) - (1 % Int32)
                while index >= (0 % Int32)
                local transition = AllBinary.get(this.active_pGDPositionTweens, index)
                if AllBinary.update(transition, now)
                    AllBinary.remove(this.active_pGDPositionTweens, index)
                    AllBinary.complete(this, transition)
                end
                    index -= Int32(1)
                end
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end

mutable struct CameraTransition <: JObject
    state::Any
    name::Any
    layer::Any
    easing::Any
    fromX::Int32
    fromY::Int32
    toX::Float64
    toY::Float64
    start::Int64
    duration::Int64
    CameraTransition() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), 0.0, 0.0, Int64(0), Int64(0))
end


function initFieldsCameraTransition(this::CameraTransition)
        
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initCameraTransition(this::CameraTransition, state::jOverloadType(:GDInstructionState), name, layer, x, y, easing, duration)
        x = jAs(Float64, x)
        y = jAs(Float64, y)
        duration = jAs(Int64, duration)
        initFieldsCameraTransition(this)
            this.state = state
            this.name = name
            this.layer = layer
            this.easing = easing
            this.fromX = AllBinary.cameraLeft(state, layer)
            this.fromY = AllBinary.cameraTop(state, layer)
            this.toX = x
            this.toY = y
            this.start = AllBinary.sceneTime(state)
            this.duration = duration
        nothing
end

function newCameraTransition(state::jOverloadType(:GDInstructionState), name, layer, x, y, easing, duration)
    initializeJavaClass(CameraTransition)
    this = CameraTransition()
    initCameraTransition(this, state, name, layer, x, y, easing, duration)
    this
end
    

function update(this::CameraTransition, now)
        now = jAs(Int64, now)
            local t::Float64 = (this.duration <= Int64(0) ? (1 % Int32) : Base.max((0 % Int32), Base.min((1 % Int32), jDivide(Float64((now - this.start)), Float64(this.duration)))))
            local progress::Float64 = (t >= 1.0 ? (1 % Int32) : AllBinary.eased(GDPositionTweens, t, this.easing))
            AllBinary.centerWorldView(this.state, this.layer, jNarrow(Int32, jMath_round(Float64(this.fromX) + (this.toX - Float64(this.fromX)) * progress)), jNarrow(Int32, jMath_round(Float64(this.fromY) + (this.toY - Float64(this.fromY)) * progress)))
            return t >= 1.0
end

mutable struct SceneTransition <: JObject
    scene_pSceneTransition::Any
    variables_pSceneTransition::Any
    name_pSceneTransition::Any
    path_pSceneTransition::Any
    easing_pSceneTransition::Any
    initial_pSceneTransition::Float64
    target_pSceneTransition::Float64
    start_pSceneTransition::Int64
    duration_pSceneTransition::Int64
    SceneTransition() = new(nothing, nothing, nothing, nothing, nothing, 0.0, 0.0, Int64(0), Int64(0))
end


function initFieldsSceneTransition(this::SceneTransition)
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initSceneTransition(this::SceneTransition, scene::jOverloadType(:GDSceneGlobals), variables::jOverloadType(:GDInstructionVariables), name, path, target, easing, start, duration)
        target = jAs(Float64, target)
        start = jAs(Int64, start)
        duration = jAs(Int64, duration)
        initFieldsSceneTransition(this)
            this.scene_pSceneTransition = scene
            this.variables_pSceneTransition = variables
            this.name_pSceneTransition = name
            this.path_pSceneTransition = path
            this.target_pSceneTransition = target
            this.easing_pSceneTransition = easing
            this.start_pSceneTransition = start
            this.duration_pSceneTransition = duration
            local value = AllBinary.get(variables, scene, path)
            this.initial_pSceneTransition = (Base.isa(value, Number) ? AllBinary.doubleValue(((value))) : (0 % Int32))
        nothing
end

function newSceneTransition(scene::jOverloadType(:GDSceneGlobals), variables::jOverloadType(:GDInstructionVariables), name, path, target, easing, start, duration)
    initializeJavaClass(SceneTransition)
    this = SceneTransition()
    initSceneTransition(this, scene, variables, name, path, target, easing, start, duration)
    this
end
    

function update(this::SceneTransition, now)
        now = jAs(Int64, now)
            local t::Float64 = (this.duration_pSceneTransition <= Int64(0) ? (1 % Int32) : Base.min((1 % Int32), Base.max((0 % Int32), jDivide(Float64((now - this.start_pSceneTransition)), Float64(this.duration_pSceneTransition)))))
            local value::Float64 = (t >= 1.0 ? this.target_pSceneTransition : jAdd(this.initial_pSceneTransition, jMul((this.target_pSceneTransition - this.initial_pSceneTransition), AllBinary.eased(GDPositionTweens, t, this.easing_pSceneTransition))))
            AllBinary.set(this.variables_pSceneTransition, this.scene_pSceneTransition, this.path_pSceneTransition, value)
            return t >= 1.0
end

mutable struct Transition <: JObject
    layer::Any
    owner::Any
    name::Any
    horizontal::Bool
    distance::Float64
    angular::Bool
    resizing::Bool
    scaling::Bool
    initialScaleX::Float32
    initialScaleY::Float32
    initialSize::Int32
    alpha::Bool
    initialOpacity::Float32
    initialAngle::Int32
    easing::Any
    start::Int64
    duration::Int64
    destroy::Bool
    advanced::Int32
    otherDistance::Float64
    otherAdvanced::Int32
    Transition() = new(nothing, nothing, nothing, false, 0.0, false, false, false, 0.0f0, 0.0f0, Int32(0), false, 0.0f0, Int32(0), nothing, Int64(0), Int64(0), false, Int32(0), 0.0, Int32(0))
end


function initFieldsTransition(this::Transition)
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
    nothing
end
    

function initTransition(this::Transition, layer::jOverloadType(:GDGameLayer), name, horizontal, target, easing, start, duration, destroy)
        target = jAs(Float64, target)
        start = jAs(Int64, start)
        duration = jAs(Int64, duration)
        initFieldsTransition(this)
            this.layer = layer
            this.owner = layer.gdObject
            this.name = name
            this.horizontal = horizontal
            this.distance = jSub(target, ((horizontal ? AllBinary.getXP(layer) : AllBinary.getYP(layer))))
            this.easing = easing
            this.start = start
            this.duration = duration
            this.destroy = destroy
        nothing
end

function newTransition(layer::jOverloadType(:GDGameLayer), name, horizontal, target, easing, start, duration, destroy)
    initializeJavaClass(Transition)
    this = Transition()
    initTransition(this, layer, name, horizontal, target, easing, start, duration, destroy)
    this
end
    

function progress(this::Transition, now)
        now = jAs(Int64, now)
            return jAs(Float64, (this.duration <= Int64(0) ? 1.0 : Base.max((0 % Int32), Base.min((1 % Int32), jDivide(Float64((now - this.start)), Float64(this.duration))))))
end
    

function update(this::Transition, now)
        now = jAs(Int64, now)
            if this.layer.gdObject != this.owner || AllBinary.isDestroyed(this.layer)
                return true
            end
            local t::Float64 = AllBinary.progress(this, now)
            AllBinary.apply(this, AllBinary.eased(GDPositionTweens, t, this.easing))
            if t >= 1.0 && this.destroy
                AllBinary.setDestroyed(this.layer, true)
            end
            return t >= 1.0
end
    

function apply(this::Transition, progress)
        progress = jAs(Float64, progress)
            local amount::Int32 = jNarrow(Int32, jMath_round(this.distance * progress))
            local delta::Int32 = amount - this.advanced
            this.advanced = amount
            local otherAmount::Int32 = jNarrow(Int32, jMath_round(this.otherDistance * progress))
            local otherDelta::Int32 = otherAmount - this.otherAdvanced
            this.otherAdvanced = otherAmount
            if this.scaling
                this.owner.scaleX = Float32((Float64(this.initialScaleX) + this.distance * progress))
                this.owner.scaleY = Float32((Float64(this.initialScaleY) + this.otherDistance * progress))
                AllBinary.updateGDObject(this.layer, (0 % Int32))
            elseif this.resizing
                local dimension::Int32 = Base.max((0 % Int32), this.initialSize + amount)
                AllBinary.updateSize(this.layer.gdObject, (this.horizontal ? dimension : this.layer.gdObject.width), (this.horizontal ? this.layer.gdObject.height : dimension))
                AllBinary.updateSize(this.layer)
            elseif this.alpha
                this.layer.gdObject.opacity = Float32((Float64(this.initialOpacity) + this.distance * progress))
                AllBinary.updateGDObject(this.layer, (0 % Int32))
            elseif this.angular
                if delta != (0 % Int32)
                    AllBinary.setAngle(this.layer.gdObject, jNarrow(Int16, (this.initialAngle + amount)), this.layer)
                end
            elseif delta != (0 % Int32) || otherDelta != (0 % Int32)
                AllBinary.setPosition(this.layer, jAdd(AllBinary.getXP(this.layer), ((this.horizontal ? delta : otherDelta))), jAdd(AllBinary.getYP(this.layer), ((this.horizontal ? otherDelta : delta))), AllBinary.getZP(this.layer))
                AllBinary.updateGDObject(this.layer, (0 % Int32))
            end
        nothing
end

# extends Transition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VariableTransition <: JObject
    variables_pVariableTransition::Any
    path_pVariableTransition::Any
    initial_pVariableTransition::Float64
    target_pVariableTransition::Float64
    VariableTransition() = new(nothing, nothing, 0.0, 0.0)
end


function initFieldsVariableTransition(this::VariableTransition)
        
        
        
        
    nothing
end
    

function initVariableTransition(this::VariableTransition, layer::jOverloadType(:GDGameLayer), name, path, variables::jOverloadType(:GDInstructionVariables), target, easing, start, duration, destroy)
        target = jAs(Float64, target)
        start = jAs(Int64, start)
        duration = jAs(Int64, duration)
            jInitBase(:Transition, this, layer, name, true, AllBinary.getXP(layer), easing, start, duration, destroy)
            initFieldsVariableTransition(this)
            this.variables_pVariableTransition = variables
            this.path_pVariableTransition = path
            this.target_pVariableTransition = target
            local value = AllBinary.get(variables, this.owner, path)
            this.initial_pVariableTransition = (Base.isa(value, Number) ? AllBinary.doubleValue(((value))) : 0.0)
        nothing
end

function newVariableTransition(layer::jOverloadType(:GDGameLayer), name, path, variables::jOverloadType(:GDInstructionVariables), target, easing, start, duration, destroy)
    initializeJavaClass(VariableTransition)
    this = VariableTransition()
    initVariableTransition(this, layer, name, path, variables, target, easing, start, duration, destroy)
    this
end
    

function apply(this::VariableTransition, progress)
        progress = jAs(Float64, progress)
            AllBinary.set(this.variables_pVariableTransition, this.owner, this.path_pVariableTransition, (progress == 1.0 ? this.target_pVariableTransition : this.initial_pVariableTransition + (this.target_pVariableTransition - this.initial_pVariableTransition) * progress))
        nothing
end

