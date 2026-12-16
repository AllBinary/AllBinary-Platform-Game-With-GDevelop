#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-interfaces GDMotionGestureEventListener BaseMotionGestureEventListener

mutable struct GDMotionGestureEventListener <: JObject
    initialized::Bool
    GDMotionGestureEventListener() = new(false)
end

const GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERValue = Ref{Any}(nothing)
const GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERSet = Ref(false)
function staticGet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(::Type{GDMotionGestureEventListener})
    if !GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERSet[]
        GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERSet[] = true
        GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERValue[] = AllBinary.newGDMotionGestureEventListener()
    end
    GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERValue[]
end
function staticSet_NULL_GD_MOTION_GESTURE_EVENT_LISTENER(::Type{GDMotionGestureEventListener}, value)
    GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERSet[] = true
    GDMotionGestureEventListener_NULL_GD_MOTION_GESTURE_EVENT_LISTENERValue[] = value
end

function initFieldsGDMotionGestureEventListener(this::GDMotionGestureEventListener)
    this.initialized = false
    nothing
end

function initGDMotionGestureEventListener(this::GDMotionGestureEventListener)
    initFieldsGDMotionGestureEventListener(this)
end

function newGDMotionGestureEventListener()
    this = GDMotionGestureEventListener()
    initGDMotionGestureEventListener(this)
    this
end


function onEvent(this::GDMotionGestureEventListener, eventObject::jOverloadType(:AllBinaryEventObject))
        nothing
        nothing
end


function onMotionGestureEvent(this::GDMotionGestureEventListener, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function onScrolledMotionGestureEvent(this::GDMotionGestureEventListener, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end

