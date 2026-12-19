/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

class GDGameInputProcessor is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGameInputProcessor" }

  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  gameInputStrings { _gameInputStrings }
  gameInputStrings=(value) { _gameInputStrings = value }
  gameKeyEventList { _gameKeyEventList }
  gameKeyEventList=(value) { _gameKeyEventList = value }
  removalGameKeyEventList { _removalGameKeyEventList }
  removalGameKeyEventList=(value) { _removalGameKeyEventList = value }
  keyEventList { _keyEventList }
  keyEventList=(value) { _keyEventList = value }
  removalKeyEventList { _removalKeyEventList }
  removalKeyEventList=(value) { _removalKeyEventList = value }
  playerGameInput { _playerGameInput }
  playerGameInput=(value) { _playerGameInput = value }

  initZeroes_GDGameInputProcessor() {
    _logUtil = null
    _gameInputStrings = null
    _gameKeyEventList = null
    _removalGameKeyEventList = null
    _keyEventList = null
    _removalKeyEventList = null
    _playerGameInput = null
  }
  initFields_GDGameInputProcessor() {
        _logUtil = LogUtil.getInstance()
        _gameInputStrings = GameInputStrings.getInstance()
        _gameKeyEventList = BasicArrayListD.new()
        _removalGameKeyEventList = BasicArrayListD.new()
        _keyEventList = BasicArrayListD.new()
        _removalKeyEventList = BasicArrayListD.new()
        _playerGameInput = PlayerInput.new(_keyEventList, _removalKeyEventList, _gameKeyEventList, _removalGameKeyEventList, 0)
  }

  construct new() {
    initZeroes_GDGameInputProcessor()
    super()
    initFields_GDGameInputProcessor()
  }
    

    process(allbinaryLayerManager, specialAnimation) {
        if ((specialAnimation == SpecialAnimation.getInstance())) {
            return
        }
        var globals = (specialAnimation).getGlobals()
        var gameKeyEvent = null
        var size = _gameKeyEventList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            gameKeyEvent = _gameKeyEventList.get(index)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processEvent(allbinaryLayerManager, gameKeyEvent)
            }
        }
        var size2 = _removalGameKeyEventList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size2))) break
            gameKeyEvent = _removalGameKeyEventList.get(index)
            globals.inputProcessorArray[gameKeyEvent.getKey()].processReleasedEvent(allbinaryLayerManager, gameKeyEvent)
            }
        }
        var keyAsInteger = null
        var size3 = _keyEventList.size()
        if ((size3 > 0)) {
            keyAsInteger = _keyEventList.get(0)
            globals.anyKeyProcessorArray[0].process(allbinaryLayerManager, keyAsInteger)
        }
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size3))) break
            keyAsInteger = _keyEventList.get(index)
            globals.unmappedInputProcessorArray[JR.intValue(keyAsInteger)].process(allbinaryLayerManager, keyAsInteger)
            }
        }
        var size4 = _removalKeyEventList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size4))) break
            keyAsInteger = _removalKeyEventList.get(index)
            globals.unmappedInputProcessorArray[JR.intValue(keyAsInteger)].processReleased(allbinaryLayerManager, keyAsInteger)
            }
        }
        this.processInput(allbinaryLayerManager)
    }
    

    processInput(allbinaryLayerManager) {
        var jerror0 = Fiber.new {
            _playerGameInput.update()
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            var commonStrings = CommonStrings.getInstance()
            _logUtil.putF(commonStrings.EXCEPTION, this, _gameInputStrings.PROCESS_INPUT)
        }
    }
    

    getPlayerGameInput() {
        return _playerGameInput
    }
    

    getGameKeyEventList() {
        return _gameKeyEventList
    }
}

import "../../../../org/allbinary/animation/special/SpecialAnimation" for SpecialAnimation
import "../../../../org/allbinary/game/input/GameInputStrings" for GameInputStrings
import "../../../../org/allbinary/game/input/PlayerInput" for PlayerInput
import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD

