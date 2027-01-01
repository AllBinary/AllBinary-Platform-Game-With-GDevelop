// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Grid and map buttons use the authored tile order, including snake layouts. 
class GDLevelSelector is JObject {
  javaClassName { "org.allbinary.game.layer.GDLevelSelector" }

    static NONE {
    if (__NONE_set == null) {
      __NONE_set = true
      __NONE = GDLevelSelector.new()
    }
    return __NONE
  }
  static NONE=(value) {
    __NONE_set = true
    __NONE = value
  }
  positions { _positions }
  positions=(value) { _positions = value }
  total { _total }
  total=(value) { _total = value }
  slots { _slots }
  slots=(value) { _slots = value }
  atlas { _atlas }
  atlas=(value) { _atlas = value }
  showStars { _showStars }
  showStars=(value) { _showStars = value }
  stars { _stars }
  stars=(value) { _stars = value }
  unlocked { _unlocked }
  unlocked=(value) { _unlocked = value }
  chosen { _chosen }
  chosen=(value) { _chosen = value }
  page { _page }
  page=(value) { _page = value }

  initZeroes_GDLevelSelector() {
    _positions = null
    _total = 0
    _slots = 0
    _atlas = null
    _showStars = false
    _stars = null
    _unlocked = 0
    _chosen = 0
    _page = 0
  }
  initFields_GDLevelSelector() {
        
        
        
        
        
        _stars = List.filled(0, null)
        
        
        
  }
    
    construct new() {
    initZeroes_GDLevelSelector()
        super()
        initFields_GDLevelSelector()
        _positions = List.filled(0, 0)
        _total = 0
        _slots = 0
        _atlas = List.filled(0, null)
        _showStars = false
    }
    
    construct new(resource, count, available, showStars, positions) {
    initZeroes_GDLevelSelector()
        super()
        initFields_GDLevelSelector()
        _positions = positions
        _total = count
        _unlocked = available
        _slots = JR.i32(JR.idiv(positions.count, 2) - 3)
        _showStars = showStars
        _atlas = [GDWorldImage.load(resource)]
    }
    

    setStars(values) {
        _stars = values
    }
    

    goToLevel(level) {
        if ((_slots > 0)) {
            _page = JR.idiv((0).max(JR.i32((level).min(_total) - 1)), _slots)
        }
    }
    

    click(x, y) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.i32(_slots + 2)))) break
            var dx = JR.i32(x - _positions[JR.imul(i, 2)])
            var dy = JR.i32(y - _positions[JR.i32(JR.imul(i, 2) + 1)])
            var size = ((i < _slots) ? 96 : 64)
            if (((((dx < 0) || (dy < 0)) || (dx >= size)) || (dy >= size))) {
                continue
            }
            if ((i == _slots)) {
                _page = (0).max(JR.i32(_page - 1))
            } else if ((i > _slots)) {
                if ((JR.imul((JR.i32(_page + 1)), _slots) < _total)) {
                    _page = JR.i32(_page + 1)
                }
            } else {
                var level = JR.i32(JR.i32(JR.imul(_page, _slots) + i) + 1)
                if (((level <= _unlocked) && (level <= _total))) {
                    _chosen = level
                }
            }
            return
            }
        }
    }
    

    region(graphics, index, width, height, x, y) {
        graphics.drawRegion(_atlas[0], JR.imul(JR.irem(index, 10), 96), JR.imul(JR.idiv(index, 10), 96), width, height, 0, x, y, JR.or(Graphics.TOP, Graphics.LEFT))
    }
    

    paint(graphics, x, y) {
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < _slots))) break
            var level = JR.i32(JR.i32(JR.imul(_page, _slots) + i) + 1)
            if ((level > _total)) {
                break
            }
            var left = JR.i32(x + _positions[JR.imul(2, i)])
            var top = JR.i32(y + _positions[JR.i32(JR.imul(2, i) + 1)])
            this.region(graphics, ((level <= _unlocked) ? level : 0), 96, 96, left, top)
            if (_showStars) {
                var score = (((level <= _stars.count) && (_stars[JR.i32(level - 1)] is Num)) ? JR.intValue((_stars[JR.i32(level - 1)])) : 0)
                this.region(graphics, JR.i32(JR.i32(_total + 1) + (0).max((3).min(score))), 91, 35, JR.i32(left + 2), JR.i32(top + 98))
            }
            }
        }
        if ((_total > _slots)) {
            this.region(graphics, JR.i32(JR.i32(_total + 7) + _page), 96, 40, JR.i32(x + _positions[JR.i32(_positions.count - 2)]), JR.i32(y + _positions[JR.i32(_positions.count - 1)]))
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < 2))) break
                var offset = JR.imul(2, (JR.i32(_slots + i)))
                this.region(graphics, JR.i32(JR.i32(_total + 5) + i), 64, 64, JR.i32(x + _positions[offset]), JR.i32(y + _positions[JR.i32(offset + 1)]))
                }
            }
        }
    }
}

import "../../../../javax/microedition/lcdui/Graphics" for Graphics
import "./GDWorldImage" for GDWorldImage

