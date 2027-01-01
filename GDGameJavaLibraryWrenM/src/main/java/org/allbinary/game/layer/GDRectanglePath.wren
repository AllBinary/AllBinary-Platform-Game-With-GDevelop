// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException, IllegalStateException

// Clockwise phase follows the four edge durations, with a movable origin. 
class GDRectanglePath is JObject {
  javaClassName { "org.allbinary.game.layer.GDRectanglePath" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDRectanglePath.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  left { _left }
  left=(value) { _left = value }
  right { _right }
  right=(value) { _right = value }
  top { _top }
  top=(value) { _top = value }
  bottom { _bottom }
  bottom=(value) { _bottom = value }
  horizontal { _horizontal }
  horizontal=(value) { _horizontal = value }
  vertical { _vertical }
  vertical=(value) { _vertical = value }
  progress { _progress }
  progress=(value) { _progress = value }
  easing { _easing }
  easing=(value) { _easing = value }
  previousX { _previousX }
  previousX=(value) { _previousX = value }
  previousY { _previousY }
  previousY=(value) { _previousY = value }
  clockwise { _clockwise }
  clockwise=(value) { _clockwise = value }

  initZeroes_GDRectanglePath() {
    _left = 0.0
    _right = 0.0
    _top = 0.0
    _bottom = 0.0
    _horizontal = 0.0
    _vertical = 0.0
    _progress = 0.0
    _easing = null
    _previousX = 0
    _previousY = 0
    _clockwise = false
  }
  initFields_GDRectanglePath() {
        
        
        
        
        
        
        
        _easing = ""
        
        
        
  }
    
    construct new() {
    initZeroes_GDRectanglePath()
        super()
        initFields_GDRectanglePath()
    }
    
    construct new(layer, width, height, horizontal, vertical, clockwise, corner, easing) {
    initZeroes_GDRectanglePath()
        super()
        initFields_GDRectanglePath()
        _previousX = layer.getXP()
        _previousY = layer.getYP()
        _left = (_previousX - ((corner.contains("right") ? width : 0)))
        _top = (_previousY - ((corner.startsWith("Bottom") ? height : 0)))
        _right = (_left + width)
        _bottom = (_top + height)
        _horizontal = JR.dmax(0.001, horizontal)
        _vertical = JR.dmax(0.001, vertical)
        _clockwise = clockwise
        _easing = easing
        this.corner(corner)
    }
    

    duration() {
        return (2 * ((_horizontal + _vertical)))
    }
    

    nearestCorner(x, y) {
        var rightSide = (((_right - x)).abs < ((_left - x)).abs)
        var bottomSide = (((_bottom - y)).abs < ((_top - y)).abs)
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"))
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner"))
        }
    }
    

    corner(corner) {
        var jswitch0 = corner
        if (jswitch0 == "Top-right corner") {
                _progress = (_horizontal / this.duration())
                
        } else if (jswitch0 == "Bottom-right corner") {
                _progress = 0.5
                
        } else if (jswitch0 == "Bottom-left corner") {
                _progress = (0.5 + (_horizontal / this.duration()))
                
        } else {
                _progress = 0
        }
    }
    

    edge() {
        var t = (_progress * this.duration())
        if ((t < _horizontal)) {
            return 0
        }
        if ((t < (_horizontal + _vertical))) {
            return 1
        }
        if ((t < ((2 * _horizontal) + _vertical))) {
            return 2
        }
        return 3
    }
    

    matches(condition) {
        var edge = this.edge()
        var moving = JR.irem((JR.i32(edge + ((_clockwise ? 0 : 2)))), 4)
        var jswitch1 = condition
        if (jswitch1 == "IsMovingClockwise") {
                return _clockwise
        } else if (jswitch1 == "IsMovingRight") {
                return (moving == 0)
        } else if (jswitch1 == "IsMovingDown") {
                return (moving == 1)
        } else if (jswitch1 == "IsMovingLeft") {
                return (moving == 2)
        } else if (jswitch1 == "IsMovingUp") {
                return (moving == 3)
        } else if (jswitch1 == "IsOnTop") {
                return (edge == 0)
        } else if (jswitch1 == "IsOnRight") {
                return (edge == 1)
        } else if (jswitch1 == "IsOnBottom") {
                return (edge == 2)
        } else if (jswitch1 == "IsOnLeft") {
                return (edge == 3)
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", condition))
        }
    }
    

