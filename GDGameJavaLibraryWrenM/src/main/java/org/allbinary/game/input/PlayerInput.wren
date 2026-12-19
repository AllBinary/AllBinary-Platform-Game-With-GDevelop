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
// package org.allbinary.game.input

import "../../../../allbinary_java" for JObject, JException, JR
import "./PlayerGameInput" for PlayerGameInput

class PlayerInput is PlayerGameInput {
  javaClassName { "org.allbinary.game.input.PlayerInput" }

  keyEventList { _keyEventList }
  keyEventList=(value) { _keyEventList = value }
  removalKeyEventList { _removalKeyEventList }
  removalKeyEventList=(value) { _removalKeyEventList = value }

  initZeroes_PlayerInput() {
    _keyEventList = null
    _removalKeyEventList = null
  }
  initFields_PlayerInput() {
        
        
  }
    
    construct new(keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId) {
    initZeroes_PlayerInput()
        super(gameKeyEventList, removalGameKeyEventList, playerInputId)
        initFields_PlayerInput()
        _keyEventList = keyEventList
        _removalKeyEventList = removalKeyEventList
    }
    

    onDownKey(keyInteger) {
        if ((JR.intValue(keyInteger) > 0)) {
            this.addKey(keyInteger)
        } else {
        }
    }
    

    onUpKeyEvent(keyInteger) {
        if ((JR.intValue(keyInteger) > 0)) {
            this.addKeyForRemoval(keyInteger)
        } else {
        }
    }
    

    addKey(keyInteger) {
        if ((this.isRemoveDuplicateKeyPresses && _keyEventList.contains(keyInteger))) {
            return
        }
        if ((keyInteger != null)) {
            _keyEventList.add(keyInteger)
        } else {
            this.logUtil.putF("Danger Passed Null KeyEvent", this, this.commonStrings.ADD)
        }
    }
    

    addKeyForRemoval(keyInteger) {
        _removalKeyEventList.add(keyInteger)
    }
    

    isKeyForRemoval(keyInteger) {
        return _removalKeyEventList.contains(keyInteger)
    }
    

    clear() {
        super.clear()
        _keyEventList.clear()
    }
    

    removeNonAIInputGameKeyEvents() {
        super.removeNonAIInputGameKeyEvents()
        var list = _keyEventList
        if (true) {
            var index = list.size()
            var jfirst = true
            while (true) {
                jfirst = false
                if (!((Fn.new {
index = JR.i32(index - 1)
return index
}.call() >= 0))) break
            list.removeAt(index)
            }
        }
    }
    

    update() {
        super.update()
        var removeList = _removalKeyEventList
        var list = _keyEventList
        var size = removeList.size()
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            var anyType = removeList.objectArray[index]
            if (true) {
                var index2 = list.size()
                var jfirst = true
                while (true) {
                    jfirst = false
                    if (!((Fn.new {
index2 = JR.i32(index2 - 1)
return index2
}.call() >= 0))) break
                if ((list.objectArray[index2] == anyType)) {
                    list.removeAt(index2)
                }
                }
            }
            }
        }
        removeList.clear()
    }
}


