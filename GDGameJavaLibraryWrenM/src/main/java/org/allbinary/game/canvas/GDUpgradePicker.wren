// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
class GDUpgradePicker is JObject {
  javaClassName { "org.allbinary.game.canvas.GDUpgradePicker" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDUpgradePicker.new("", "", "", 0, 0, false, false, false)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  cards { _cards }
  cards=(value) { _cards = value }
  originalTitle { _originalTitle }
  originalTitle=(value) { _originalTitle = value }
  originalSubtitle { _originalSubtitle }
  originalSubtitle=(value) { _originalSubtitle = value }
  originalRerollText { _originalRerollText }
  originalRerollText=(value) { _originalRerollText = value }
  originalCount { _originalCount }
  originalCount=(value) { _originalCount = value }
  spacing { _spacing }
  spacing=(value) { _spacing = value }
  pause { _pause }
  pause=(value) { _pause = value }
  darken { _darken }
  darken=(value) { _darken = value }
  escape { _escape }
  escape=(value) { _escape = value }
  lastFrame { _lastFrame }
  lastFrame=(value) { _lastFrame = value }
  pickedFrame { _pickedFrame }
  pickedFrame=(value) { _pickedFrame = value }
  rerollFrame { _rerollFrame }
  rerollFrame=(value) { _rerollFrame = value }
  picked { _picked }
  picked=(value) { _picked = value }
  focused { _focused }
  focused=(value) { _focused = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  opened { _opened }
  opened=(value) { _opened = value }
  previousScale { _previousScale }
  previousScale=(value) { _previousScale = value }
  title { _title }
  title=(value) { _title = value }
  subtitle { _subtitle }
  subtitle=(value) { _subtitle = value }
  rerollText { _rerollText }
  rerollText=(value) { _rerollText = value }
  rerolls { _rerolls }
  rerolls=(value) { _rerolls = value }

  initZeroes_GDUpgradePicker() {
    _cards = null
    _originalTitle = null
    _originalSubtitle = null
    _originalRerollText = null
    _originalCount = 0
    _spacing = 0
    _pause = false
    _darken = false
    _escape = false
    _lastFrame = 0
    _pickedFrame = 0
    _rerollFrame = 0
    _picked = null
    _focused = 0
    _bounds = null
    _opened = false
    _previousScale = 0.0
    _title = null
    _subtitle = null
    _rerollText = null
    _rerolls = 0
  }
  initFields_GDUpgradePicker() {
        _cards = ArrayList.new()
        
        
        
        
        
        
        
        
        _lastFrame = -1
        _pickedFrame = -1
        _rerollFrame = -1
        _picked = ""
        
        _bounds = List.filled(0, 0)
        
        _previousScale = 1
        
        
        
        
  }
    
    construct new(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape) {
    initZeroes_GDUpgradePicker()
        super()
        initFields_GDUpgradePicker()
        _originalTitle = title
        _originalSubtitle = subtitle
        _originalRerollText = rerollText
        _originalCount = (0).max(rerolls)
        _spacing = (0).max(spacing)
        _pause = pause
        _darken = darken
        _escape = escape
        this.reset()
    }
    

    reset() {
        this.clear()
        _title = _originalTitle
        _subtitle = _originalSubtitle
        _rerollText = _originalRerollText
        _rerolls = _originalCount
        _opened = false
        _lastFrame = -1
        _pickedFrame = -1
        _rerollFrame = -1
        _picked = ""
    }
    

    clear() {
        _cards.clear()
        _focused = 0
        _bounds = List.filled(0, 0)
    }
    

    add(id, title, description, icon, rarity, badge, stat) {
        _cards.add(GDUpgradePicker_Card.new(id, title, description, icon, rarity, badge, stat))
    }
    

    count() {
        return _cards.size()
    }
    

    isOpen() {
        return _opened
    }
    

    rerolled(frame) {
        return (_rerollFrame == frame)
    }
    

    wasPicked(frame) {
        return (_pickedFrame == frame)
    }
    

    picked(frame, id) {
        return (this.wasPicked(frame) && JR.objectEquals(_picked, id))
    }
    

    open(state) {
        if ((!_opened && _pause)) {
            _previousScale = state.timeScale
            state.timeScale = 0
        }
        _opened = true
        _lastFrame = state.frameIndex()
        _focused = 0
    }
    

    close(state) {
        if ((_opened && _pause)) {
            state.timeScale = _previousScale
        }
        _opened = false
    }
    

    layout(width, height) {
        var count = _cards.size()
        var length = JR.i32(2 + JR.imul(4, (JR.i32(count + 1))))
        if ((((_bounds.count == length) && (_bounds[0] == width)) && (_bounds[1] == height))) {
            return
        }
        _bounds = List.filled(length, 0)
        _bounds[0] = width
        _bounds[1] = height
        var gap = (_spacing).min(JR.idiv(width, (JR.imul(3, (JR.i32(count + 1))))))
        var cardWidth = JR.idiv((JR.i32(width - JR.imul((JR.i32(count + 1)), gap))), (1).max(count))
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < count))) break
            var start = JR.i32(2 + JR.imul(4, i))
            _bounds[start] = JR.i32(gap + JR.imul(i, (JR.i32(cardWidth + gap))))
            _bounds[JR.i32(start + 1)] = JR.idiv(height, 5)
            _bounds[JR.i32(start + 2)] = cardWidth
            _bounds[JR.i32(start + 3)] = JR.idiv(JR.imul(height, 3), 5)
            }
        }
        _bounds[JR.i32(length - 4)] = JR.idiv(width, 3)
        _bounds[JR.i32(length - 3)] = JR.idiv(JR.imul(height, 5), 6)
        _bounds[JR.i32(length - 2)] = JR.idiv(width, 3)
        _bounds[JR.i32(length - 1)] = JR.idiv(height, 8)
    }
    

    input(state, layer) {
        var frame = state.frameIndex()
        if ((((!_opened || (_lastFrame == frame)) || _cards.isEmpty()) || !layer.isVisible())) {
            return
        }
        _lastFrame = frame
        this.layout(layer.gdObject.width, layer.gdObject.height)
        var hit = state.titleHit(layer, _bounds)
        var count = _cards.size()
        if ((_escape && state.justPressed("Escape"))) {
            this.close(state)
            return
        }
        var selection = hit
        if ((selection < 0)) {
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < (4).min(count)))) break
                if (state.justPressed("Num" + JR.str((JR.i32(i + 1))))) {
                    selection = i
                    break
                }
                }
            }
        }
        if (((_rerolls > 0) && (((hit == count) || (((selection < 0) && state.justPressed("r"))))))) {
            _rerolls = JR.i32(_rerolls - 1)
            _rerollFrame = frame
            return
        }
        if ((selection < 0)) {
            if ((state.justPressed("Right") || state.justPressed("d"))) {
                _focused = JR.irem((JR.i32(_focused + 1)), count)
            } else if ((state.justPressed("Left") || state.justPressed("a"))) {
                _focused = JR.irem((JR.i32(JR.i32(_focused + count) - 1)), count)
            }
            if ((state.justPressed("Space") || state.justPressed("Return"))) {
                selection = _focused
            }
        }
        if (((selection >= 0) && (selection < count))) {
            _picked = _cards.get(selection).id
            _pickedFrame = frame
            this.close(state)
        }
    }
    

    static description(graphics, text, center, y, width) {
        var font = graphics.getFont()
        var start = 0
        if (true) {
            var row = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    row = JR.i32(row + 1)
                }
                jfirst = false
                if (!(((row < 3) && (start < JR.length(text))))) break
            var end = JR.length(text)
            while (((end > JR.i32(start + 1)) && (font.stringWidth(JR.substring(text, start, end)) > width))) {
                end = JR.i32(end - 1)
            }
            if ((end < JR.length(text))) {
                var space = JR.lastIndexOf(text, " ".bytes[0], end)
                if ((space > start)) {
                    end = space
                }
            }
            GDSettingsDialog.center(graphics, JR.substring(text, start, end), center, JR.i32(y + JR.imul(row, font.getHeight())))
            start = end
            while (((start < JR.length(text)) && (JR.charAt(text, start) == " ".bytes[0]))) {
                start = JR.i32(start + 1)
            }
            }
        }
    }
    

    paint(graphics, x, y, width, height) {
        if (((!_opened || (width <= 0)) || (height <= 0))) {
            return
        }
        this.layout(width, height)
        var font = graphics.getFont()
        var color = graphics.getColor()
        var jerror0 = Fiber.new {
            if (_darken) {
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)
            }
            graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, (12).max(JR.idiv(height, 16))))
            GDSettingsDialog.center(graphics, _title, JR.i32(x + JR.idiv(width, 2)), JR.i32(y + JR.idiv(height, 15)))
            var regular = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, (10).max(JR.idiv(height, 30)))
            graphics.setFont(regular)
            GDSettingsDialog.center(graphics, _subtitle, JR.i32(x + JR.idiv(width, 2)), JR.i32(y + JR.idiv(height, 7)))
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < _cards.size()))) break
                var card = _cards.get(i)
                var offset = JR.i32(2 + JR.imul(4, i))
                var left = JR.i32(x + _bounds[offset])
                var top = JR.i32(y + _bounds[JR.i32(offset + 1)])
                var w = _bounds[JR.i32(offset + 2)]
                var h = _bounds[JR.i32(offset + 3)]
                var center = JR.i32(left + JR.idiv(w, 2))
                GDSettingsDialog.box(graphics, left, top, w, h, ((i == _focused) ? 0xffffff : card.color()))
                GDSettingsDialog.box(graphics, JR.i32(left + 4), JR.i32(top + 4), JR.i32(w - 8), JR.i32(h - 8), ((i == _focused) ? 0x394575 : 0x283253))
                GDSettingsDialog.text(graphics, JR.str(JR.str((JR.i32(i + 1))) + "  ") + JR.str(card.rarity), JR.i32(left + 14), JR.i32(top + JR.idiv(h, 10)), card.color())
                GDSettingsDialog.center(graphics, card.badge, center, JR.i32(top + JR.idiv(h, 4)))
                graphics.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, (11).max((JR.idiv(w, 10)).min(JR.idiv(h, 13)))))
                GDSettingsDialog.center(graphics, card.title, center, JR.i32(top + JR.idiv(JR.imul(h, 2), 5)))
                graphics.setFont(regular)
                GDUpgradePicker.description(graphics, card.description, center, JR.i32(top + JR.idiv(JR.imul(h, 11), 20)), JR.i32(w - 26))
                GDSettingsDialog.center(graphics, card.stat, center, JR.i32(top + JR.idiv(JR.imul(h, 7), 8)))
                }
            }
            var button = JR.i32(_bounds.count - 4)
            GDSettingsDialog.box(graphics, JR.i32(x + _bounds[button]), JR.i32(y + _bounds[JR.i32(button + 1)]), _bounds[JR.i32(button + 2)], _bounds[JR.i32(button + 3)], ((_rerolls > 0) ? 0x395d90 : 0x3e4353))
            GDSettingsDialog.center(graphics, JR.str(JR.str(JR.str(_rerollText) + " (") + JR.str(_rerolls)) + ")", JR.i32(x + JR.idiv(width, 2)), JR.i32(JR.i32(y + _bounds[JR.i32(button + 1)]) + JR.idiv(_bounds[JR.i32(button + 3)], 2)))
        }.try()
        if (true) {
            graphics.setFont(font)
            graphics.setColor(color)
        }
        if (jerror0 != null) Fiber.abort(jerror0)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../javax/microedition/lcdui/Font" for Font
