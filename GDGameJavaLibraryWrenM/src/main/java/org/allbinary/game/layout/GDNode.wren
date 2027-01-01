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
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException

class GDNode is JObject {
  javaClassName { "org.allbinary.game.layout.GDNode" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  nodeStatsFactory { _nodeStatsFactory }
  nodeStatsFactory=(value) { _nodeStatsFactory = value }
  currentRunnable { _currentRunnable }
  currentRunnable=(value) { _currentRunnable = value }
  matchedForElse { _matchedForElse }
  matchedForElse=(value) { _matchedForElse = value }
  name { _name }
  name=(value) { _name = value }

  initZeroes_GDNode() {
    _logUtil = null
    _commonStrings = null
    _nodeStatsFactory = null
    _currentRunnable = null
    _matchedForElse = false
    _name = 0
  }
  initFields_GDNode() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _nodeStatsFactory = GDNodeStatsFactory.getInstance()
        _currentRunnable = NullRunnable.getInstance()
        
        
  }
    
    construct new(name) {
    initZeroes_GDNode()
        super()
        initFields_GDNode()
        _name = name
        this.init()
    }
    

    init() {
    }
    

    reset() {
        _currentRunnable = NullRunnable.getInstance()
    }
    

    process() {
        return true
    }
    

    processExtensionParams(objecArray, intArray, longArray, floatArray) {
        return true
    }
    

    processStats() {
        _nodeStatsFactory.push(2, _name)
    }
    

    processStatsE() {
        _nodeStatsFactory.push(3, _name)
    }
    

    processReleased() {
        this.processReleasedStats()
        return true
    }
    

    processReleasedStats() {
        _nodeStatsFactory.push(4, _name)
    }
    

    processGameKey(gameKeyEvent) {
        return false
    }
    

    processReleased(jp1) {
        if ((JR.matchesType(jp1, "GameKeyEvent"))) return this.processReleased_jo1(jp1)
        return this.processReleased_jo2(jp1)
    }

    processReleased_jo1(gameKeyEvent) {
        return false
    }
    

    processKeyAsInteger(keyAsInteger) {
        return false
    }
    

    processReleased_jo2(keyAsInteger) {
        return false
    }
    

    processMotion(motionGestureEvent, lastMotionGestureInput) {
        return false
    }
    

    processScrolling(motionGestureEvent, lastMotionGestureInput) {
        return false
    }
    

    processMotionStats(motionGestureEvent) {
        _nodeStatsFactory.push(5, _name)
    }
    

    processIndex(index) {
        return false
    }
    

    processIndexStats(index) {
        _nodeStatsFactory.push(6, _name)
    }
    

    processEnd() {
    }
    

    processIndexEnd(index, createIndex) {
    }
    

    processEndStats() {
        _nodeStatsFactory.push(7, _name)
    }
    

    processCreate() {
        if (true) {
            Fiber.abort(JR.exception("RuntimeException", null))
        }
        return true
    }
    

    processCreateWithGDObject(gdObject) {
        if (true) {
            Fiber.abort(JR.exception("RuntimeException", null))
        }
        return true
    }
    

    processCreateByName(gdObject, createString, createIndex) {
        if (true) {
            Fiber.abort(JR.exception("RuntimeException", null))
        }
        return true
    }
    

    processCreateGD(gameLayerArray) {
        if (true) {
            Fiber.abort(JR.exception("RuntimeException", null))
        }
        return true
    }
    

    processCreateStats(gdObject) {
        _nodeStatsFactory.push(10, _name)
    }
    

    processReleasedStats(gdObject) {
        _nodeStatsFactory.push(11, _name)
    }
    

    processGD(gameLayerArray) {
        this.processGDStats(gameLayerArray)
        return false
    }
    

    processGDStats(gameLayerArray) {
        _nodeStatsFactory.push(14, _name)
    }
    

    processGDGameLayer(gameLayer, x, y) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    processGDObject(gdObject, x, y) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    processSub() {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    processMotionSub(motionGestureEvent, lastMotionGestureInput) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    processArraySub(gameLayerArray) {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    processC() {
        Fiber.abort(JR.exception("RuntimeException", null))
    }
    

    getReturnValue() {
        return NullUtil.getInstance().NULL_OBJECT
    }
    

    getName() {
        return _name
    }
}

import "../../../../org/allbinary/game/input/event/GameKeyEvent" for GameKeyEvent
import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/thread/NullRunnable" for NullRunnable
import "./GDNodeStatsFactory" for GDNodeStatsFactory

