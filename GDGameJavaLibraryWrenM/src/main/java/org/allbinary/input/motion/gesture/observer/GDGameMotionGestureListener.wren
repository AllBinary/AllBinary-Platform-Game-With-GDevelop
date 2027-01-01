/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.motion.gesture.observer

import "../../../../../../allbinary_java" for JObject, JException, JR, Exception

class GDGameMotionGestureListener is JObject {
  javaClassName { "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  gameLayerDraggedList { _gameLayerDraggedList }
  gameLayerDraggedList=(value) { _gameLayerDraggedList = value }

  initZeroes_GDGameMotionGestureListener() {
    _logUtil = null
    _commonStrings = null
    _rectangleCollisionUtil = null
    _gameLayerDraggedList = null
  }
  initFields_GDGameMotionGestureListener() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        _gameLayerDraggedList = BasicArrayListD.new()
  }
    
    construct new() {
    initZeroes_GDGameMotionGestureListener()
        super()
        initFields_GDGameMotionGestureListener()
        _logUtil.putF(_commonStrings.START, this, _commonStrings.CONSTRUCTOR)
    }
    

    onEvent(eventObject) {
        ForcedLogUtil.log(_commonStrings.NOT_IMPLEMENTED, this)
    }
    

    onUpMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onDownMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onLeftMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onRightMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onDiagonalDownRightMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onDiagonalDownLeftMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onDiagonalUpRightMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onDiagonalUpLeftMotionGestureEvent(ev) {
        this.onMotionGestureEvent(ev)
    }
    

    onScrolledMotionGestureEvent(motionGestureEvent) {
    }
    

    onPressedMotionGestureEvent(ev) {
        var abToGBUtil = ABToGBUtil.getInstance()
        var allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager
        var point = ev.getCurrentPoint()
        var size = allBinaryGameLayerManager.getSize()
        var draggableGameLayer = null
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            if (!((allBinaryGameLayerManager.getLayerAt(index) is CollidableDestroyableDamageableLayer))) {
                continue
            }
            draggableGameLayer = allBinaryGameLayerManager.getLayerAt(index)
            if ((_gameLayerDraggedList.size() == 0)) {
                if (draggableGameLayer.isDraggable) {
                    if (_rectangleCollisionUtil.isInside(draggableGameLayer.getXP(), draggableGameLayer.getYP(), draggableGameLayer.getX2(), draggableGameLayer.getY2(), point.getX(), point.getY())) {
                        draggableGameLayer.isDropped = false
                        draggableGameLayer.isDragged = true
                        _gameLayerDraggedList.add(draggableGameLayer)
                    }
                }
            }
            }
        }
    }
    

    released(ev) {
        var jerror0 = Fiber.new {
            var size = _gameLayerDraggedList.size()
            var draggableGameLayer = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index < size))) break
                draggableGameLayer = _gameLayerDraggedList.get(index)
                draggableGameLayer.isDragged = false
                draggableGameLayer.isDropped = true
                }
            }
            _gameLayerDraggedList.clear()
        }.try()
        if (jerror0 != null) {
            var jcaught0 = JR.caught(jerror0)
            if (JR.isA(jcaught0, "Exception")) {
                var e = jcaught0
            var stringBuffer = StringMaker.new()
            stringBuffer.append(_commonStrings.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
            _logUtil.put(JR.objectString(stringBuffer), this, "release", e)
            } else {
                Fiber.abort(jcaught0)
            }
        }
    }
    

    onMotionGestureEvent(ev) {
        var jerror1 = Fiber.new {
            var motionGestureInput = ev.getMotionGesture()
            if ((motionGestureInput == TouchMotionGestureFactory.getInstance().PRESSED)) {
                this.onPressedMotionGestureEvent(ev)
            } else if ((motionGestureInput == TouchMotionGestureFactory.getInstance().RELEASED)) {
                this.released(ev)
            }
        }.try()
        if (jerror1 != null) {
            var jcaught1 = JR.caught(jerror1)
            if (JR.isA(jcaught1, "Exception")) {
                var e = jcaught1
            var stringBuffer = StringMaker.new()
            stringBuffer.append(_commonStrings.EXCEPTION_LABEL)
            stringBuffer.append(StringUtil.getInstance().toString(ev.getMotionGesture()))
            _logUtil.put(JR.objectString(stringBuffer), this, "onMotionGestureEvent", e)
            } else {
                Fiber.abort(jcaught1)
            }
        }
    }
}

import "../../../../../../org/allbinary/game/canvas/ABToGBUtil" for ABToGBUtil
import "../../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" for CollidableDestroyableDamageableLayer
import "../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory" for TouchMotionGestureFactory
import "../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "../../../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

