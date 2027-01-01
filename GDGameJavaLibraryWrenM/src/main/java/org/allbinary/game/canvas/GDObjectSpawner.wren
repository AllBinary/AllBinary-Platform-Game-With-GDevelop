// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner is JObject {
  javaClassName { "org.allbinary.game.canvas.GDObjectSpawner" }

  children { _children }
  children=(value) { _children = value }
  maximum { _maximum }
  maximum=(value) { _maximum = value }
  offsetX { _offsetX }
  offsetX=(value) { _offsetX = value }
  offsetY { _offsetY }
  offsetY=(value) { _offsetY = value }
  last { _last }
  last=(value) { _last = value }
  full { _full }
  full=(value) { _full = value }
  unlimited { _unlimited }
  unlimited=(value) { _unlimited = value }
  capacity { _capacity }
  capacity=(value) { _capacity = value }
  period { _period }
  period=(value) { _period = value }
  spawned { _spawned }
  spawned=(value) { _spawned = value }

  initZeroes_GDObjectSpawner() {
    _children = null
    _maximum = 0
    _offsetX = 0
    _offsetY = 0
    _last = 0
    _full = false
    _unlimited = false
    _capacity = 0
    _period = 0.0
    _spawned = false
  }
  initFields_GDObjectSpawner() {
        _children = ArrayList.new()
        
        
        
        
        
        
        
        
        
  }

  construct new() {
    initZeroes_GDObjectSpawner()
    super()
    initFields_GDObjectSpawner()
  }
    

    configure(period, capacity, maximum, offsetX, offsetY, unlimited) {
        _period = period
        _capacity = capacity
        _maximum = maximum
        _offsetX = offsetX
        _offsetY = offsetY
        _unlimited = unlimited
    }
    

    capacity() {
        return _capacity
    }
    

    period() {
        return _period
    }
    

    active() {
        return _children.size()
    }
    

    spawn(state, owner, target) {
        _spawned = false
        var now = state.sceneTime()
        if (true) {
            var i = JR.i32(_children.size() - 1)
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i - 1)
                }
                jfirst = false
                if (!((i >= 0))) break
            var child = _children.get(i)
            if ((child.isDestroyed() || !target.instances.contains(child))) {
                _children.remove(i)
            }
            }
        }
        if (((_maximum > 0) && (_children.size() >= _maximum))) {
            _full = true
            return
        }
        if ((_full || (now < _last))) {
            _last = now
            _full = false
        }
        if ((((!_unlimited && (_capacity <= 0))) || (JR.i64(now - _last) <= (1000 * _period)))) {
            return
        }
        var child = target.create(state, JR.i32(owner.gdObject.BoundingBoxCenterX() + _offsetX), JR.i32(owner.gdObject.BoundingBoxCenterY() + _offsetY), owner.gdObject.gdLayerName)
        child.linkedGDGameLayerList.add(owner)
        owner.linkedGDGameLayerList.add(child)
        _children.add(child)
        if (!_unlimited) {
            _capacity = JR.i32(_capacity - 1)
        }
        _last = now
        _spawned = true
    }
}

import "../../../../java/util/ArrayList" for ArrayList

