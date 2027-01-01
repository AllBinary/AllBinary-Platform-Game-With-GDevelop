// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Score and retry controls for the GameOverDialog extension. 
class GDGameOverDialog is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGameOverDialog" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDGameOverDialog.new("", "", "", 0, List.filled(0, 0))
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  header { _header }
  header=(value) { _header = value }
  highScore { _highScore }
  highScore=(value) { _highScore = value }
  retry { _retry }
  retry=(value) { _retry = value }
  maximum { _maximum }
  maximum=(value) { _maximum = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  ready { _ready }
  ready=(value) { _ready = value }
  scoreLabel { _scoreLabel }
  scoreLabel=(value) { _scoreLabel = value }
  challenge { _challenge }
  challenge=(value) { _challenge = value }

  initZeroes_GDGameOverDialog() {
    _header = null
    _highScore = null
    _retry = null
    _maximum = 0
    _bounds = null
    _ready = false
    _scoreLabel = null
    _challenge = null
  }
  initFields_GDGameOverDialog() {
        
        
        
        
        
        
        _scoreLabel = ""
        _challenge = ""
  }
    
    construct new(header, highScore, retry, maximum, bounds) {
    initZeroes_GDGameOverDialog()
        super()
        initFields_GDGameOverDialog()
        _header = header
        _highScore = highScore
        _retry = retry
        _maximum = maximum
        _bounds = bounds
    }
    

    reset() {
        _ready = false
    }
    

    setScore(score) {
        _scoreLabel = JR.str("You got " + JR.str(score)) + " points!"
        _challenge = ((score < _maximum) ? JR.str("Can you get " + JR.str(_maximum)) + " points?" : _highScore)
        _ready = true
    }
    

    retryClicked(state, layer) {
        return ((_ready && layer.isVisible()) && (state.titleHit(layer, _bounds) == 0))
    }
    

    paint(graphics, x, y, width, height) {
        if (((((!_ready || (width <= 0)) || (height <= 0)) || (_bounds[0] <= 0)) || (_bounds[1] <= 0))) {
            return
        }
        var font = graphics.getFont()
        var color = graphics.getColor()
        var jerror0 = Fiber.new {
            var center = JR.i32(x + JR.idiv(width, 2))
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, (12).max(JR.idiv(height, 11))))
            GDSettingsDialog.center(graphics, _header, center, JR.i32(y + JR.idiv(height, 4)))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, (10).max(JR.idiv(height, 16))))
            GDSettingsDialog.center(graphics, _scoreLabel, center, JR.i32(y + JR.idiv(JR.imul(height, 2), 5)))
            GDSettingsDialog.center(graphics, _challenge, center, JR.i32(y + JR.idiv(JR.imul(height, 3), 5)))
            var left = JR.i32(x + JR.idiv(JR.imul(_bounds[2], width), _bounds[0]))
            var top = JR.i32(y + JR.idiv(JR.imul(_bounds[3], height), _bounds[1]))
            var w = JR.idiv(JR.imul(_bounds[4], width), _bounds[0])
            var h = JR.idiv(JR.imul(_bounds[5], height), _bounds[1])
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog.center(graphics, _retry, JR.i32(left + JR.idiv(w, 2)), JR.i32(top + JR.idiv(h, 2)))
        }.try()
        if (true) {
            graphics.setFont(font)
            graphics.setColor(color)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
}

import "../../../../javax/microedition/lcdui/Font" for Font
import "./GDSettingsDialog" for GDSettingsDialog

