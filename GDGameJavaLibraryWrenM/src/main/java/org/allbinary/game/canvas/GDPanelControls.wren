// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// Translate panel slider limits and steps to the native 0..100 thumb position. 
class GDPanelControls is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPanelControls" }

  values { _values }
  values=(value) { _values = value }
  pending { _pending }
  pending=(value) { _pending = value }

  initZeroes_GDPanelControls() {
    _values = null
    _pending = null
  }
  initFields_GDPanelControls() {
        _values = WeakHashMap.new()
        _pending = WeakHashMap.new()
  }

  construct new() {
    initZeroes_GDPanelControls()
    super()
    initFields_GDPanelControls()
  }
    

    update(state, sliders, min, max, step, initial) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < sliders.size()))) break
            var slider = sliders.get(i)
            if (!_values.containsKey(slider)) {
                var range = GDPanelControls_Range.new(min, max, step)
                _values.put(slider, range)
                range.assign(slider, (_pending.containsKey(slider) ? _pending.remove(slider) : initial))
            }
            var range = _values.get(slider)
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if ((slider.Value() != range.percent)) {
                    slider.setValue(range.percent)
                }
                continue
            }
            if (state.pressing(slider)) {
                var x = state.pressingX(slider)
                var width = (1).max(JR.i32(slider.getX2() - slider.getXP()))
                range.assign(slider, (min + ((((max - min)) * (JR.i32(x - slider.getXP()))) / width)))
            } else if ((slider.Value() != range.percent)) {
                range.assign(slider, (min + ((((max - min)) * slider.Value()) / 100.0)))
            }
            }
        }
    }
    

    set(layer, value) {
        if (_values.containsKey(layer)) {
            _values.get(layer).assign(layer, value)
        } else {
            _pending.put(layer, value)
        }
    }
    

    get(layer) {
        return (_values.containsKey(layer) ? _values.get(layer).value : layer.Value())
    }
    

    reset() {
        _values.clear()
        _pending.clear()
    }
}

import "../../../../java/util/WeakHashMap" for WeakHashMap

class GDPanelControls_Range is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPanelControls_Range" }

  min { _min }
  min=(value) { _min = value }
  max { _max }
  max=(value) { _max = value }
  step { _step }
  step=(value) { _step = value }
  value { _value }
  value=(value) { _value = value }
  percent { _percent }
  percent=(value) { _percent = value }

  initZeroes_GDPanelControls_Range() {
    _min = 0.0
    _max = 0.0
    _step = 0.0
    _value = 0.0
    _percent = 0
  }
  initFields_GDPanelControls_Range() {
            
            
            
            
            
  }
        
        construct new(min, max, step) {
    initZeroes_GDPanelControls_Range()
        super()
        initFields_GDPanelControls_Range()
            _min = min
            _max = max
            _step = step
        }
        

        assign(layer, input) {
            var normalized = ((_step > 0) ? (_min + (JR.round((((input - _min)) / _step)) * _step)) : input)
            _value = JR.dmax(_min, JR.dmin(_max, normalized))
            _percent = ((_max > _min) ? JR.i32(JR.round(((((_value - _min)) * 100) / ((_max - _min))))) : 0)
            layer.setValue(_percent)
        }
}

