// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// One running flash per behavior and object, advanced in layer time. 
class GDFlash is JObject {
  javaClassName { "org.allbinary.game.canvas.GDFlash" }

  kind { _kind }
  kind=(value) { _kind = value }
  halfPeriod { _halfPeriod }
  halfPeriod=(value) { _halfPeriod = value }
  elapsed { _elapsed }
  elapsed=(value) { _elapsed = value }
  duration { _duration }
  duration=(value) { _duration = value }
  running { _running }
  running=(value) { _running = value }
  original { _original }
  original=(value) { _original = value }
  opacity { _opacity }
  opacity=(value) { _opacity = value }
  target { _target }
  target=(value) { _target = value }
  color { _color }
  color=(value) { _color = value }
  tint { _tint }
  tint=(value) { _tint = value }
  effect { _effect }
  effect=(value) { _effect = value }

  initZeroes_GDFlash() {
    _kind = null
    _halfPeriod = 0.0
    _elapsed = 0
    _duration = 0
    _running = false
    _original = false
    _opacity = 0.0
    _target = 0.0
    _color = null
    _tint = null
    _effect = null
  }
  initFields_GDFlash() {
        
        
        
        
        
        
        
        
        
        
        _effect = ""
  }
    
    construct new(kind, period) {
    initZeroes_GDFlash()
        super()
        initFields_GDFlash()
        _kind = kind
        _halfPeriod = period
    }
    

    running() {
        return _running
    }
    

    period() {
        return _halfPeriod
    }
    

    period(seconds) {
        _halfPeriod = JR.dmax(0.001, seconds)
    }
    

    start(layer, state, seconds, tint, target, effect) {
        if ((_running && !JR.objectEquals(_effect, effect))) {
            this.stop(layer, state)
        }
        if (!_running) {
            _color = layer.gdObject.basicColor
            _opacity = layer.gdObject.opacity
            _original = (JR.objectEquals(_kind, "FlashEffect") ? (state.effects(layer).getOrDefault(effect, "false") == "true") : layer.isVisible())
            _running = true
            _elapsed = 0
        }
        _tint = tint
        _effect = effect
        _target = JR.dmax(0, JR.dmin(255, target))
        _duration = ((seconds > 0) ? JR.i64(_elapsed + (1).max(JR.round((seconds * 1000)))) : 0)
        this.step(layer, state, 0)
    }
    

    stop(layer, state) {
        if (_running) {
            _running = false
            this.apply(layer, state, false, 0)
        }
    }
    

    step(layer, state, delta) {
        if (!_running) {
            return
        }
        _elapsed = JR.i64(_elapsed + delta)
        if (((_duration > 0) && (_elapsed >= _duration))) {
            this.stop(layer, state)
            return
        }
        var phase = ((_elapsed / JR.dmax(1.0, (1000 * _halfPeriod))) % 2)
        var t = ((phase <= 1) ? phase : (2 - phase))
        var ease = ((t < 0.5) ? (((4 * t) * t) * t) : (1 - (((4 * ((1 - t))) * ((1 - t))) * ((1 - t)))))
        this.apply(layer, state, (phase < 1), ease)
    }
    

    apply(layer, state, on, ease) {
        var jswitch0 = _kind
        if (jswitch0 == "Flash") {
                layer.setVisible((on != _original))
                
        } else if (jswitch0 == "FlashColor") {
                layer.gdObject.basicColor = (on ? _tint : _color)
                layer.setBasicColor(layer.gdObject.basicColor)
                
        } else if (jswitch0 == "FlashOpacity") {
                layer.gdObject.opacity = ((_opacity + (((_target - _opacity)) * ease)))
                layer.updateGDObject(0)
                
        } else if (jswitch0 == "FlashEffect") {
                state.effects(layer).put(_effect, JR.str((on != _original)))
                
        }
    }
}