import "./GDSettingsDialog" for GDSettingsDialog

class GDUpgradePicker_Card is JObject {
  javaClassName { "org.allbinary.game.canvas.GDUpgradePicker_Card" }

  id { _id }
  id=(value) { _id = value }
  title { _title }
  title=(value) { _title = value }
  description { _description }
  description=(value) { _description = value }
  icon { _icon }
  icon=(value) { _icon = value }
  rarity { _rarity }
  rarity=(value) { _rarity = value }
  badge { _badge }
  badge=(value) { _badge = value }
  stat { _stat }
  stat=(value) { _stat = value }

  initZeroes_GDUpgradePicker_Card() {
    _id = null
    _title = null
    _description = null
    _icon = null
    _rarity = null
    _badge = null
    _stat = null
  }
  initFields_GDUpgradePicker_Card() {
            
            
            
            
            
            
            
  }
        
        construct new(id, title, description, icon, rarity, badge, stat) {
    initZeroes_GDUpgradePicker_Card()
        super()
        initFields_GDUpgradePicker_Card()
            _id = id
            _title = title
            _description = description
            _icon = icon
            _rarity = rarity
            _badge = badge
            _stat = stat
        }
        

        color() {
            if (JR.equalsIgnoreCase("Legendary", _rarity)) {
                return 0xffbd42
            }
            if (JR.equalsIgnoreCase("Epic", _rarity)) {
                return 0xc48aff
            }
            if (JR.equalsIgnoreCase("Rare", _rarity)) {
                return 0x61c9ff
            }
            return 0x7be3b2
        }
}

