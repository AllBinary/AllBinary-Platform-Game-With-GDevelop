// Generated Code Do Not Modify
// package org.allbinary.game.layer.form

import "../../../../../allbinary_java" for JObject, JException, JR
import "../../../../../org/allbinary/game/layer/GDAnimationBehaviorBase" for GDAnimationBehaviorBase

class GDItemAnimationBehavior is GDAnimationBehaviorBase {
  javaClassName { "org.allbinary.game.layer.form.GDItemAnimationBehavior" }

  gameKeyFactory { _gameKeyFactory }
  gameKeyFactory=(value) { _gameKeyFactory = value }
  hasFocus { _hasFocus }
  hasFocus=(value) { _hasFocus = value }

  initZeroes_GDItemAnimationBehavior() {
    _gameKeyFactory = null
    _hasFocus = false
  }
  initFields_GDItemAnimationBehavior() {
        _gameKeyFactory = GameKeyFactory.getInstance()
        
  }

  construct new() {
    initZeroes_GDItemAnimationBehavior()
    super()
    initFields_GDItemAnimationBehavior()
  }
    

    select(gameKey, keyCode) {
        return 0
    }
    

    onMotionGestureEvent(motionGestureEvent) {
    }
    

    keyPressed(keyCode) {
    }
    

    isFocusable() {
        return true
    }
    

    setFocus(hasFocus) {
        _hasFocus = hasFocus
    }
    

    hasFocus() {
        return _hasFocus
    }
    

    traverse(gameKeyCode, top, bottom, action) {
        return 0
    }
}

import "../../../../../org/allbinary/game/input/GameKeyFactory" for GameKeyFactory

