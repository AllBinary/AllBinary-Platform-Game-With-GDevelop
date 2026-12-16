# Generated Code Do Not Modify
# package org.allbinary.game.layer.form
# java-import org.allbinary.game.input.event.DownKeyEventListenerInterface
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.RawKeyEventListener
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-interfaces GDForm RawKeyEventListener DownKeyEventListenerInterface

mutable struct GDForm <: JObject
    GDForm() = new()
end


function initFieldsGDForm(this::GDForm)
    nothing
end


function initGDForm(this::GDForm)
        initFieldsGDForm(this)
        nothing
        nothing
end

function newGDForm()
    initializeJavaClass(GDForm)
    this = GDForm()
    initGDForm(this)
    this
end


function onEventRaw(this::GDForm, keyCode, deviceId, repeated)
        nothing
        nothing
end


function submit(this::GDForm)
        nothing
        nothing
end


function open(this::GDForm)
        nothing
        nothing
end


function close(this::GDForm)
        nothing
        nothing
end


function onMotionGestureEvent(this::GDForm, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function onPressGameKeyEvent(this::GDForm, gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onDownGameKeyEvent(this::GDForm, gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onDownKeyEvent(this::GDForm, keyInteger::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onDownKey(this::GDForm, keyInteger::jOverloadType(:Integer))
        nothing
        nothing
end


function onUpGameKeyEvent(this::GDForm, gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function onEvent(this::GDForm, eventObject::jOverloadType(:AllBinaryEventObject))
        nothing
        nothing
end


function append(this::GDForm, gameLayerAsItem::jOverloadType(:GDGameLayer))
        return -(1 % Int32)
end


function delete(this::GDForm, itemNum)
        nothing
        nothing
end


function deleteAll(this::GDForm)
        nothing
        nothing
end


function get(this::GDForm, itemNum)
        throw(jNewException("RuntimeException", ""))
end


function getHeight(this::GDForm)
        return -(1 % Int32)
end


function getWidth(this::GDForm)
        return -(1 % Int32)
end


function insert(this::GDForm, itemNum, gameLayerAsItem::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function set(this::GDForm, itemNum, gameLayerAsItem::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function setItemStateListener(this::GDForm, iListener::jOverloadType(:GDGameLayerItemStateListener))
        nothing
        nothing
end


function size(this::GDForm)
        return (0 % Int32)
end


function fireItemStateListener(this::GDForm, gameLayerAsItem::jOverloadType(:GDGameLayer))
        nothing
        nothing
end


function fireItemStateListener(this::GDForm)
        nothing
        nothing
end


function hideNotify(this::GDForm)
        nothing
        nothing
end


function keyPressed(this::GDForm, keyCode)
        nothing
        nothing
end


function keyReleased(this::GDForm, keyCode)
        nothing
        nothing
end


function keyRepeated(this::GDForm, keyCode)
        nothing
        nothing
end


function keyPressedByDevice(this::GDForm, keyCode, deviceId)
        nothing
        nothing
end


function keyReleasedByDevice(this::GDForm, keyCode, deviceId)
        nothing
        nothing
end


function showNotify(this::GDForm)
        nothing
        nothing
end


function traverse(this::GDForm, keyCode, top, bottom)
        return -(1 % Int32)
end


function getTopVisibleIndex(this::GDForm, top)
        return -(1 % Int32)
end


function getBottomVisibleIndex(this::GDForm, bottom)
        return -(1 % Int32)
end


function getHeightToItem(this::GDForm, itemIndex)
        return -(1 % Int32)
end


function reset(this::GDForm)
        nothing
        nothing
end

