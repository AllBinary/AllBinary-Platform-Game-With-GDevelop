// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Selection and hit areas for a sprite-backed GDevelop title menu. 
class GDTitleMenu is JObject {
  javaClassName { "org.allbinary.game.canvas.GDTitleMenu" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDTitleMenu.new(false, false, List.filled(0, null), List.filled(0, 0))
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  horizontal { _horizontal }
  horizontal=(value) { _horizontal = value }
  keyboard { _keyboard }
  keyboard=(value) { _keyboard = value }
  names { _names }
  names=(value) { _names = value }
  disabled { _disabled }
  disabled=(value) { _disabled = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  selected { _selected }
  selected=(value) { _selected = value }
  clicked { _clicked }
  clicked=(value) { _clicked = value }
  lastFrame { _lastFrame }
  lastFrame=(value) { _lastFrame = value }
  focused { _focused }
  focused=(value) { _focused = value }
  initialized { _initialized }
  initialized=(value) { _initialized = value }
  initialVisibility { _initialVisibility }
  initialVisibility=(value) { _initialVisibility = value }

  initZeroes_GDTitleMenu() {
    _horizontal = false
    _keyboard = false
    _names = null
    _disabled = null
    _bounds = null
    _selected = 0
    _clicked = null
    _lastFrame = 0
    _focused = false
    _initialized = false
    _initialVisibility = false
  }
  initFields_GDTitleMenu() {
        
        
        
        
        
        
        _clicked = ""
        _lastFrame = -1
        
        
        
  }
    
    construct new(horizontal, keyboard, names, bounds) {
    initZeroes_GDTitleMenu()
        super()
        initFields_GDTitleMenu()
        _horizontal = horizontal
        _keyboard = keyboard
        _names = names
        _disabled = List.filled(names.count, false)
        _bounds = bounds
    }
    

    clicked() {
        return _clicked
    }
    

    move(step) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _names.count))) break
            _selected = JR.irem((JR.i32(JR.i32(_selected + step) + _names.count)), _names.count)
            if (!_disabled[_selected]) {
                break
            }
            }
        }
    }
    

    enable(name, enabled) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _names.count))) break
            if (JR.objectEquals(_names[i], name)) {
                _disabled[i] = !enabled
                if ((!enabled && (_selected == i))) {
                    this.move(1)
                }
            }
            }
        }
    }
    

    show(layer, visible) {
        if (!_initialized) {
            _initialVisibility = visible
            _initialized = true
        }
        layer.setVisible(visible)
        _clicked = ""
        _focused = false
        _selected = 0
        if (((_disabled.count > 0) && _disabled[0])) {
            this.move(1)
        }
    }
    

    reset(layer) {
        _lastFrame = -1
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _disabled.count))) break
            _disabled[i] = false
            }
        }
        this.show(layer, _initialVisibility)
    }
    

    input(state, layer) {
        if ((!layer.isVisible() || (_names.count == 0))) {
            return false
        }
        if ((_lastFrame == state.frameIndex())) {
            return !_clicked.isEmpty
        }
        _lastFrame = state.frameIndex()
        _clicked = ""
        var hit = state.titleHit(layer, _bounds)
        if (((hit >= 0) && !_disabled[hit])) {
            _selected = hit
            _focused = true
            _clicked = _names[hit]
        } else if (_keyboard) {
            var next = (state.justPressed((_horizontal ? "Right" : "Down")) || state.justPressed((_horizontal ? "d" : "s")))
            var previous = (state.justPressed((_horizontal ? "Left" : "Up")) || state.justPressed((_horizontal ? "a" : "w")))
            if ((next || previous)) {
                this.move((next ? 1 : -1))
                _focused = true
            }
            if ((!_disabled[_selected] && ((state.justPressed("Return") || state.justPressed("Space"))))) {
                _clicked = _names[_selected]
            }
        }
        return !_clicked.isEmpty
    }
    

    paint(graphics, x, y) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _names.count))) break
            var index = JR.i32(2 + JR.imul(4, i))
            var left = JR.i32(x + _bounds[index])
            var top = JR.i32(y + _bounds[JR.i32(index + 1)])
            var width = _bounds[JR.i32(index + 2)]
            var height = _bounds[JR.i32(index + 3)]
            if (_disabled[i]) {
                graphics.setColor(0x393939)
                if (true) {
                    var row = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            row = JR.i32(row + 3)
                        }
                        jfirst = false
                        if (!((row < height))) break
                    graphics.fillRect(left, JR.i32(top + row), width, 1)
                    }
                }
            } else if ((_focused && (i == _selected))) {
                graphics.setColor(0xffffff)
                graphics.drawRect(JR.i32(left - 2), JR.i32(top - 2), JR.i32(width + 3), JR.i32(height + 3))
            }
            }
        }
    }
}


