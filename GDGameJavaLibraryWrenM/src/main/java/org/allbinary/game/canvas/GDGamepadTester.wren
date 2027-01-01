// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Passive GamepadTester row. Only the local input adapter updates controller state. 
class GDGamepadTester is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGamepadTester" }

    static NONE {
    if (__NONE_set == null) {
      __NONE_set = true
      __NONE = List.filled(0, null)
    }
    return __NONE
  }
  static NONE=(value) {
    __NONE_set = true
    __NONE = value
  }
    static CELL { 100 }
    static MARKER { 16 }
    static TRAVEL { 34 }
    static WHITE { 0xffffff }
  state { _state }
  state=(value) { _state = value }
  controls { _controls }
  controls=(value) { _controls = value }
  sceneWidth { _sceneWidth }
  sceneWidth=(value) { _sceneWidth = value }
  sceneHeight { _sceneHeight }
  sceneHeight=(value) { _sceneHeight = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  player { _player }
  player=(value) { _player = value }

  initZeroes_GDGamepadTester() {
    _state = null
    _controls = null
    _sceneWidth = 0
    _sceneHeight = 0
    _width = 0
    _height = 0
    _player = 0
  }
  initFields_GDGamepadTester() {
        
        _controls = ArrayList.new()
        
        
        
        
        
  }
    
    construct new(state, player, specs, width, height, sceneWidth, sceneHeight) {
    initZeroes_GDGamepadTester()
        super()
        initFields_GDGamepadTester()
        _state = state
        _player = player
        _width = width
        _height = height
        _sceneWidth = sceneWidth
        _sceneHeight = sceneHeight
        for (spec in JR.iterable(specs)) {
            if (((spec.count == 5) && !spec[2].isEmpty)) {
                _controls.add(GDGamepadTester_Control.new(state, spec))
            }
        }
    }
    

    connected() {
        return !_state.gamepadType(_player).isEmpty()
    }
    

    direction() {
        if (_state.buttonHeld(_player, "Right")) {
            return "Right"
        }
        if (_state.buttonHeld(_player, "Left")) {
            return "Left"
        }
        if (_state.buttonHeld(_player, "Down")) {
            return "Down"
        }
        if (_state.buttonHeld(_player, "Up")) {
            return "Up"
        }
        return "Default"
    }
    

    offset(right, vertical) {
        return JR.roundf((GDGamepadTester.TRAVEL * _state.axisValue(_player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal"))))
    }
    

    draw(graphics, control, left, top, scale, alpha, direction) {
        if ((JR.objectEquals("Dpad", control.name) && !JR.objectEquals(direction, control.frame))) {
            return
        }
        var down = _state.buttonHeld(_player, control.button)
        var x = control.x
        var y = control.y
        var w = GDGamepadTester.CELL
        var h = GDGamepadTester.CELL
        if (JR.objectEquals("Cursor", control.frame)) {
            var right = JR.objectEquals("RightStick", control.name)
            w = GDGamepadTester.MARKER
            h = GDGamepadTester.MARKER
            x = JR.i32(x + JR.i32(JR.idiv((JR.i32(GDGamepadTester.CELL - w)), 2) + this.offset(right, false)))
            y = JR.i32(y + JR.i32(JR.idiv((JR.i32(GDGamepadTester.CELL - h)), 2) + this.offset(right, true)))
        } else if (JR.objectEquals("Bar", control.frame)) {
            if (!down) {
                return
            }
            x = JR.i32(x + 14)
            y = JR.i32(y + 90)
            w = 72
            h = 6
        }
        var screenX = JR.i32(left + JR.i32(JR.round((x * scale))))
        var screenY = JR.i32(top + JR.i32(JR.round((y * scale))))
        var screenW = JR.i32(JR.round((w * scale)))
        var screenH = JR.i32(JR.round((h * scale)))
        if ((down && !JR.objectEquals("Bar", control.frame))) {
            graphics.setColor(0xfff7bd53)
            graphics.fillRect(screenX, screenY, screenW, screenH)
        }
        if ((((alpha == 255) && (screenW == control.image.getSource().getWidth())) && (screenH == control.image.getSource().getHeight()))) {
            graphics.drawImage(control.image.getSource(), screenX, screenY, JR.or(Graphics.LEFT, Graphics.TOP))
        } else {
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, JR.or(JR.shl(alpha, 24), GDGamepadTester.WHITE))
        }
    }
    

    paint(graphics, layer, x, y) {
        var alpha = JR.d2i(layer.gdObject.opacity)
        if ((alpha <= 0)) {
            return
        }
        var availableWidth = graphics.getClipWidth()
        var availableHeight = graphics.getClipHeight()
        var scale = (((((_sceneWidth > 0) && (_sceneHeight > 0)) && (availableWidth > 0)) && (availableHeight > 0)) ? JR.dmin(1.0, JR.dmin((availableWidth / _sceneWidth), (availableHeight / _sceneHeight))) : 1)
        var left = JR.i32(JR.round((x * scale)))
        var top = JR.i32(JR.round((y * scale)))
        var oldColor = graphics.getColor()
        var oldFont = graphics.getFont()
        var jerror0 = Fiber.new {
            var online = this.connected()
            graphics.setColor((online ? 0xff404040 : 0xff292929))
            graphics.fillRect(left, top, JR.i32(JR.round((_width * scale))), JR.i32(JR.round((_height * scale))))
            var direction = this.direction()
            for (control in JR.iterable(_controls)) {
                this.draw(graphics, control, left, top, scale, alpha, direction)
            }
            var center = JR.i32(left + JR.i32(JR.round((65 * scale))))
            graphics.setColor((online ? 0xffe4e4e4 : 0xff989898))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, (12).max(JR.d2i(((46 * scale))))))
            graphics.drawString("P" + JR.str(_player), center, JR.i32(top + JR.d2i(((53 * scale)))), JR.or(Graphics.HCENTER, Graphics.TOP))
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, (9).max(JR.d2i(((16 * scale))))))
            graphics.drawString((online ? "Connected" : "Disconnected"), center, JR.i32(top + JR.d2i(((123 * scale)))), JR.or(Graphics.HCENTER, Graphics.TOP))
        }.try()
        if (true) {
            graphics.setFont(oldFont)
            graphics.setColor(oldColor)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../javax/microedition/lcdui/Font" for Font
import "../../../../javax/microedition/lcdui/Graphics" for Graphics

class GDGamepadTester_Control is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGamepadTester_Control" }

  name { _name }
  name=(value) { _name = value }
  frame { _frame }
  frame=(value) { _frame = value }
  button { _button }
  button=(value) { _button = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  image { _image }
  image=(value) { _image = value }

  initZeroes_GDGamepadTester_Control() {
    _name = null
    _frame = null
    _button = null
    _x = 0
    _y = 0
    _image = null
  }
  initFields_GDGamepadTester_Control() {
            
            
            
            
            
            
  }
        
        construct new(state, spec) {
    initZeroes_GDGamepadTester_Control()
        super()
        initFields_GDGamepadTester_Control()
            _name = spec[0]
            _frame = spec[1]
            _image = state.worldImage(spec[2])[0]
            _x = JR.d2i(JR.parseDouble(spec[3]))
            _y = JR.d2i(JR.parseDouble(spec[4]))
            if (_name.endsWith("_Button")) {
                _button = JR.substring(_name, 0, JR.i32(JR.length(_name) - 7))
            } else if (JR.objectEquals("LeftTrigger", _name)) {
                _button = "LT"
            } else if (JR.objectEquals("RightTrigger", _name)) {
                _button = "RT"
            } else {
                _button = _name
            }
        }
}

