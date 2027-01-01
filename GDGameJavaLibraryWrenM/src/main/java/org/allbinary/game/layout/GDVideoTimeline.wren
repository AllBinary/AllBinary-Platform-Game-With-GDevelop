// Generated Code Do Not Modify
// package org.allbinary.game.layout

import "../../../../allbinary_java" for JObject, JException, JR, IllegalArgumentException

// Playback clock for an imported silent clip with equally sized strips of video frames. 
class GDVideoTimeline is JObject {
  javaClassName { "org.allbinary.game.layout.GDVideoTimeline" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDVideoTimeline.new(0, 1, 1, false, 0)
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  frames { _frames }
  frames=(value) { _frames = value }
  stripSize { _stripSize }
  stripSize=(value) { _stripSize = value }
  rate { _rate }
  rate=(value) { _rate = value }
  time { _time }
  time=(value) { _time = value }
  playing { _playing }
  playing=(value) { _playing = value }
  loop { _loop }
  loop=(value) { _loop = value }
  muted { _muted }
  muted=(value) { _muted = value }
  toggleHeld { _toggleHeld }
  toggleHeld=(value) { _toggleHeld = value }
  playingAtToggle { _playingAtToggle }
  playingAtToggle=(value) { _playingAtToggle = value }
  volume { _volume }
  volume=(value) { _volume = value }

  initZeroes_GDVideoTimeline() {
    _frames = 0
    _stripSize = 0
    _rate = 0.0
    _time = 0.0
    _playing = false
    _loop = false
    _muted = false
    _toggleHeld = false
    _playingAtToggle = false
    _volume = 0.0
  }
  initFields_GDVideoTimeline() {
        
        
        
        
        
        
        
        
        
        
  }
    
    construct new(frames, stripSize, rate, loop, volume) {
    initZeroes_GDVideoTimeline()
        super()
        initFields_GDVideoTimeline()
        if ((((frames < 0) || (stripSize < 1)) || !((rate > 0)))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Invalid video dimensions"))
        }
        _frames = frames
        _stripSize = stripSize
        _rate = rate
        _loop = loop
        _volume = JR.dmax(0, JR.dmin(100, volume))
    }
    

    toggleRequested(down) {
        var edge = ((down && !_toggleHeld) && (_frames > 0))
        if (edge) {
            _playingAtToggle = _playing
        }
        _toggleHeld = (down && (_frames > 0))
        return edge
    }
    

    play() {
        if ((_frames == 0)) {
            return
        }
        if ((_time >= this.duration())) {
            _time = 0
        }
        _playing = true
    }
    

    pause() {
        _playing = false
    }
    

    playing() {
        return _playing
    }
    

    wasPlaying() {
        return _playingAtToggle
    }
    

    looping() {
        return _loop
    }
    

    muted() {
        return _muted
    }
    

    loop(enabled) {
        if ((_frames > 0)) {
            _loop = enabled
        }
    }
    

    mute(enabled) {
        if ((_frames > 0)) {
            _muted = enabled
        }
    }
    

    volume(value) {
        if ((_frames > 0)) {
            _volume = JR.dmax(0, JR.dmin(100, value))
        }
    }
    

    volume() {
        return _volume
    }
    

    duration() {
        return (_frames / _rate)
    }
    

    time() {
        return _time
    }
    

    seek(seconds) {
        if (((_frames > 0) && !Double.isNaN(seconds))) {
            _time = JR.dmax(0, JR.dmin(this.duration(), seconds))
        }
    }
    

    advance(milliseconds) {
        if ((!_playing || (milliseconds <= 0))) {
            return
        }
        _time = (_time + (milliseconds * 0.001))
        if ((_time >= this.duration())) {
            if (_loop) {
                _time = (_time % this.duration())
            } else {
                _time = this.duration()
                _playing = false
            }
        }
    }
    

    frame() {
        return (0).max((JR.i32(_frames - 1)).min(JR.d2i(((_time * _rate)))))
    }
    

    strip() {
        return JR.idiv(this.frame(), _stripSize)
    }
    

    offset() {
        return JR.irem(this.frame(), _stripSize)
    }
}

import "../../../../java/lang/Double" for Double

