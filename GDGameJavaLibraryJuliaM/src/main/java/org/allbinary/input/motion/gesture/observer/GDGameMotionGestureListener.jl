#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
# java-import org.allbinary.game.canvas.ABToGBUtil
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.math.RectangleCollisionUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces GDGameMotionGestureListener MotionGestureEventListener

mutable struct GDGameMotionGestureListener <: JObject
    logUtil::Any
    commonStrings_pGDGameMotionGestureListener::Any
    rectangleCollisionUtil_pGDGameMotionGestureListener::Any
    gameLayerDraggedList_pGDGameMotionGestureListener::Any
    GDGameMotionGestureListener() = new(nothing, nothing, nothing, nothing)
end


function initFieldsGDGameMotionGestureListener(this::GDGameMotionGestureListener)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings_pGDGameMotionGestureListener = AllBinary.getInstance(CommonStrings)
    this.rectangleCollisionUtil_pGDGameMotionGestureListener = AllBinary.getInstance(RectangleCollisionUtil)
    this.gameLayerDraggedList_pGDGameMotionGestureListener = AllBinary.newBasicArrayListD()
    nothing
end


function initGDGameMotionGestureListener(this::GDGameMotionGestureListener)
        initFieldsGDGameMotionGestureListener(this)
        AllBinary.putF(this.logUtil, this.commonStrings_pGDGameMotionGestureListener.START, this, this.commonStrings_pGDGameMotionGestureListener.CONSTRUCTOR)
        nothing
end

function newGDGameMotionGestureListener()
    initializeJavaClass(GDGameMotionGestureListener)
    this = GDGameMotionGestureListener()
    initGDGameMotionGestureListener(this)
    this
end


function onEvent(this::GDGameMotionGestureListener, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, this.commonStrings_pGDGameMotionGestureListener.NOT_IMPLEMENTED, this)
        nothing
end


function onUpMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDownMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onLeftMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onRightMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalDownRightMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalDownLeftMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalUpRightMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalUpLeftMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onScrolledMotionGestureEvent(this::GDGameMotionGestureListener, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function onPressedMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        local abToGBUtil = AllBinary.getInstance(ABToGBUtil)
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        local point = AllBinary.getCurrentPoint(ev)
        local size::Int32 = AllBinary.getSize(allBinaryGameLayerManager)
        local draggableGameLayer = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            if !(Base.isa(AllBinary.getLayerAt(allBinaryGameLayerManager, index), CollidableDestroyableDamageableLayer))
                @goto jNext1
            end
            draggableGameLayer = (AllBinary.getLayerAt(allBinaryGameLayerManager, index))
            if AllBinary.size(this.gameLayerDraggedList_pGDGameMotionGestureListener) == (0 % Int32)
                if draggableGameLayer.isDraggable
                    if AllBinary.isInside(this.rectangleCollisionUtil_pGDGameMotionGestureListener, AllBinary.getXP(draggableGameLayer), AllBinary.getYP(draggableGameLayer), AllBinary.getX2(draggableGameLayer), AllBinary.getY2(draggableGameLayer), AllBinary.getX(point), AllBinary.getY(point))
                        draggableGameLayer.isDropped = false
                        draggableGameLayer.isDragged = true
                        AllBinary.add(this.gameLayerDraggedList_pGDGameMotionGestureListener, draggableGameLayer)
                    end
                end
            end
                @label jNext1
                index += Int32(1)
            end
        end
        nothing
end


function released(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        try
            local size::Int32 = AllBinary.size(this.gameLayerDraggedList_pGDGameMotionGestureListener)
            local draggableGameLayer = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                draggableGameLayer = (AllBinary.get(this.gameLayerDraggedList_pGDGameMotionGestureListener, index))
                draggableGameLayer.isDragged = false
                draggableGameLayer.isDropped = true
                    index += Int32(1)
                end
            end
            AllBinary.clear(this.gameLayerDraggedList_pGDGameMotionGestureListener)
        catch jError
            local e = jCaught(jError)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, this.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
            AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), AllBinary.getMotionGesture(ev)))
            AllBinary.put(this.logUtil, AllBinary.toString(stringBuffer), this, "release", e)
        end
        nothing
end


function onMotionGestureEvent(this::GDGameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        try
            local motionGestureInput = AllBinary.getMotionGesture(ev)
            if motionGestureInput === AllBinary.getInstance(TouchMotionGestureFactory).PRESSED
                AllBinary.onPressedMotionGestureEvent(this, ev)
            elseif motionGestureInput === AllBinary.getInstance(TouchMotionGestureFactory).RELEASED
                AllBinary.released(this, ev)
            end
        catch jError
            local e = jCaught(jError)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, this.commonStrings_pGDGameMotionGestureListener.EXCEPTION_LABEL)
            AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), AllBinary.getMotionGesture(ev)))
            AllBinary.put(this.logUtil, AllBinary.toString(stringBuffer), this, "onMotionGestureEvent", e)
        end
        nothing
end

