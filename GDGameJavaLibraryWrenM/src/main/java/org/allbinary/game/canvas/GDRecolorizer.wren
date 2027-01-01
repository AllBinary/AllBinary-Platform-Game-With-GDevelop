// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
class GDRecolorizer is JObject {
  javaClassName { "org.allbinary.game.canvas.GDRecolorizer" }
  static Hsl { GDRecolorizer_Hsl }
  static Rule { GDRecolorizer_Rule }

    static EMPTY {
    if (__EMPTY_set == null) {
      __EMPTY_set = true
      __EMPTY = GDRecolorizer.new()
    }
    return __EMPTY
  }
  static EMPTY=(value) {
    __EMPTY_set = true
    __EMPTY = value
  }
  rules { _rules }
  rules=(value) { _rules = value }
  sources { _sources }
  sources=(value) { _sources = value }
  rendered { _rendered }
  rendered=(value) { _rendered = value }

  initZeroes_GDRecolorizer() {
    _rules = null
    _sources = null
    _rendered = null
  }
  initFields_GDRecolorizer() {
        
        
        _rendered = HashMap.new()
  }
    
    construct new() {
    initZeroes_GDRecolorizer()
        super()
        initFields_GDRecolorizer()
        _rules = List.filled(0, null)
        _sources = JR.listOf(0, Fn.new { List.filled(0, null) })
    }
    
    construct new(previous, sources, rule) {
    initZeroes_GDRecolorizer()
        super()
        initFields_GDRecolorizer()
        _sources = sources
        _rules = List.filled(JR.i32(previous.rules.count + 1), null)
        JR.arraycopy(previous.rules, 0, _rules, 0, previous.rules.count)
        _rules[previous.rules.count] = rule
    }
    

    static apply(pixels, rules) {
        var pixel = GDRecolorizer_Hsl.new(0)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < pixels.count))) break
            var color = pixels[i]
            if (((JR.ushr(color, 24)) == 0)) {
                continue
            }
            pixel.set(color)
            if (true) {
                var j = JR.i32(rules.count - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        j = JR.i32(j - 1)
                    }
                    jfirst = false
                    if (!((j >= 0))) break
                if (rules[j].matches(pixel)) {
                    pixels[i] = JR.or((JR.and(color, 0xff000000)), rules[j].rgb(pixel))
                    break
                }
                }
            }
            }
        }
    }
    

    frame(animation, frame) {
        var frames = _sources[(0).max((animation).min(JR.i32(_sources.count - 1)))]
        var source = frames[JR.floorMod(frame, frames.count)]
        if (!_rendered.containsKey(source)) {
            var image = source.getSource()
            var width = image.getWidth()
            var height = image.getHeight()
            var pixels = List.filled(JR.imul(width, height), 0)
            image.getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, _rules)
            var mapped = GDWorldImage.new(image)
            mapped.setFrame(pixels)
            _rendered.put(source, mapped)
        }
        return _rendered.get(source)
    }
}

import "../../../../java/util/HashMap" for HashMap
import "../../../../org/allbinary/game/layer/GDWorldImage" for GDWorldImage
import "./GDInstructionOperands" for GDInstructionOperands

class GDRecolorizer_Hsl is JObject {
  javaClassName { "org.allbinary.game.canvas.GDRecolorizer_Hsl" }

  hue { _hue }
  hue=(value) { _hue = value }
  saturation { _saturation }
  saturation=(value) { _saturation = value }
  lightness { _lightness }
  lightness=(value) { _lightness = value }

  initZeroes_GDRecolorizer_Hsl() {
    _hue = 0.0
    _saturation = 0.0
    _lightness = 0.0
  }
  initFields_GDRecolorizer_Hsl() {
            
            
            
  }
        
        construct new(color) {
    initZeroes_GDRecolorizer_Hsl()
        super()
        initFields_GDRecolorizer_Hsl()
            this.set(color)
        }
        

        set(color) {
            var r = ((JR.and(JR.shr(color, 16), 255)) / 255.0)
            var g = ((JR.and(JR.shr(color, 8), 255)) / 255.0)
            var b = ((JR.and(color, 255)) / 255.0)
            var high = JR.dmax(r, JR.dmax(g, b))
            var low = JR.dmin(r, JR.dmin(g, b))
            var range = (high - low)
            _lightness = (((high + low)) / 2)
            if ((range == 0)) {
                _hue = 0
                _saturation = 0
            } else {
                _saturation = (range / (((_lightness > 0.5) ? ((2 - high) - low) : (high + low))))
                if ((high == r)) {
                    _hue = ((((g - b)) / range) + (((g < b) ? 6 : 0)))
                } else if ((high == g)) {
                    _hue = ((((b - r)) / range) + 2)
                } else {
                    _hue = ((((r - g)) / range) + 4)
                }
                _hue = (_hue / 6)
            }
        }
}

class GDRecolorizer_Rule is JObject {
  javaClassName { "org.allbinary.game.canvas.GDRecolorizer_Rule" }

  from { _from }
  from=(value) { _from = value }
  to { _to }
  to=(value) { _to = value }
  hueScope { _hueScope }
  hueScope=(value) { _hueScope = value }
  saturationScope { _saturationScope }
  saturationScope=(value) { _saturationScope = value }
  lightnessScope { _lightnessScope }
  lightnessScope=(value) { _lightnessScope = value }

  initZeroes_GDRecolorizer_Rule() {
    _from = null
    _to = null
    _hueScope = 0.0
    _saturationScope = 0.0
    _lightnessScope = 0.0
  }
  initFields_GDRecolorizer_Rule() {
            
            
            
            
            
  }
        
        construct new(from, to, hue, saturation, lightness) {
    initZeroes_GDRecolorizer_Rule()
        super()
        initFields_GDRecolorizer_Rule()
            _from = GDRecolorizer_Hsl.new(from)
            _to = GDRecolorizer_Hsl.new(to)
            _hueScope = JR.dmax(0, (hue / 360))
            _saturationScope = JR.dmax(0, (saturation / 100))
            _lightnessScope = JR.dmax(0, (lightness / 100))
        }
        

        static clamp(value) {
            return JR.dmax(0, JR.dmin(1, value))
        }
        

        static wrap(value) {
            return (value - (value).floor)
        }
        

        matches(pixel) {
            var difference = (GDRecolorizer_Rule.wrap(((pixel.hue - _from.hue) + 0.5)) - 0.5)
            return (((((_hueScope >= 0.5) || ((difference).abs <= _hueScope))) && (((pixel.saturation - _from.saturation)).abs <= _saturationScope)) && (((pixel.lightness - _from.lightness)).abs <= _lightnessScope))
        }
        

        rgb(pixel) {
            var hue = (360 * (((pixel.saturation == 0) ? _to.hue : GDRecolorizer_Rule.wrap(((pixel.hue - _from.hue) + _to.hue)))))
            var saturation = ((pixel.lightness > 0.999) ? _to.saturation : GDRecolorizer_Rule.clamp(((pixel.saturation + _to.saturation) - _from.saturation)))
            var lightness = GDRecolorizer_Rule.clamp(((pixel.lightness + _to.lightness) - _from.lightness))
            return JR.or(JR.or(JR.shl(GDInstructionOperands.channel(hue, saturation, lightness, 0), 16), JR.shl(GDInstructionOperands.channel(hue, saturation, lightness, 8), 8)), GDInstructionOperands.channel(hue, saturation, lightness, 4))
        }
}

