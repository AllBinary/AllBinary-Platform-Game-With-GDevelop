// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
class GDRelativePointer is JObject {
  javaClassName { "org.allbinary.game.canvas.GDRelativePointer" }

    static DEFAULT_TOUCH_SPEED { 2 }
  active { _active }
  active=(value) { _active = value }
  contact { _contact }
  contact=(value) { _contact = value }
  releaseWithContact { _releaseWithContact }
  releaseWithContact=(value) { _releaseWithContact = value }
  contactId { _contactId }
  contactId=(value) { _contactId = value }
  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  sampled { _sampled }
  sampled=(value) { _sampled = value }
  dx { _dx }
  dx=(value) { _dx = value }
  dy { _dy }
  dy=(value) { _dy = value }
  touchSpeed { _touchSpeed }
  touchSpeed=(value) { _touchSpeed = value }

  initZeroes_GDRelativePointer() {
    _active = false
    _contact = false
    _releaseWithContact = false
    _contactId = 0
    _x = 0
    _y = 0
    _sampled = false
    _dx = 0.0
    _dy = 0.0
    _touchSpeed = 0.0
  }
  initFields_GDRelativePointer() {
        
        
        
        
        
        
        
        
        
        _touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
  }

  construct new() {
    initZeroes_GDRelativePointer()
    super()
    initFields_GDRelativePointer()
  }
    

    active() {
        return _active
    }
    

    request(mouseX, mouseY) {
        if (_active) {
            return
        }
        _active = true
        _releaseWithContact = _contact
        if (!_contact) {
            _x = mouseX
            _y = mouseY
        }
        _sampled = true
        _dx = 0
        _dy = 0
    }
    

    exit() {
        _active = false
        _releaseWithContact = false
        _dx = 0
        _dy = 0
    }
    

    reset() {
        this.exit()
        _contact = false
        _sampled = false
        _touchSpeed = GDRelativePointer.DEFAULT_TOUCH_SPEED
    }
    

    pressed(id, point) {
        if ((_contact && (_contactId != id))) {
            return
        }
        _contact = true
        _contactId = id
        _x = point.getX()
        _y = point.getY()
        _sampled = true
    }
    

    moved(id, point, ended) {
        if ((!_contact || (id != _contactId))) {
            return
        }
        if (_active) {
            _dx = (_dx + ((JR.i32(point.getX() - _x)) * _touchSpeed))
            _dy = (_dy + ((JR.i32(point.getY() - _y)) * _touchSpeed))
        }
        _x = point.getX()
        _y = point.getY()
        _sampled = true
        if (ended) {
            _contact = false
            if (_releaseWithContact) {
                this.exit()
            }
        }
    }
    

    hover(mouseX, mouseY) {
        if (((!_active || _contact) || _sampled)) {
            return
        }
        _dx = (_dx + JR.i32(mouseX - _x))
        _dy = (_dy + JR.i32(mouseY - _y))
        _x = mouseX
        _y = mouseY
        _sampled = true
    }
    

    finishFrame() {
        _sampled = false
        _dx = 0
        _dy = 0
    }
}


