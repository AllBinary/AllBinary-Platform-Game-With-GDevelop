// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, NumberFormatException

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
class GDDeviceVibration is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDeviceVibration" }

    static output {
    if (__output_set == null) {
      __output_set = true
      __output = GDDeviceVibration_Output.new()
    }
    return __output
  }
  static output=(value) {
    __output_set = true
    __output = value
  }
    static platformInstalled {
    if (__platformInstalled_set == null) {
      __platformInstalled_set = true
      __platformInstalled = false
    }
    return __platformInstalled
  }
  static platformInstalled=(value) {
    __platformInstalled_set = true
    __platformInstalled = value
  }
    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = List.filled(0, 0)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  pattern { _pattern }
  pattern=(value) { _pattern = value }
  index { _index }
  index=(value) { _index = value }
  remaining { _remaining }
  remaining=(value) { _remaining = value }
  pulseCount { _pulseCount }
  pulseCount=(value) { _pulseCount = value }
  lastPulse { _lastPulse }
  lastPulse=(value) { _lastPulse = value }

  initZeroes_GDDeviceVibration() {
    _pattern = null
    _index = 0
    _remaining = 0
    _pulseCount = 0
    _lastPulse = 0
  }
  initFields_GDDeviceVibration() {
        _pattern = GDDeviceVibration.EMPTY
        
        
        
        
  }

  construct new() {
    initZeroes_GDDeviceVibration()
    super()
    initFields_GDDeviceVibration()
  }
    

    static installPlatform(output) {
        GDDeviceVibration.output = output
        GDDeviceVibration.platformInstalled = true
    }
    

    static installDisplay(output) {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output
        }
    }
    

    pulseCount() {
        return _pulseCount
    }
    

    lastPulse() {
        return _lastPulse
    }
    

    active() {
        return (_index < _pattern.count)
    }
    

    stop() {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0)
        }
        _pattern = GDDeviceVibration.EMPTY
        _index = 0
        _remaining = 0
    }
    

    start(duration) {
        this.stop()
        if ((duration > 0)) {
            this.play([duration])
        }
    }
    

    startPattern(text) {
        var parts = JR.split(text, ",", -1)
        var values = List.filled(parts.count, 0)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < parts.count))) break
            var jerror0 = Fiber.new {
                values[i] = (0).max(JR.parseInt(parts[i].trim(), 10))
            }.try()
            if (jerror0 != null) {
                var jcaught0 = JR.caught(jerror0)
                if (JR.isA(jcaught0, "NumberFormatException")) {
                    var invalid = jcaught0
                return
                } else {
                    Fiber.abort(jcaught0)
                }
            }
            }
        }
        this.stop()
        this.play(values)
    }
    

    play(values) {
        _pattern = values
        _remaining = values[0]
        this.advance(0, true)
    }
    

    advance(elapsed) {
        if ((elapsed > 0)) {
            this.advance(elapsed, false)
        }
    }
    

    advance(elapsed, starting) {
        if (!this.active()) {
            return
        }
        var previous = _index
        var delta = (0).max(elapsed)
        while ((this.active() && (delta >= _remaining))) {
            delta = JR.i64(delta - _remaining)
            _index = JR.i32(_index + 1)
            if (this.active()) {
                _remaining = _pattern[_index]
            }
        }
        if (!this.active()) {
            return
        }
        _remaining = JR.i32(_remaining - JR.i32(delta))
        if ((((JR.and(_index, 1)) == 0) && (((previous != _index) || starting)))) {
            _pulseCount = JR.i32(_pulseCount + 1)
            _lastPulse = _pattern[_index]
            GDDeviceVibration.output.vibrate(_remaining)
        }
    }
}


class GDDeviceVibration_Output is JObject {
  javaClassName { "org.allbinary.game.canvas.GDDeviceVibration_Output" }


  initZeroes_GDDeviceVibration_Output() {
  }
  initFields_GDDeviceVibration_Output() {
  }

  construct new() {
    initZeroes_GDDeviceVibration_Output()
    super()
    initFields_GDDeviceVibration_Output()
  }
        

        vibrate(milliseconds) {
        }
}

