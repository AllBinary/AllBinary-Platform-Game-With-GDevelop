// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
class GDFlashTransition is JObject {
  javaClassName { "org.allbinary.game.canvas.GDFlashTransition" }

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
  clock { _clock }
  clock=(value) { _clock = value }
  start { _start }
  start=(value) { _start = value }
  duration { _duration }
  duration=(value) { _duration = value }
  color { _color }
  color=(value) { _color = value }
  opacity { _opacity }
  opacity=(value) { _opacity = value }
  type { _type }
  type=(value) { _type = value }
  direction { _direction }
  direction=(value) { _direction = value }
  row { _row }
  row=(value) { _row = value }

  initZeroes_GDFlashTransition() {
    _clock = null
    _start = 0
    _duration = 0
    _color = 0
    _opacity = 0
    _type = null
    _direction = null
    _row = null
  }
  initFields_GDFlashTransition() {
        
        
        
        
        
        
        
        _row = List.filled(0, 0)
  }
    
    construct new(clock, color, seconds, type, direction, opacity) {
    initZeroes_GDFlashTransition()
        super()
        initFields_GDFlashTransition()
        _clock = clock
        _start = clock.sceneTime()
        _duration = (0).max(JR.round((seconds * 1000)))
        _color = JR.and(color, 0xffffff)
        _opacity = ((opacity <= 0) ? 255 : (255).min(opacity))
        _type = (type.isEmpty ? "Flash" : type)
        _direction = direction
    }
    

    ended() {
        return (JR.i64(_clock.sceneTime() - _start) >= _duration)
    }
    

    progress() {
        var elapsed = (0).max(JR.i64(_clock.sceneTime() - _start))
        var t = ((_duration == 0) ? 1 : JR.dmin(1.0, (elapsed / _duration)))
        if (JR.objectEquals(_direction, "Backward")) {
            return (1 - t)
        }
        if (JR.objectEquals(_direction, "Both")) {
            return JR.dmin((2 * t), (2 * ((1 - t))))
        }
        return t
    }
    

    paint(graphics) {
        var progress = this.progress()
        if ((progress <= 0)) {
            return
        }
        var left = graphics.getClipX()
        var top = graphics.getClipY()
        var width = graphics.getClipWidth()
        var height = graphics.getClipHeight()
        if (((width <= 0) || (height <= 0))) {
            return
        }
        var alpha = (JR.objectEquals(_type, "Flash") ? JR.i32(JR.round((progress * _opacity))) : _opacity)
        if ((alpha == 0)) {
            return
        }
        var w = (JR.objectEquals(_type, "Horizontal") ? JR.i32(JR.round((progress * width))) : width)
        var h = (JR.objectEquals(_type, "Vertical") ? JR.i32(JR.round((progress * height))) : height)
        if (((w == 0) || (h == 0))) {
            return
        }
        var circle = (JR.objectEquals(_type, "Circular") && (progress < 1))
        var radius = JR.d2i((((((JR.hypot(width, height) * 0.5) + 1)) * progress)).ceil)
        if ((alpha == 255)) {
            var original = graphics.getColor()
            var jerror0 = Fiber.new {
                graphics.setColor(JR.or(0xff000000, _color))
                if (circle) {
                    graphics.fillArc(JR.i32(JR.i32(left + JR.idiv(width, 2)) - radius), JR.i32(JR.i32(top + JR.idiv(height, 2)) - radius), JR.imul(radius, 2), JR.imul(radius, 2), 0, 360)
                } else {
                    graphics.fillRect(left, top, w, h)
                }
            }.try()
            if (true) {
                graphics.setColor(original)
            }
            if (jerror0 != null) Fiber.abort(jerror0)
            return
        }
        if ((_row.count < w)) {
            _row = List.filled(w, 0)
        }
        Arrays.fill(_row, JR.or((JR.shl(alpha, 24)), _color))
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < h))) break
            var inset = 0
            if (circle) {
                var dy = JR.i32(y - JR.idiv(height, 2))
                if ((JR.i32((dy).abs) >= radius)) {
                    continue
                }
                var half = JR.d2i((((radius * radius) - (dy * dy))).sqrt)
                inset = (0).max(JR.i32(JR.idiv(width, 2) - half))
            }
            graphics.drawRGB(_row, 0, w, JR.i32(left + inset), JR.i32(top + y), JR.i32(w - JR.imul(2, inset)), 1, true)
            }
        }
    }
}

import "../../../../java/util/Arrays" for Arrays

