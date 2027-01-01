# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# State for the RoomBasedCameraMovement extension in one scene. 
mutable struct GDRoomCamera <: JObject
    active_pGDRoomCamera::Any
    centerX_pGDRoomCamera::Float64
    centerY_pGDRoomCamera::Float64
    changed::Bool
    moving::Bool
    zooming::Bool
    GDRoomCamera() = new(nothing, 0.0, 0.0, false, false, false)
end


function initFieldsGDRoomCamera(this::GDRoomCamera)
    this.active_pGDRoomCamera = AllBinary.newArrayList()
    
    
    
    
    
    nothing
end

function initGDRoomCamera(this::GDRoomCamera)
    initFieldsGDRoomCamera(this)
end

function newGDRoomCamera()
    this = GDRoomCamera()
    initGDRoomCamera(this)
    this
end


function reset(this::GDRoomCamera)
        AllBinary.clear(this.active_pGDRoomCamera)
        this.changed = false
        this.moving = false
        this.zooming = false
        nothing
end


function target(::Type{GDRoomCamera}, position, start, size, view, margin)
        position = jAs(Float64, position)
        start = jAs(Int32, start)
        size = jAs(Int32, size)
        view = jAs(Int32, view)
        margin = jAs(Float64, margin)
        if Float64(size) + 2.0 * margin <= Float64(view)
            return Float64(start) + Float64(size) * 0.5
        end
        return jAs(Float64, Base.max(Float64(start) - margin + Float64(view) * 0.5, Base.min(position, Float64(start + size) + margin - Float64(view) * 0.5)))
end


function follow(this::GDRoomCamera, state::jOverloadType(:GDInstructionState), rooms::jOverloadType(:ArrayList), trigger::jOverloadType(:GDObject), camera, speed, maxZoom, minZoom, margin, width, height)
        speed = jAs(Float64, speed)
        maxZoom = jAs(Float64, maxZoom)
        minZoom = jAs(Float64, minZoom)
        margin = jAs(Float64, margin)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        this.changed = false
        this.moving = false
        this.zooming = false
        local x::Int32 = AllBinary.CenterX(trigger)
        local y::Int32 = AllBinary.CenterY(trigger)
        for layer in jIterable(rooms)
            local room = layer.gdObject
            if AllBinary.isDestroyed(layer) || x < AllBinary.X(room) || x >= jAdd(AllBinary.X(room), room.width) || y < AllBinary.Y(room) || y >= jAdd(AllBinary.Y(room), room.height)
                continue
            end
            if AllBinary.isEmpty(this.active_pGDRoomCamera)
                this.centerX_pGDRoomCamera = jAdd(AllBinary.cameraLeft(state, camera), Float64(width) * 0.5)
                this.centerY_pGDRoomCamera = jAdd(AllBinary.cameraTop(state, camera), Float64(height) * 0.5)
            elseif AllBinary.get(this.active_pGDRoomCamera, (0 % Int32)) != layer
                this.changed = true
            end
            AllBinary.clear(this.active_pGDRoomCamera)
            AllBinary.add(this.active_pGDRoomCamera, layer)
            local goalX::Float64 = AllBinary.target(GDRoomCamera, x, AllBinary.X(room), room.width, width, margin)
            local goalY::Float64 = AllBinary.target(GDRoomCamera, y, AllBinary.Y(room), room.height, height, margin)
            local fit::Float64 = Base.min(jDivide(width, (jAdd(room.width, 2.0 * margin))), jDivide(height, (jAdd(room.height, 2.0 * margin))))
            local goalZoom::Float64 = Base.max(minZoom, Base.min((maxZoom > 0.0 ? maxZoom : 1.0), fit))
            local ratio::Float64 = (speed > 0.0 ? speed : 0.1)
            local zoom::Float64 = AllBinary.cameraZoom(state, camera)
            local nextZoom::Float64 = jDivide(jMath_ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0), 1000.0)
            local nextX::Float64 = jDivide(jMath_ceil((this.centerX_pGDRoomCamera + (goalX - this.centerX_pGDRoomCamera) * ratio) * 100.0), 100.0)
            local nextY::Float64 = jDivide(jMath_ceil((this.centerY_pGDRoomCamera + (goalY - this.centerY_pGDRoomCamera) * ratio) * 100.0), 100.0)
            this.moving = nextX != this.centerX_pGDRoomCamera || nextY != this.centerY_pGDRoomCamera
            this.zooming = nextZoom != zoom
            this.centerX_pGDRoomCamera = nextX
            this.centerY_pGDRoomCamera = nextY
            AllBinary.easeView(state, camera, nextX - Float64(width) * 0.5, nextY - Float64(height) * 0.5, nextZoom, (1 % Int32))
            return
        end
        nothing
end

