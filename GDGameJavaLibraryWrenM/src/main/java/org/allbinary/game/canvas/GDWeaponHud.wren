// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
class GDWeaponHud is JObject {
  javaClassName { "org.allbinary.game.canvas.GDWeaponHud" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDWeaponHud.new(0, 0, false)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
    static PANEL { 0x142231 }
    static TEXT { 0xf3f6ff }
    static ACTIVE { 0x52dcff }
    static LOW { 0xff9455 }
    static DISABLED { 0x405063 }
    static FLASH_MILLIS { 120 }
  slots { _slots }
  slots=(value) { _slots = value }
  hotkeys { _hotkeys }
  hotkeys=(value) { _hotkeys = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  bounds { _bounds }
  bounds=(value) { _bounds = value }
  selected { _selected }
  selected=(value) { _selected = value }
  changedFrame { _changedFrame }
  changedFrame=(value) { _changedFrame = value }
  lastInput { _lastInput }
  lastInput=(value) { _lastInput = value }
  flashUntil { _flashUntil }
  flashUntil=(value) { _flashUntil = value }
  flashColor { _flashColor }
  flashColor=(value) { _flashColor = value }
  remaining { _remaining }
  remaining=(value) { _remaining = value }
  duration { _duration }
  duration=(value) { _duration = value }

  initZeroes_GDWeaponHud() {
    _slots = null
    _hotkeys = false
    _width = 0
    _height = 0
    _bounds = null
    _selected = 0
    _changedFrame = 0
    _lastInput = 0
    _flashUntil = 0
    _flashColor = 0
    _remaining = 0.0
    _duration = 0.0
  }
  initFields_GDWeaponHud() {
        _slots = ArrayList.new()
        
        
        
        _bounds = List.filled(2, 0)
        
        _changedFrame = -1
        _lastInput = -1
        
        
        
        
  }
    
    construct new(width, height, hotkeys) {
    initZeroes_GDWeaponHud()
        super()
        initFields_GDWeaponHud()
        _width = width
        _height = height
        _hotkeys = hotkeys
    }
    

    setSlot(index, name, magazine, capacity, reserve, locked) {
        if (((index < 1) || (index > 64))) {
            return
        }
        while ((_slots.size() < index)) {
            _slots.add(GDWeaponHud_Slot.new())
        }
        var slot = _slots.get(JR.i32(index - 1))
        slot.name = name
        slot.locked = locked
        GDWeaponHud.ammo(slot, magazine, capacity, reserve)
        if (((_selected == 0) && !locked)) {
            _selected = index
        }
        _bounds = List.filled(JR.i32(2 + JR.imul(_slots.size(), 4)), 0)
        var step = JR.idiv(_width, _slots.size())
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _slots.size()))) break
            var at = JR.i32(2 + JR.imul(4, i))
            _bounds[at] = JR.imul(step, i)
            _bounds[JR.i32(at + 1)] = JR.idiv(JR.imul(_height, 2), 3)
            _bounds[JR.i32(at + 2)] = JR.i32(step - 2)
            _bounds[JR.i32(at + 3)] = JR.idiv(_height, 3)
            }
        }
    }
    

    static ammo(slot, magazine, capacity, reserve) {
        slot.capacity = (1).max(capacity)
        slot.magazine = (slot.capacity).min(magazine)
        slot.reserve = reserve
    }
    

    select(index, frame) {
        if (((((index < 1) || (index > _slots.size())) || (_selected == index)) || _slots.get(JR.i32(index - 1)).locked)) {
            return
        }
        _selected = index
        _changedFrame = frame
    }
    

    selected() {
        return _selected
    }
    

    changed(state, layer) {
        var frame = state.frameIndex()
        if (((_lastInput != frame) && state.layerVisible(layer.gdObject.gdLayerName))) {
            _lastInput = frame
            var hit = state.titleHit(layer, _bounds)
            if ((hit >= 0)) {
                this.select(JR.i32(hit + 1), frame)
            } else if (_hotkeys) {
                if ((state.justPressed("q") && !_slots.isEmpty())) {
                    this.select(JR.i32(JR.irem(_selected, _slots.size()) + 1), frame)
                }
                if (true) {
                    var i = 1
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i <= _slots.size()))) break
                    if (state.justPressed("Num" + JR.str(i))) {
                        this.select(i, frame)
                    }
                    }
                }
            }
        }
        return (_changedFrame == frame)
    }
    

    ammo(magazine, capacity, reserve) {
        if ((_selected > 0)) {
            GDWeaponHud.ammo(_slots.get(JR.i32(_selected - 1)), magazine, capacity, reserve)
        }
    }
    

    reload(remaining, duration) {
        _remaining = JR.dmax(0, remaining)
        _duration = JR.dmax(0, duration)
    }
    

    flash(now, empty) {
        _flashUntil = JR.i64(now + GDWeaponHud.FLASH_MILLIS)
        _flashColor = (empty ? GDWeaponHud.LOW : GDWeaponHud.TEXT)
    }
    

    paint(graphics, x, y, now) {
        if ((_selected == 0)) {
            return
        }
        var slot = _slots.get(JR.i32(_selected - 1))
        var color = graphics.getColor()
        var accent = ((now < _flashUntil) ? _flashColor : (((slot.magazine >= 0) && ((slot.magazine * 4) <= slot.capacity)) ? GDWeaponHud.LOW : GDWeaponHud.ACTIVE))
        GDSettingsDialog.box(graphics, x, y, _width, _height, GDWeaponHud.PANEL)
        var label = ((slot.magazine < 0) ? "Unlimited" : JR.str(JR.str(slot.magazine) + " / ") + JR.str((((slot.reserve < 0) ? "Unlimited" : slot.reserve))))
        GDSettingsDialog.text(graphics, slot.name, JR.i32(x + 8), JR.i32(y + JR.idiv(_height, 6)), GDWeaponHud.TEXT)
        GDSettingsDialog.text(graphics, label, JR.i32(x + 8), JR.i32(y + JR.idiv(JR.imul(_height, 2), 5)), accent)
        var fill = (((_remaining > 0) && (_duration > 0)) ? JR.dmax(0, (1 - (_remaining / _duration))) : ((slot.magazine < 0) ? 1 : (slot.magazine / slot.capacity)))
        graphics.setColor(JR.or(0xff000000, accent))
        graphics.fillRect(JR.i32(x + 8), JR.i32(y + JR.idiv(JR.imul(_height, 11), 20)), JR.d2i((((JR.i32(_width - 16)) * fill))), 4)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _slots.size()))) break
            var at = JR.i32(2 + JR.imul(4, i))
            var left = JR.i32(x + _bounds[at])
            var top = JR.i32(y + _bounds[JR.i32(at + 1)])
            var w = _bounds[JR.i32(at + 2)]
            var h = _bounds[JR.i32(at + 3)]
            GDSettingsDialog.box(graphics, left, top, w, h, ((_selected == JR.i32(i + 1)) ? accent : GDWeaponHud.DISABLED))
            GDSettingsDialog.text(graphics, (_slots.get(i).locked ? "-" : JR.str(JR.i32(i + 1))), JR.i32(JR.i32(left + JR.idiv(w, 2)) - 4), JR.i32(top + JR.idiv(h, 2)), ((_selected == JR.i32(i + 1)) ? GDWeaponHud.PANEL : GDWeaponHud.TEXT))
            }
        }
        graphics.setColor(color)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "./GDSettingsDialog" for GDSettingsDialog

class GDWeaponHud_Slot is JObject {
  javaClassName { "org.allbinary.game.canvas.GDWeaponHud_Slot" }

  name { _name }
  name=(value) { _name = value }
  magazine { _magazine }
  magazine=(value) { _magazine = value }
  capacity { _capacity }
  capacity=(value) { _capacity = value }
  reserve { _reserve }
  reserve=(value) { _reserve = value }
  locked { _locked }
  locked=(value) { _locked = value }

  initZeroes_GDWeaponHud_Slot() {
    _name = null
    _magazine = 0
    _capacity = 0
    _reserve = 0
    _locked = false
  }
  initFields_GDWeaponHud_Slot() {
            _name = ""
            
            
            
            
  }

  construct new() {
    initZeroes_GDWeaponHud_Slot()
    super()
    initFields_GDWeaponHud_Slot()
  }
}

