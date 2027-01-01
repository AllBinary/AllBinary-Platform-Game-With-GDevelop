// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Tracks the drag preview independently of the committed selection. 
class GDRtsSelection is JObject {
  javaClassName { "org.allbinary.game.canvas.GDRtsSelection" }

  selected { _selected }
  selected=(value) { _selected = value }
  preview { _preview }
  preview=(value) { _preview = value }
  startX { _startX }
  startX=(value) { _startX = value }
  startY { _startY }
  startY=(value) { _startY = value }
  dragging { _dragging }
  dragging=(value) { _dragging = value }
  additive { _additive }
  additive=(value) { _additive = value }
  subtractive { _subtractive }
  subtractive=(value) { _subtractive = value }

  initZeroes_GDRtsSelection() {
    _selected = null
    _preview = null
    _startX = 0
    _startY = 0
    _dragging = false
    _additive = false
    _subtractive = false
  }
  initFields_GDRtsSelection() {
        _selected = HashSet.new()
        _preview = HashSet.new()
        
        
        
        
        
  }

  construct new() {
    initZeroes_GDRtsSelection()
    super()
    initFields_GDRtsSelection()
  }
    

    reset() {
        _selected.clear()
        _preview.clear()
        _dragging = false
    }
    

    contains(unit, pending) {
        return ((pending ? _preview : _selected)).contains(unit)
    }
    

    update(state, units, painter, x, y, button, add, subtract, color) {
        painter.control().beginFrame()
        var pressed = state.pointerDown(button)
        if ((pressed && !_dragging)) {
            _dragging = true
            _startX = x
            _startY = y
            _additive = state.held(add)
            _subtractive = state.held(subtract)
            if ((!_additive && !_subtractive)) {
                _selected.clear()
            }
        }
        if (!_dragging) {
            return
        }
        var left = (_startX).min(x)
        var right = (_startX).max(x)
        var top = (_startY).min(y)
        var bottom = (_startY).max(y)
        var box = ((left != right) && (top != bottom))
        if ((pressed && box)) {
            painter.control().rectangle(left, top, right, bottom, color)
        }
        _preview.clear()
        for (unit in JR.iterable(units)) {
            if (unit.isDestroyed()) {
                _selected.remove(unit)
                continue
            }
            var anyType = unit.gdObject
            var centerX = JR.i32(anyType.CenterX() - unit.spriteOriginX())
            var centerY = JR.i32(anyType.CenterY() - unit.spriteOriginY())
            var contains = (box ? ((((centerX >= left) && (centerX <= right)) && (centerY >= top)) && (centerY <= bottom)) : unit.pathContains(x, y))
            if (contains) {
                _preview.add(unit)
            }
        }
        if (!pressed) {
            if (_subtractive) {
                _selected.removeAll(_preview)
            } else {
                _selected.addAll(_preview)
            }
            _preview.clear()
            _dragging = false
        }
    }
}

import "../../../../java/util/HashSet" for HashSet

