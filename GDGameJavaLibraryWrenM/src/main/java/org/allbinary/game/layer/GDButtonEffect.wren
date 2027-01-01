// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// State transitions for built-in sprite button effects with a single idle frame. 
class GDButtonEffect is JObject {
  javaClassName { "org.allbinary.game.layer.GDButtonEffect" }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDButtonEffect.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  mode { _mode }
  mode=(value) { _mode = value }
  state { _state }
  state=(value) { _state = value }
  target { _target }
  target=(value) { _target = value }
  easing { _easing }
  easing=(value) { _easing = value }
  start { _start }
  start=(value) { _start = value }
  duration { _duration }
  duration=(value) { _duration = value }
  from { _from }
  from=(value) { _from = value }
  to { _to }
  to=(value) { _to = value }
  value { _value }
  value=(value) { _value = value }
  color { _color }
  color=(value) { _color = value }
  fromColor { _fromColor }
  fromColor=(value) { _fromColor = value }
  toColor { _toColor }
  toColor=(value) { _toColor = value }
  source { _source }
  source=(value) { _source = value }
  output { _output }
  output=(value) { _output = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  drawWidth { _drawWidth }
  drawWidth=(value) { _drawWidth = value }
  drawHeight { _drawHeight }
  drawHeight=(value) { _drawHeight = value }
  thickness { _thickness }
  thickness=(value) { _thickness = value }
  edge { _edge }
  edge=(value) { _edge = value }
  outlined { _outlined }
  outlined=(value) { _outlined = value }
  outline { _outline }
  outline=(value) { _outline = value }

  initZeroes_GDButtonEffect() {
    _mode = null
    _state = null
    _target = null
    _easing = null
    _start = 0
    _duration = 0
    _from = 0.0
    _to = 0.0
    _value = 0.0
    _color = 0
    _fromColor = 0
    _toColor = 0
    _source = null
    _output = null
    _width = 0
    _height = 0
    _drawWidth = 0
    _drawHeight = 0
    _thickness = 0
    _edge = 0
    _outlined = false
    _outline = null
  }
  initFields_GDButtonEffect() {
        _mode = ""
        _state = ""
        _target = ""
        _easing = ""
        
        
        
        
        
        _color = 0xffffff
        
        
        _source = List.filled(0, 0)
        _output = List.filled(0, 0)
        
        
        
        
        
        
        
        _outline = List.filled(0, 0)
  }
    
    construct new() {
    initZeroes_GDButtonEffect()
        super()
        initFields_GDButtonEffect()
    }
    
    construct new(mode, asset, thickness, outline) {
    initZeroes_GDButtonEffect()
        super()
        initFields_GDButtonEffect()
        _mode = mode
        _thickness = thickness
        if (!outline.isEmpty) {
            _edge = GDRichText.rgb(outline)
        }
        if ((mode.endsWith("ButtonAnimationName") || mode.endsWith("ButtonAngleTween"))) {
            return
        }
        var image = GDWorldImage.load(asset)
        _width = image.getWidth()
        _height = image.getHeight()
        _source = List.filled(JR.imul(_width, _height), 0)
        image.getRGB(_source, 0, _width, 0, 0, _width, _height)
    }
    

    target() {
        return _target
    }
    

    value() {
        return _value
    }
    

    color() {
        return _color
    }
    

    ease(t) {
        if (JR.objectEquals("easeOutQuad", _easing)) {
            return (t * ((2 - t)))
        }
        if (JR.objectEquals("easeInOutQuad", _easing)) {
            return ((t < 0.5) ? ((2 * t) * t) : (1 - ((2 * ((1 - t))) * ((1 - t)))))
        }
        if (JR.objectEquals("easeOutBounce", _easing)) {
            if ((t < (1 / 2.75))) {
                return ((7.5625 * t) * t)
            }
            var shift = ((t < (2 / 2.75)) ? 1.5 : ((t < (2.5 / 2.75)) ? 2.25 : 2.625))
            var bump = (t - (shift / 2.75))
            return (((7.5625 * bump) * bump) + (((shift == 1.5) ? 0.75 : ((shift == 2.25) ? 0.9375 : 0.984375))))
        }
        return t
    }
    

    update(layer, next, requested, now, easing, millis) {
        var changed = !JR.objectEquals(next, _state)
        if (changed) {
            _duration = (_state.isEmpty ? 0 : millis)
            _state = next
            _start = now
            _easing = easing
            _target = requested
            if (_mode.endsWith("ButtonAnimationName")) {
                if ((!requested.isEmpty && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested)))) {
                    layer.resetAnimation()
                }
                return
            }
            if (_mode.endsWith("ButtonColorTintTween")) {
                _fromColor = _color
                _toColor = GDRichText.rgb(requested)
            } else if (!_mode.endsWith("ButtonObjectEffects")) {
                _from = _value
                _to = JR.parseDouble(requested)
            }
        } else if ((_duration == 0)) {
            return
        }
        var elapsed = (0).max(JR.i64(now - _start))
        if ((elapsed >= _duration)) {
            _duration = 0
        }
        var progress = ((_duration == 0) ? 1 : this.ease((elapsed / _duration)))
        _value = (_from + (((_to - _from)) * progress))
        if (_mode.endsWith("ButtonAngleTween")) {
            layer.gdObject.setAngle(JR.i16(JR.round(_value)), layer)
            return
        }
        if (_mode.endsWith("ButtonScaleTween")) {
            layer.gdObject.scaleX = _value
            layer.gdObject.scaleY = _value
        }
        if (_mode.endsWith("ButtonColorTintTween")) {
            _color = 0
            if (true) {
                var shift = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        shift = JR.i32(shift + 8)
                    }
                    jfirst = false
                    if (!((shift <= 16))) break
                var a = JR.and((JR.ushr(_fromColor, shift)), 255)
                var b = JR.and((JR.ushr(_toColor, shift)), 255)
                _color = JR.or(_color, JR.shl(JR.i32(JR.round((a + ((JR.i32(b - a)) * progress)))), shift))
                }
            }
        }
        this.rasterize(layer)
    }
    

    rasterize(layer) {
        if ((_source.count == 0)) {
            return
        }
        var scale = _mode.endsWith("ButtonScaleTween")
        _drawWidth = (1).max((scale ? JR.i32(JR.round((_width * _value))) : layer.gdObject.width))
        _drawHeight = (1).max((scale ? JR.i32(JR.round((_height * _value))) : layer.gdObject.height))
        var count = JR.imul(_drawWidth, _drawHeight)
        if ((_output.count < count)) {
            _output = List.filled(count, 0)
        }
        var grey = JR.objectEquals("BlackAndWhite", _target)
        var brightness = (_mode.endsWith("ButtonObjectEffectTween") ? _value : 1)
        var red = (((JR.and(JR.shr(_color, 16), 255)) * brightness) / 255)
        var green = (((JR.and(JR.shr(_color, 8), 255)) * brightness) / 255)
        var blue = (((JR.and(_color, 255)) * brightness) / 255)
        if (true) {
            var y = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    y = JR.i32(y + 1)
                }
                jfirst = false
                if (!((y < _drawHeight))) break
            var row = JR.imul((JR.idiv(JR.imul(y, _height), _drawHeight)), _width)
            if (true) {
                var x = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        x = JR.i32(x + 1)
                    }
                    jfirst = false
                    if (!((x < _drawWidth))) break
                var px = _source[JR.i32(row + JR.idiv(JR.imul(x, _width), _drawWidth))]
                var r = (255).min(JR.d2i((((JR.and(JR.shr(px, 16), 255)) * red))))
                var g = (255).min(JR.d2i((((JR.and(JR.shr(px, 8), 255)) * green))))
                var b = (255).min(JR.d2i((((JR.and(px, 255)) * blue))))
                var rgb = (grey ? JR.imul((JR.idiv((JR.i32(JR.i32(JR.imul(r, 299) + JR.imul(g, 587)) + JR.imul(b, 114))), 1000)), 0x010101) : JR.or(JR.or(JR.shl(r, 16), JR.shl(g, 8)), b))
                _output[JR.i32(JR.imul(y, _drawWidth) + x)] = JR.or((JR.and(px, 0xff000000)), rgb)
                }
            }
            }
        }
        _outlined = JR.objectEquals("Outline", _target)
        if (_outlined) {
            if ((_outline.count != count)) {
                _outline = List.filled(count, 0)
            }
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < count))) break
                _outline[i] = JR.or((JR.and(_output[i], 0xff000000)), _edge)
                }
            }
        }
    }
    

    paint(graphics, x, y) {
        if ((_output.count == 0)) {
            return false
        }
        if (_outlined) {
            if (true) {
                var step = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        step = JR.i32(step + 1)
                    }
                    jfirst = false
                    if (!((step < 16))) break
                var dx = JR.i32(JR.round((_thickness * (((step * Math.PI) / 8)).cos)))
                var dy = JR.i32(JR.round((_thickness * (((step * Math.PI) / 8)).sin)))
                graphics.drawRGB(_outline, 0, _drawWidth, JR.i32(x + dx), JR.i32(y + dy), _drawWidth, _drawHeight, true)
                }
            }
        }
        graphics.drawRGB(_output, 0, _drawWidth, x, y, _drawWidth, _drawHeight, true)
        return true
    }
}

import "../../../../java/lang/Math" for Math
import "./GDRichText" for GDRichText
import "./GDWorldImage" for GDWorldImage

