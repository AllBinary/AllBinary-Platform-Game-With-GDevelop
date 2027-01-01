// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException, IllegalStateException

// Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
class GDAbilityBar is JObject {
  javaClassName { "org.allbinary.game.layer.GDAbilityBar" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDAbilityBar.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  slots { _slots }
  slots=(value) { _slots = value }
  icons { _icons }
  icons=(value) { _icons = value }
  startX { _startX }
  startX=(value) { _startX = value }
  startY { _startY }
  startY=(value) { _startY = value }
  stepX { _stepX }
  stepX=(value) { _stepX = value }
  stepY { _stepY }
  stepY=(value) { _stepY = value }
  size { _size }
  size=(value) { _size = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  stride { _stride }
  stride=(value) { _stride = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }
  useKeys { _useKeys }
  useKeys=(value) { _useKeys = value }
  time { _time }
  time=(value) { _time = value }

  initZeroes_GDAbilityBar() {
    _slots = null
    _icons = null
    _startX = 0
    _startY = 0
    _stepX = 0
    _stepY = 0
    _size = 0
    _width = 0
    _height = 0
    _stride = 0
    _pixels = null
    _useKeys = false
    _time = 0
  }
  initFields_GDAbilityBar() {
        _slots = ArrayList.new()
        _icons = ArrayList.new()
        
        
        
        
        
        
        
        
        _pixels = List.filled(0, 0)
        
        
  }
    
    construct new() {
    initZeroes_GDAbilityBar()
        super()
        initFields_GDAbilityBar()
    }
    
    construct new(atlas, names, width, height, x, y, size, spacing, vertical, keys) {
    initZeroes_GDAbilityBar()
        super()
        initFields_GDAbilityBar()
        _width = width
        _height = height
        _startX = x
        _startY = y
        _size = size
        _stepX = (vertical ? 0 : JR.i32(size + spacing))
        _stepY = (vertical ? JR.i32(size + spacing) : 0)
        _useKeys = keys
        for (icon in JR.iterable(JR.split(names, ","))) {
            _icons.add(icon)
        }
        var image = GDWorldImage.load(atlas)
        _stride = image.getWidth()
        _pixels = List.filled(JR.imul(_stride, image.getHeight()), 0)
        image.getRGB(_pixels, 0, _stride, 0, 0, _stride, image.getHeight())
    }
    

    slot(id) {
        for (slot in JR.iterable(_slots)) {
            if (JR.objectEquals(slot.id, id)) {
                return slot
            }
        }
        Fiber.abort(JR.exception("IllegalArgumentException", "Unknown ability " + JR.str(id)))
    }
    

    add(id, name, icon, key, seconds, maximum) {
        if ((this == GDAbilityBar.EMPTY)) {
            Fiber.abort(JR.exception("IllegalStateException", "Uninitialized ability bar"))
        }
        var found = false
        for (existing in JR.iterable(_slots)) {
            if (JR.objectEquals(existing.id, id)) {
                found = true
                break
            }
        }
        var slot = (found ? this.slot(id) : GDAbilityBar_Slot.new())
        slot.id = id
        slot.name = name
        slot.key = key
        slot.icon = _icons.indexOf(icon)
        if ((slot.icon < 0)) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Missing ability icon " + JR.str(icon)))
        }
        slot.interval = (0).max(JR.round((seconds * 1000)))
        slot.maximum = (0).max(maximum)
        slot.reset()
        if (!found) {
            _slots.add(slot)
        }
    }
    

    reset() {
        for (item in JR.iterable(_slots)) {
            item.reset()
        }
    }
    

    lock(id, locked) {
        this.slot(id).locked = locked
    }
    

    highlight(id, active) {
        this.slot(id).highlighted = active
    }
    

    triggered(id) {
        return this.slot(id).triggered
    }
    

    locked(id) {
        return this.slot(id).locked
    }
    

    charges(id) {
        return this.slot(id).charges
    }
    

    count() {
        return _slots.size()
    }
    

    key(index) {
        return _slots.get(index).key
    }
    

    keys() {
        return _useKeys
    }
    

    remaining(id) {
        return (0).max(JR.i64(this.slot(id).deadline - _time))
    }
    

    begin(now) {
        _time = now
        for (item in JR.iterable(_slots)) {
            item.advance(now)
        }
    }
    

    input(index, held, pressed) {
        var slot = _slots.get(index)
        if ((pressed || ((held && !slot.held)))) {
            slot.trigger(_time)
        }
        slot.held = held
    }
    

    at(x, y) {
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _slots.size()))) break
            var dx = JR.i32(JR.i32(x - _startX) - JR.imul(index, _stepX))
            var dy = JR.i32(JR.i32(y - _startY) - JR.imul(index, _stepY))
            if (((((dx >= 0) && (dx < _size)) && (dy >= 0)) && (dy < _size))) {
                return index
            }
            }
        }
        return -1
    }
    

    click(x1, y1, x2, y2) {
        var index = this.at(x1, y1)
        if (((index >= 0) && (index == this.at(x2, y2)))) {
            _slots.get(index).trigger(_time)
        }
    }
    

    draw(graphics, index, x, y, rows) {
        var start = JR.i32(_size - rows)
        if ((rows > 0)) {
            var offset = JR.i32(JR.imul((JR.i32(JR.i32(_height + JR.imul(JR.idiv(index, 4), _size)) + start)), _stride) + JR.imul(JR.irem(index, 4), _size))
            graphics.drawRGB(_pixels, offset, _stride, x, JR.i32(y + start), _size, rows, true)
        }
    }
    

    label(graphics, value, kind, x, y) {
        var first = JR.i32(_height + JR.imul(_size, (JR.idiv((JR.i32(_icons.size() + 6)), 4))))
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(value)))) break
            var glyph = JR.indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", Character.toUpperCase(JR.charAt(value, i)))
            if ((glyph < 0)) {
                continue
            }
            var offset = JR.i32(JR.imul((JR.i32(first + JR.imul((JR.i32(kind + JR.idiv(glyph, 10))), 30))), _stride) + JR.imul(JR.irem(glyph, 10), 28))
            graphics.drawRGB(_pixels, offset, _stride, JR.i32(x + JR.imul(i, 16)), y, 28, 30, true)
            }
        }
    }
    

    paint(graphics, x, y) {
        graphics.drawRGB(_pixels, 0, _stride, x, y, _width, _height, true)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < _slots.size()))) break
            var slot = _slots.get(index)
            var left = JR.i32(JR.i32(x + _startX) + JR.imul(index, _stepX))
            var top = JR.i32(JR.i32(y + _startY) + JR.imul(index, _stepY))
            this.draw(graphics, slot.icon, left, top, _size)
            if (slot.highlighted) {
                this.draw(graphics, JR.i32(_icons.size() + 1), left, top, _size)
            }
            if (slot.locked) {
                this.draw(graphics, _icons.size(), left, top, _size)
            }
            var remaining = (0).max((slot.deadline - _time))
            if (((remaining > 0) && (slot.interval > 0))) {
                this.draw(graphics, JR.i32(_icons.size() + 2), left, top, JR.toInt((_size).min(JR.ldiv(JR.lmul(remaining, _size), slot.interval))))
                this.label(graphics, JR.lstr(JR.ldiv((JR.i64(remaining + 999)), 1000)), 5, JR.i32(JR.i32(left + JR.idiv(_size, 2)) - 14), JR.i32(JR.i32(top + JR.idiv(_size, 2)) - 12))
            }
            if (_useKeys) {
                this.label(graphics, slot.key, 0, left, JR.i32(top - 3))
            }
            if ((slot.maximum > 0)) {
                this.label(graphics, JR.str(slot.charges), 4, JR.i32(JR.i32(left + _size) - 29), JR.i32(JR.i32(top + _size) - 31))
            }
            }
        }
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/lang/Character" for Character
import "./GDWorldImage" for GDWorldImage

