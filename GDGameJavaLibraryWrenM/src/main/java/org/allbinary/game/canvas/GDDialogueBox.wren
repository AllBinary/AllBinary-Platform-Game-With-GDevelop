// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Local queued dialogue and choices. The event sheet owns the results of each choice. 
class GDDialogueBox is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDialogueBox" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDDialogueBox.new(0, false, false, false, false, false, false, false, "", 0, List.filled(0, 0))
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
    static WIDTH { 0 }
    static HEIGHT { 1 }
    static BODY_LEFT { 2 }
    static BODY_TOP { 3 }
    static BODY_WIDTH { 4 }
    static FULL_LEFT { 5 }
    static BUTTON_WIDTH { 6 }
    static BUTTON_HEIGHT { 7 }
    static SIDE_MARGIN { 8 }
    static MINIMUM_WIDTH { 9 }
    static GAP { 10 }
  lines { _lines }
  lines=(value) { _lines = value }
  ids { _ids }
  ids=(value) { _ids = value }
  labels { _labels }
  labels=(value) { _labels = value }
  starts { _starts }
  starts=(value) { _starts = value }
  ends { _ends }
  ends=(value) { _ends = value }
  initialSpeed { _initialSpeed }
  initialSpeed=(value) { _initialSpeed = value }
  openOnAdd { _openOnAdd }
  openOnAdd=(value) { _openOnAdd = value }
  anywhere { _anywhere }
  anywhere=(value) { _anywhere = value }
  initialPause { _initialPause }
  initialPause=(value) { _initialPause = value }
  escape { _escape }
  escape=(value) { _escape = value }
  initialPortrait { _initialPortrait }
  initialPortrait=(value) { _initialPortrait = value }
  closeAtEnd { _closeAtEnd }
  closeAtEnd=(value) { _closeAtEnd = value }
  controls { _controls }
  controls=(value) { _controls = value }
  widthMode { _widthMode }
  widthMode=(value) { _widthMode = value }
  spacing { _spacing }
  spacing=(value) { _spacing = value }
  style { _style }
  style=(value) { _style = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  current { _current }
  current=(value) { _current = value }
  focused { _focused }
  focused=(value) { _focused = value }
  speed { _speed }
  speed=(value) { _speed = value }
  revealed { _revealed }
  revealed=(value) { _revealed = value }
  priorScale { _priorScale }
  priorScale=(value) { _priorScale = value }
  open { _open }
  open=(value) { _open = value }
  pause { _pause }
  pause=(value) { _pause = value }
  portrait { _portrait }
  portrait=(value) { _portrait = value }
  pendingClose { _pendingClose }
  pendingClose=(value) { _pendingClose = value }
  layoutDirty { _layoutDirty }
  layoutDirty=(value) { _layoutDirty = value }
  picked { _picked }
  picked=(value) { _picked = value }
  inputFrame { _inputFrame }
  inputFrame=(value) { _inputFrame = value }
  openedFrame { _openedFrame }
  openedFrame=(value) { _openedFrame = value }
  pickedFrame { _pickedFrame }
  pickedFrame=(value) { _pickedFrame = value }
  advancedFrame { _advancedFrame }
  advancedFrame=(value) { _advancedFrame = value }
  typedFrame { _typedFrame }
  typedFrame=(value) { _typedFrame = value }
  finishedFrame { _finishedFrame }
  finishedFrame=(value) { _finishedFrame = value }

  initZeroes_GDDialogueBox() {
    _lines = null
    _ids = null
    _labels = null
    _starts = null
    _ends = null
    _initialSpeed = 0.0
    _openOnAdd = false
    _anywhere = false
    _initialPause = false
    _escape = false
    _initialPortrait = false
    _closeAtEnd = false
    _controls = false
    _widthMode = null
    _spacing = 0
    _style = null
    _bounds = null
    _current = 0
    _focused = 0
    _speed = 0.0
    _revealed = 0.0
    _priorScale = 0.0
    _open = false
    _pause = false
    _portrait = false
    _pendingClose = false
    _layoutDirty = false
    _picked = null
    _inputFrame = 0
    _openedFrame = 0
    _pickedFrame = 0
    _advancedFrame = 0
    _typedFrame = 0
    _finishedFrame = 0
  }
  initFields_GDDialogueBox() {
        _lines = ArrayList.new()
        _ids = ArrayList.new()
        _labels = ArrayList.new()
        _starts = ArrayList.new()
        _ends = ArrayList.new()
        
        
        
        
        
        
        
        
        
        
        
        _bounds = List.filled(0, 0)
        
        
        
        
        _priorScale = 1
        
        
        
        
        
        _picked = ""
        _inputFrame = -1
        _openedFrame = -1
        _pickedFrame = -1
        _advancedFrame = -1
        _typedFrame = -1
        _finishedFrame = -1
  }
    
    construct new(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style) {
    initZeroes_GDDialogueBox()
        super()
        initFields_GDDialogueBox()
        _initialSpeed = speed
        _openOnAdd = openOnAdd
        _anywhere = anywhere
        _initialPause = pause
        _escape = escape
        _initialPortrait = portrait
        _closeAtEnd = closeAtEnd
        _controls = controls
        _widthMode = widthMode
        _spacing = spacing
        _style = style
        this.reset()
    }
    

    reset() {
        this.clear()
        _open = false
        _pause = _initialPause
        _portrait = _initialPortrait
        _speed = _initialSpeed
        _inputFrame = -1
        _openedFrame = -1
        _pickedFrame = -1
        _finishedFrame = -1
        _advancedFrame = -1
        _typedFrame = -1
        _picked = ""
    }
    

    clear() {
        _lines.clear()
        _ids.clear()
        _labels.clear()
        _current = 0
        _focused = 0
        _revealed = 0
        _layoutDirty = true
        _bounds = List.filled(0, 0)
    }
    

    setPause(state, pause) {
        if ((_open && (_pause != pause))) {
            if (pause) {
                _priorScale = state.timeScale
                state.timeScale = 0
            } else {
                state.timeScale = _priorScale
            }
        }
        _pause = pause
    }
    

    setPortrait(portrait) {
        _portrait = portrait
        _layoutDirty = true
    }
    

    setSpeed(speed) {
        _speed = speed
        if ((speed <= 0)) {
            this.skip()
        }
    }
    

    open(state) {
        if ((!_open && _pause)) {
            _priorScale = state.timeScale
            state.timeScale = 0
        }
        _open = true
        _openedFrame = state.frameIndex()
        _inputFrame = _openedFrame
        _pendingClose = false
        _current = 0
        this.loadLine()
    }
    

    close(state) {
        if ((_open && _pause)) {
            state.timeScale = _priorScale
        }
        _open = false
        _pendingClose = false
    }
    

    addLine(state, speaker, body, portrait, replace) {
        if (replace) {
            this.clear()
        }
        _lines.add(GDDialogueBox_Line.new(speaker, body, portrait))
        _pendingClose = false
        if ((!_open && ((_openOnAdd || replace)))) {
            this.open(state)
        } else if ((_lines.size() == 1)) {
            this.loadLine()
        }
    }
    

    addChoice(id, label) {
        _ids.add(id)
        _labels.add(label)
        _layoutDirty = true
    }
    

    loadLine() {
        _focused = 0
        _revealed = 0
        _layoutDirty = true
        if ((_speed <= 0)) {
            this.skip()
        }
    }
    

    skip() {
        if ((_current < _lines.size())) {
            _revealed = JR.length(_lines.get(_current).body)
        }
    }
    

    typing() {
        return ((_open && (_current < _lines.size())) && (_revealed < JR.length(_lines.get(_current).body)))
    }
    

    waiting() {
        return (((_open && !this.typing()) && (JR.i32(_current + 1) == _lines.size())) && !_ids.isEmpty())
    }
    

    isOpen() {
        return _open
    }
    

    finished(frame) {
        return (_finishedFrame == frame)
    }
    

    advanced(frame) {
        return (_advancedFrame == frame)
    }
    

    typed(frame) {
        return (_typedFrame == frame)
    }
    

    chose(frame) {
        return (_pickedFrame == frame)
    }
    

    picked(frame) {
        return (this.chose(frame) ? _picked : "")
    }
    

    focusedChoice() {
        return (this.waiting() ? _ids.get(_focused) : "")
    }
    

    speaker() {
        return (_lines.isEmpty() ? "" : _lines.get(_current).speaker)
    }
    

    portrait() {
        return (_lines.isEmpty() ? "" : _lines.get(_current).portrait)
    }
    

    lineIndex() {
        return _current
    }
    

    lineCount() {
        return _lines.size()
    }
    

    advance(state) {
        if ((!_open || _lines.isEmpty())) {
            return
        }
        if (this.typing()) {
            this.skip()
        } else if (this.waiting()) {
            _picked = _ids.get(_focused)
            _pickedFrame = state.frameIndex()
            this.clear()
            _pendingClose = _closeAtEnd
        } else if ((JR.i32(_current + 1) < _lines.size())) {
            _current = JR.i32(_current + 1)
            _advancedFrame = state.frameIndex()
            this.loadLine()
        } else {
            _finishedFrame = state.frameIndex()
            this.clear()
            if (_closeAtEnd) {
                this.close(state)
            }
        }
    }
    

    input(state, layer) {
        var frame = state.frameIndex()
        if ((!_open || (_inputFrame == frame))) {
            return
        }
        _inputFrame = frame
        if (_pendingClose) {
            this.close(state)
            return
        }
        if (this.typing()) {
            var before = JR.d2i(_revealed)
            _revealed = JR.dmin(JR.length(_lines.get(_current).body), (_revealed + (_speed * state.dialogueDelta)))
            if ((JR.d2i(_revealed) > before)) {
                _typedFrame = frame
            }
        }
        if ((((!_controls || !layer.isVisible()) || !state.layerVisible(layer.gdObject.gdLayerName)) || (JR.i64(frame - _openedFrame) < 2))) {
            return
        }
        if ((_escape && state.justPressed("Escape"))) {
            this.close(state)
            return
        }
        if (this.waiting()) {
            if ((_bounds.count != JR.i32(2 + JR.imul(4, _ids.size())))) {
                this.choiceBounds(layer.getYP(), List.filled(0, 0))
            }
            var hit = state.titleHit(layer, _bounds)
            if ((hit >= 0)) {
                _focused = hit
                this.advance(state)
                return
            }
            if ((state.justPressed("Up") || state.justPressed("w"))) {
                _focused = JR.irem((JR.i32(JR.i32(_focused + _ids.size()) - 1)), _ids.size())
            } else if ((state.justPressed("Down") || state.justPressed("s"))) {
                _focused = JR.irem((JR.i32(_focused + 1)), _ids.size())
            }
        } else if ((_anywhere ? state.hasDialogueClick() : state.clicked(layer))) {
            this.advance(state)
            return
        }
        if ((state.justPressed("Space") || state.justPressed("Return"))) {
            this.advance(state)
        }
    }
    

    choiceBounds(originY, measured) {
        var width = _style[GDDialogueBox.WIDTH]
        var height = _style[GDDialogueBox.HEIGHT]
        var margin = _style[GDDialogueBox.SIDE_MARGIN]
        var h = _style[GDDialogueBox.BUTTON_HEIGHT]
        var stack = JR.i32(JR.imul(_ids.size(), (JR.i32(h + _spacing))) - _spacing)
        var gap = _style[GDDialogueBox.GAP]
        var top = ((originY >= JR.i32(JR.i32(stack + gap) + 8)) ? JR.i32(JR.i32(-stack) - gap) : JR.i32(height + gap))
        var shape = List.filled(JR.i32(2 + JR.imul(4, _ids.size())), 0)
        shape[0] = width
        shape[1] = height
        var widest = 0
        for (label in JR.iterable(measured)) {
            widest = (widest).max(label)
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _ids.size()))) break
            var w = _style[GDDialogueBox.BUTTON_WIDTH]
            if (((i < measured.count) && _widthMode.startsWith("Fit to"))) {
                var text = (JR.objectEquals(_widthMode, "Fit to each label") ? measured[i] : widest)
                w = (JR.i32(width - JR.imul(2, margin))).min((_style[GDDialogueBox.MINIMUM_WIDTH]).max(JR.i32(text + h)))
            }
            var start = JR.i32(2 + JR.imul(i, 4))
            shape[start] = JR.i32(JR.i32(width - margin) - w)
            shape[JR.i32(start + 1)] = JR.i32(top + JR.imul(i, (JR.i32(h + _spacing))))
            shape[JR.i32(start + 2)] = w
            shape[JR.i32(start + 3)] = h
            }
        }
        _bounds = shape
    }
    

    layoutBodyText(text, font, width) {
        _starts.clear()
        _ends.clear()
        var first = 0
        while ((first < JR.length(text))) {
            var end = first
            var space = -1
            while (((end < JR.length(text)) && (JR.charAt(text, end) != "\n".bytes[0]))) {
                if (((end > first) && (font.stringWidth(JR.substring(text, first, JR.i32(end + 1))) > width))) {
                    break
                }
                if ((JR.charAt(text, end) == " ".bytes[0])) {
                    space = end
                }
                end = JR.i32(end + 1)
            }
            if ((((end < JR.length(text)) && (JR.charAt(text, end) != "\n".bytes[0])) && (space > first))) {
                end = space
            }
            _starts.add(first)
            _ends.add(end)
            first = end
            while (((first < JR.length(text)) && (JR.charAt(text, first) == " ".bytes[0]))) {
                first = JR.i32(first + 1)
            }
            if (((first < JR.length(text)) && (JR.charAt(text, first) == "\n".bytes[0]))) {
                first = JR.i32(first + 1)
            }
        }
    }
    

    paint(graphics, x, y, width, height) {
        if ((((!_open || _lines.isEmpty()) || (width <= 0)) || (height <= 0))) {
            return
        }
        var line = _lines.get(_current)
        var previous = graphics.getFont()
        var color = graphics.getColor()
        var sx = (width / _style[GDDialogueBox.WIDTH])
        var sy = (height / _style[GDDialogueBox.HEIGHT])
        var hasPortrait = ((_portrait && !line.portrait.isEmpty()) && (_style[GDDialogueBox.FULL_LEFT] < _style[GDDialogueBox.BODY_LEFT]))
        var left = (hasPortrait ? _style[GDDialogueBox.BODY_LEFT] : _style[GDDialogueBox.FULL_LEFT])
        var textWidth = (1).max(JR.d2i((((JR.i32(JR.i32(_style[GDDialogueBox.BODY_WIDTH] + _style[GDDialogueBox.BODY_LEFT]) - left)) * sx))))
        var top = JR.i32(y + JR.d2i(((_style[GDDialogueBox.BODY_TOP] * sy))))
        var accent = ((_style[GDDialogueBox.WIDTH] > 800) ? 0x296451 : 0x246181)
        var jerror0 = Fiber.new {
            var normal = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, (10).max(JR.idiv(height, 11)))
            var bold = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, (10).max(JR.idiv(height, 11)))
            if (_layoutDirty) {
                this.layoutBodyText(line.body, normal, textWidth)
                var widths = List.filled(_labels.size(), 0)
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < widths.count))) break
                    widths[i] = JR.d2i(((bold.stringWidth(_labels.get(i)) / sx)).ceil)
                    }
                }
                this.choiceBounds(JR.d2i(((y / sy))), widths)
                _layoutDirty = false
            }
            GDSettingsDialog.box(graphics, x, JR.i32(y + JR.idiv(height, 8)), width, JR.idiv(JR.imul(height, 7), 8), accent)
            GDSettingsDialog.box(graphics, JR.i32(x + 4), JR.i32(JR.i32(y + JR.idiv(height, 8)) + 4), JR.i32(width - 8), JR.i32(JR.idiv(JR.imul(height, 7), 8) - 8), 0x162338)
            graphics.setFont(bold)
            if (!line.speaker.isEmpty()) {
                var plate = (JR.idiv(JR.imul(width, 4), 5)).min((JR.idiv(width, 4)).max(JR.i32(bold.stringWidth(line.speaker) + 40)))
                GDSettingsDialog.box(graphics, JR.i32(x + JR.idiv(width, 16)), y, plate, JR.idiv(height, 4), accent)
                GDSettingsDialog.center(graphics, line.speaker, JR.i32(JR.i32(x + JR.idiv(width, 16)) + JR.idiv(plate, 2)), JR.i32(y + JR.idiv(height, 8)))
            }
            if (hasPortrait) {
                var inset = JR.i32(x + JR.d2i(((_style[GDDialogueBox.FULL_LEFT] * sx))))
                var size = JR.i32(JR.d2i((((JR.i32(left - _style[GDDialogueBox.FULL_LEFT])) * sx))) - 14)
                GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                GDSettingsDialog.center(graphics, line.portrait, JR.i32(inset + JR.idiv(size, 2)), JR.i32(top + JR.idiv(size, 2)))
            }
            graphics.setFont(normal)
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < _starts.size()))) break
                var start = _starts.get(i)
                var end = (_ends.get(i)).min(JR.d2i(_revealed))
                if ((end <= start)) {
                    continue
                }
                GDSettingsDialog.text(graphics, line.body.substring(start, end), JR.i32(x + JR.d2i(((left * sx)))), JR.i32(JR.i32(top + JR.imul(i, normal.getHeight())) + JR.idiv(normal.getHeight(), 2)), 0xffffff)
                }
            }
            if (this.waiting()) {
                graphics.setFont(bold)
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < _ids.size()))) break
                    var start = JR.i32(2 + JR.imul(4, i))
                    var bx = JR.i32(x + JR.d2i(((_bounds[start] * sx))))
                    var by = JR.i32(y + JR.d2i(((_bounds[JR.i32(start + 1)] * sy))))
                    var w = JR.d2i(((_bounds[JR.i32(start + 2)] * sx)))
                    var h = JR.d2i(((_bounds[JR.i32(start + 3)] * sy)))
                    GDSettingsDialog.box(graphics, bx, by, w, h, ((i == _focused) ? 0x8c5b26 : accent))
                    GDSettingsDialog.center(graphics, _labels.get(i), JR.i32(bx + JR.idiv(w, 2)), JR.i32(by + JR.idiv(h, 2)))
                    }
                }
            } else if (!this.typing()) {
                GDSettingsDialog.text(graphics, ">", JR.i32(JR.i32(x + width) - 46), JR.i32(JR.i32(y + height) - 34), 0xffdc84)
            }
        }.try()
        if (true) {
            graphics.setFont(previous)
            graphics.setColor(color)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../javax/microedition/lcdui/Font" for Font
import "./GDSettingsDialog" for GDSettingsDialog

class GDDialogueBox_Line is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDialogueBox_Line" }

  speaker { _speaker }
  speaker=(value) { _speaker = value }
  body { _body }
  body=(value) { _body = value }
  portrait { _portrait }
  portrait=(value) { _portrait = value }

  initZeroes_GDDialogueBox_Line() {
    _speaker = null
    _body = null
    _portrait = null
  }
  initFields_GDDialogueBox_Line() {
            
            
            
  }
        
        construct new(speaker, body, portrait) {
    initZeroes_GDDialogueBox_Line()
        super()
        initFields_GDDialogueBox_Line()
            _speaker = speaker
            _body = body
            _portrait = portrait
        }
}