    value(property) {
        var jswitch2 = property
        if (jswitch2 == "HorizontalEdgeDuration") {
                return _horizontal
        } else if (jswitch2 == "VerticalEdgeDuration") {
                return _vertical
        } else if (jswitch2 == "Left") {
                return _left
        } else if (jswitch2 == "Right") {
                return _right
        } else if (jswitch2 == "Top") {
                return _top
        } else if (jswitch2 == "Bottom") {
                return _bottom
        } else if (jswitch2 == "Width") {
                return (_right - _left)
        } else if (jswitch2 == "Height") {
                return (_bottom - _top)
        } else if (jswitch2 == "LoopDuration") {
                return this.duration()
        } else if (jswitch2 == "CurrentTime") {
                return (_progress * this.duration())
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", property))
        }
    }
    

    toggle() {
        _clockwise = !_clockwise
    }
    

    set(property, value) {
        var jswitch3 = property
        if (jswitch3 == "SetLeft") {
                _left = value
                
        } else if (jswitch3 == "SetRight") {
                _right = value
                
        } else if (jswitch3 == "SetTop") {
                _top = value
                
        } else if (jswitch3 == "SetBottom") {
                _bottom = value
                
        } else if (jswitch3 == "SetHorizontalEdgeDuration") {
                _horizontal = JR.dmax(0.001, value)
                
        } else if (jswitch3 == "SetVerticalEdgeDuration") {
                _vertical = JR.dmax(0.001, value)
                
        } else {
                Fiber.abort(JR.exception("IllegalArgumentException", property))
        }
    }
    

    ease(t) {
        if (JR.objectEquals("easeInOutSine", _easing)) {
            return (((1 - ((Math.PI * t)).cos)) * 0.5)
        }
        if (JR.objectEquals("easeInOutBack", _easing)) {
            var s = (1.70158 * 1.525)
            var x = ((t < 0.5) ? (2 * t) : ((2 * t) - 2))
            return ((t < 0.5) ? (((x * x) * (((((s + 1)) * x) - s))) / 2) : (((((x * x) * (((((s + 1)) * x) + s))) + 2)) / 2))
        }
        if (JR.objectEquals("easeInOutQuad", _easing)) {
            return ((t < 0.5) ? ((2 * t) * t) : (1 - ((2 * ((1 - t))) * ((1 - t)))))
        }
        return t
    }
    

    step(layer, millis) {
        if ((this == GDRectanglePath.EMPTY)) {
            return
        }
        var dx = JR.i32(layer.getXP() - _previousX)
        var dy = JR.i32(layer.getYP() - _previousY)
        _left = (_left + dx)
        _right = (_right + dx)
        _top = (_top + dy)
        _bottom = (_bottom + dy)
        var time = (this.duration() * _progress)
        var edge = this.edge()
        var x = _left
        var y = _top
        var width = (_right - _left)
        var height = (_bottom - _top)
        var jswitch4 = edge
        if (jswitch4 == 0) {
                x = (x + (width * this.ease((time / _horizontal))))
                
        } else if (jswitch4 == 1) {
                x = _right
                y = (y + (height * this.ease((((time - _horizontal)) / _vertical))))
                
        } else if (jswitch4 == 2) {
                y = _bottom
                x = (_right - (width * this.ease(((((time - _horizontal) - _vertical)) / _horizontal))))
                
        } else if (jswitch4 == 3) {
                y = (_bottom - (height * this.ease(((((time - (2 * _horizontal)) - _vertical)) / _vertical))))
                
        } else {
                Fiber.abort(JR.exception("IllegalStateException", null))
        }
        _previousX = JR.i32(JR.round(x))
        _previousY = JR.i32(JR.round(y))
        layer.gdObject.setX(_previousX)
        layer.gdObject.setY(_previousY)
        layer.updatePosition()
        _progress = (_progress + (JR.lmul(((_clockwise ? 1 : -1)), millis) / ((1000 * this.duration()))))
        _progress = (_progress - (_progress).floor)
    }
}

import "../../../../java/lang/Math" for Math