class GDAbilityBar_Slot is JObject {
  javaClassName { "org.allbinary.game.layer.GDAbilityBar_Slot" }

  id { _id }
  id=(value) { _id = value }
  name { _name }
  name=(value) { _name = value }
  key { _key }
  key=(value) { _key = value }
  icon { _icon }
  icon=(value) { _icon = value }
  interval { _interval }
  interval=(value) { _interval = value }
  deadline { _deadline }
  deadline=(value) { _deadline = value }
  maximum { _maximum }
  maximum=(value) { _maximum = value }
  charges { _charges }
  charges=(value) { _charges = value }
  locked { _locked }
  locked=(value) { _locked = value }
  highlighted { _highlighted }
  highlighted=(value) { _highlighted = value }
  triggered { _triggered }
  triggered=(value) { _triggered = value }
  held { _held }
  held=(value) { _held = value }

  initZeroes_GDAbilityBar_Slot() {
    _id = null
    _name = null
    _key = null
    _icon = 0
    _interval = 0
    _deadline = 0
    _maximum = 0
    _charges = 0
    _locked = false
    _highlighted = false
    _triggered = false
    _held = false
  }
  initFields_GDAbilityBar_Slot() {
            _id = ""
            _name = ""
            _key = ""
            
            
            
            
            
            
            
            
            
  }

  construct new() {
    initZeroes_GDAbilityBar_Slot()
    super()
    initFields_GDAbilityBar_Slot()
  }
        

        reset() {
            _deadline = 0
            _charges = _maximum
        }
        

        advance(now) {
            _triggered = false
            if (((_deadline == 0) || (_deadline > now))) {
                return
            }
            if (((_maximum > 0) && (_charges < _maximum))) {
                _charges = JR.i32(_charges + 1)
            }
            _deadline = ((_charges < _maximum) ? JR.i64(now + _interval) : 0)
        }
        

        trigger(now) {
            if (((_locked || _triggered) || (((_maximum == 0) ? (_deadline > now) : (_charges == 0))))) {
                return
            }
            if ((_maximum > 0)) {
                _charges = JR.i32(_charges - 1)
            }
            if (((_interval > 0) && (_deadline == 0))) {
                _deadline = JR.i64(now + _interval)
            }
            _triggered = true
        }
}

