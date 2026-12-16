#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
  
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
  
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
  
  Created By: Travis Berthelot 
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
# java-import org.allbinary.game.input.KeyInterface
# java-import org.allbinary.game.input.event.DownGameKeyEventListenerInterface
# java-import org.allbinary.game.input.event.DownKeyEventListenerInterface
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.GameKeyEventListenerInterface
# java-import org.allbinary.game.input.event.RawKeyEventListener
# java-import org.allbinary.game.input.event.UpGameKeyEventListenerInterface
# java-import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-interfaces GDFormInput KeyInterface DownGameKeyEventListenerInterface BaseMotionGestureEventListener RawKeyEventListener DownKeyEventListenerInterface

mutable struct GDFormInput <: JObject
    GDFormInput() = new()
end


function initFieldsGDFormInput(this::GDFormInput)
    nothing
end

function initGDFormInput(this::GDFormInput)
    initFieldsGDFormInput(this)
end

function newGDFormInput()
    this = GDFormInput()
    initGDFormInput(this)
    this
end


function onEventRaw(this::GDFormInput, keyCode, deviceId, repeated)
        nothing
        nothing
end


function onEvent(this::GDFormInput, eventObject::jOverloadType(:AllBinaryEventObject))
        nothing
        nothing
end


function onPressGameKeyEvent(this::GDFormInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onDownGameKeyEvent(this::GDFormInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onDownKeyEvent(this::GDFormInput, keyInteger::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onDownKey(this::GDFormInput, keyInteger::jOverloadType(:Integer))
        nothing
        nothing
end


function onUpGameKeyEvent(this::GDFormInput, gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onMotionGestureEvent(this::GDFormInput, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function onScrolledMotionGestureEvent(this::GDFormInput, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function keyPressed(this::GDFormInput, keyCode)
        nothing
        nothing
end


function keyReleased(this::GDFormInput, keyCode)
        nothing
        nothing
end


function keyPressedByDevice(this::GDFormInput, keyCode, deviceId)
        nothing
        nothing
end


function keyReleasedByDevice(this::GDFormInput, keyCode, deviceId)
        nothing
        nothing
end


function reset(this::GDFormInput)
        nothing
        nothing
end

