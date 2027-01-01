// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception

// Updates position relative to the layer's current position, including camera scrolling. 
class GDPositionTweens is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPositionTweens" }

  lockObject { _lockObject }
  lockObject=(value) { _lockObject = value }
  active { _active }
  active=(value) { _active = value }
  sceneTransitions { _sceneTransitions }
  sceneTransitions=(value) { _sceneTransitions = value }
  cameraTransitions { _cameraTransitions }
  cameraTransitions=(value) { _cameraTransitions = value }
  completed { _completed }
  completed=(value) { _completed = value }

  initZeroes_GDPositionTweens() {
    _lockObject = null
    _active = null
    _sceneTransitions = null
    _cameraTransitions = null
    _completed = null
  }
  initFields_GDPositionTweens() {
        _lockObject = JObject.new()
        _active = ArrayList.new()
        _sceneTransitions = ArrayList.new()
        _cameraTransitions = ArrayList.new()
        _completed = WeakHashMap.new()
  }

  construct new() {
    initZeroes_GDPositionTweens()
    super()
    initFields_GDPositionTweens()
  }
    

    static eased(t, easing) {
        var progress = 0.0
        if ((JR.objectEquals("swingFrom", easing) || JR.objectEquals("easeInBack", easing))) {
            progress = ((t * t) * (((2.70158 * t) - 1.70158)))
        } else if ((JR.objectEquals("swingTo", easing) || JR.objectEquals("easeOutBack", easing))) {
            var u = (t - 1)
            progress = (((u * u) * (((2.70158 * u) + 1.70158))) + 1)
        } else if (JR.objectEquals("bouncePast", easing)) {
            var center = ((t < (1 / 2.75)) ? 0 : ((t < (2 / 2.75)) ? 1.5 : ((t < (2.5 / 2.75)) ? 2.25 : 2.625)))
            var distance = ((2.75 * t) - center)
            progress = ((center == 0) ? (distance * distance) : ((((center == 1.5) ? 1.25 : ((center == 2.25) ? 1.0625 : 1.015625))) - (distance * distance)))
        } else if (JR.objectEquals("easeOutQuad", easing)) {
            progress = (t * ((2 - t)))
        } else if (JR.objectEquals("easeInOutQuad", easing)) {
            progress = ((t < 0.5) ? ((2 * t) * t) : (1 - ((2 * ((1 - t))) * ((1 - t)))))
        } else if (JR.objectEquals("easeInOutCubic", easing)) {
            progress = ((t < 0.5) ? (((4 * t) * t) * t) : (1 - (((4 * ((1 - t))) * ((1 - t))) * ((1 - t)))))
        } else if (JR.objectEquals("easeInOutSine", easing)) {
            progress = (((1 - ((t * Math.PI)).cos)) / 2)
        } else if (JR.objectEquals("easeOutSine", easing)) {
            progress = (((t * Math.PI) / 2)).sin
        } else if (JR.objectEquals("easeOutExpo", easing)) {
            progress = ((t >= 1) ? 1 : (1 - (2).pow((-10 * t))))
        } else if (JR.objectEquals("easeOutCubic", easing)) {
            var inverse = (1 - t)
            progress = (1 - ((inverse * inverse) * inverse))
        } else if (JR.objectEquals("easeInCirc", easing)) {
            progress = (1 - (JR.dmax(0, (1 - (t * t)))).sqrt)
        } else if (JR.objectEquals("easeInCubic", easing)) {
            progress = ((t * t) * t)
        } else {
            progress = t
        }
        return progress
    }
    

    startCamera(state, name, layer, x, y, easing, duration) {
        if (true) {
            if (true) {
                var i = JR.i32(_cameraTransitions.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i - 1)
                    }
                    jfirst = false
                    if (!((i >= 0))) break
                var prior = _cameraTransitions.get(i)
                if ((JR.objectEquals(prior.name, name) || JR.objectEquals(prior.layer, layer))) {
                    _cameraTransitions.remove(i)
                }
                }
            }
            var camera = GDPositionTweens_CameraTransition.new(state, name, layer, x, y, easing, duration)
            if (!camera.update(camera.start)) {
                _cameraTransitions.add(camera)
            }
        }
    }
    

    startSceneVariable(scene, variables, name, path, target, easing, start, duration) {
        if (true) {
            if (true) {
                var index = JR.i32(_sceneTransitions.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                if (JR.objectEquals(_sceneTransitions.get(index).name, name)) {
                    _sceneTransitions.remove(index)
                }
                }
            }
            var transition = GDPositionTweens_SceneTransition.new(scene, variables, name, path, target, easing, start, duration)
            if (!transition.update(start)) {
                _sceneTransitions.add(transition)
            }
        }
    }
    

    startVariable(layer, name, path, variables, target, easing, start, duration, destroy) {
        this.schedule(GDPositionTweens_VariableTransition.new(layer, name, path, variables, target, easing, start, duration, destroy))
    }
    

    stop(layer, name, finish) {
        if (true) {
            if (true) {
                var index = JR.i32(_active.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var item = _active.get(index)
                if (((item.layer == layer) && JR.objectEquals(item.name, name))) {
                    _active.remove(index)
                    if ((finish && item.update((item.start + item.duration)))) {
                        this.complete(item)
                    }
                }
                }
            }
        }
    }
    

    clear() {
        if (true) {
            _active.clear()
            _sceneTransitions.clear()
            _cameraTransitions.clear()
            _completed.clear()
        }
    }
    

    finished(layer, name) {
        if (true) {
            return (_completed.containsKey(layer.gdObject) && _completed.get(layer.gdObject).contains(name))
        }
    }
    

    complete(transition) {
        if (((transition.layer.gdObject != transition.owner) || JR.isDestroyed(transition.layer))) {
            _completed.remove(transition.owner)
            return
        }
        if (!_completed.containsKey(transition.layer.gdObject)) {
            _completed.put(transition.layer.gdObject, HashSet.new())
        }
        _completed.get(transition.layer.gdObject).add(transition.name)
    }
    

    progress(layer, name, now) {
        if (true) {
            for (item in JR.iterable(_active)) {
                if ((((item.layer == layer) && (item.owner == layer.gdObject)) && JR.objectEquals(item.name, name))) {
                    return item.progress(now)
                }
            }
            return (this.finished(layer, name) ? 1.0 : 0.0)
        }
    }
    

    playing(layer, name) {
        if (true) {
            for (item in JR.iterable(_active)) {
                if ((((item.layer == layer) && (item.owner == layer.gdObject)) && JR.objectEquals(item.name, name))) {
                    return true
                }
            }
            return false
        }
    }
    

    start(layer, name, horizontal, target, easing, now, duration, destroy) {
        this.schedule(GDPositionTweens_Transition.new(layer, name, horizontal, target, easing, now, duration, destroy))
    }
    

    startSize(layer, name, width, target, easing, now, duration, destroy) {
        var item = GDPositionTweens_Transition.new(layer, name, width, target, easing, now, duration, destroy)
        item.resizing = true
        item.initialSize = (width ? layer.gdObject.width : layer.gdObject.height)
        item.distance = (target - item.initialSize)
        this.schedule(item)
    }
    

    startOpacity(layer, name, target, easing, now, duration, destroy) {
        var transition = GDPositionTweens_Transition.new(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.alpha = true
        transition.initialOpacity = layer.gdObject.opacity
        transition.distance = (JR.dmax(0, JR.dmin(255, target)) - transition.initialOpacity)
        this.schedule(transition)
    }
    

    startScale(layer, name, x, y, easing, now, duration, destroy) {
        var transition = GDPositionTweens_Transition.new(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.scaling = true
        transition.initialScaleX = layer.gdObject.scaleX
        transition.initialScaleY = layer.gdObject.scaleY
        transition.distance = (x - transition.initialScaleX)
        transition.otherDistance = (y - transition.initialScaleY)
        layer.setScalable()
        this.schedule(transition)
    }
    

    startAngle(layer, name, target, easing, now, duration, destroy) {
        var transition = GDPositionTweens_Transition.new(layer, name, true, layer.getXP(), easing, now, duration, destroy)
        transition.angular = true
        transition.initialAngle = layer.gdObject.Angle()
        transition.distance = (target - transition.initialAngle)
        this.schedule(transition)
    }
    

    startPosition(layer, name, x, y, easing, now, duration, destroy) {
        var transition = GDPositionTweens_Transition.new(layer, name, true, x, easing, now, duration, destroy)
        transition.otherDistance = (y - layer.getYP())
        this.schedule(transition)
    }
    

    schedule(next) {
        if (true) {
            if (true) {
                var index = JR.i32(_active.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var item = _active.get(index)
                if (((item.layer == next.layer) && JR.objectEquals(item.name, next.name))) {
                    _active.remove(index)
                }
                }
            }
            if (_completed.containsKey(next.layer.gdObject)) {
                _completed.get(next.layer.gdObject).remove(next.name)
            }
            if (next.update(next.start)) {
                this.complete(next)
            } else {
                _active.add(next)
            }
        }
    }
    

    update(now) {
        if (true) {
            if (true) {
                var index = JR.i32(_cameraTransitions.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                if (_cameraTransitions.get(index).update(now)) {
                    _cameraTransitions.remove(index)
                }
                }
            }
            if (true) {
                var index = JR.i32(_sceneTransitions.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                if (_sceneTransitions.get(index).update(now)) {
                    _sceneTransitions.remove(index)
                }
                }
            }
            if (true) {
                var index = JR.i32(_active.size() - 1)
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index - 1)
                    }
                    jfirst = false
                    if (!((index >= 0))) break
                var transition = _active.get(index)
                if (transition.update(now)) {
                    _active.remove(index)
                    this.complete(transition)
                }
                }
            }
        }
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/HashSet" for HashSet
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../java/lang/Math" for Math

class GDPositionTweens_CameraTransition is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPositionTweens_CameraTransition" }

  state { _state }
  state=(value) { _state = value }
  name { _name }
  name=(value) { _name = value }
  layer { _layer }
  layer=(value) { _layer = value }
  easing { _easing }
  easing=(value) { _easing = value }
  fromX { _fromX }
  fromX=(value) { _fromX = value }
  fromY { _fromY }
  fromY=(value) { _fromY = value }
  toX { _toX }
  toX=(value) { _toX = value }
  toY { _toY }
  toY=(value) { _toY = value }
  start { _start }
  start=(value) { _start = value }
  duration { _duration }
  duration=(value) { _duration = value }

  initZeroes_GDPositionTweens_CameraTransition() {
    _state = null
    _name = null
    _layer = null
    _easing = null
    _fromX = 0
    _fromY = 0
    _toX = 0.0
    _toY = 0.0
    _start = 0
    _duration = 0
  }
  initFields_GDPositionTweens_CameraTransition() {
            
            
            
            
            
            
            
            
            
            
  }
        
        construct new(state, name, layer, x, y, easing, duration) {
    initZeroes_GDPositionTweens_CameraTransition()
        super()
        initFields_GDPositionTweens_CameraTransition()
            _state = state
            _name = name
            _layer = layer
            _easing = easing
            _fromX = state.cameraLeft(layer)
            _fromY = state.cameraTop(layer)
            _toX = x
            _toY = y
            _start = state.sceneTime()
            _duration = duration
        }
        

        update(now) {
            var t = ((_duration <= 0) ? 1 : JR.dmax(0, JR.dmin(1, ((JR.i64(now - _start)) / _duration))))
            var progress = ((t >= 1) ? 1 : GDPositionTweens.eased(t, _easing))
            _state.centerWorldView(_layer, JR.i32(JR.round((_fromX + (((_toX - _fromX)) * progress)))), JR.i32(JR.round((_fromY + (((_toY - _fromY)) * progress)))))
            return (t >= 1)
        }
}

class GDPositionTweens_SceneTransition is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPositionTweens_SceneTransition" }

  scene { _scene }
  scene=(value) { _scene = value }
  variables { _variables }
  variables=(value) { _variables = value }
  name { _name }
  name=(value) { _name = value }
  path { _path }
  path=(value) { _path = value }
  easing { _easing }
  easing=(value) { _easing = value }
  initial { _initial }
  initial=(value) { _initial = value }
  target { _target }
  target=(value) { _target = value }
  start { _start }
  start=(value) { _start = value }
  duration { _duration }
  duration=(value) { _duration = value }

  initZeroes_GDPositionTweens_SceneTransition() {
    _scene = null
    _variables = null
    _name = null
    _path = null
    _easing = null
    _initial = 0.0
    _target = 0.0
    _start = 0
    _duration = 0
  }
  initFields_GDPositionTweens_SceneTransition() {
            
            
            
            
            
            
            
            
            
  }
        
        construct new(scene, variables, name, path, target, easing, start, duration) {
    initZeroes_GDPositionTweens_SceneTransition()
        super()
        initFields_GDPositionTweens_SceneTransition()
            _scene = scene
            _variables = variables
            _name = name
            _path = path
            _target = target
            _easing = easing
            _start = start
            _duration = duration
            var value = variables.get(scene, path)
            _initial = ((value is Num) ? JR.doubleValue((value)) : 0)
        }
        

        update(now) {
            var t = ((_duration <= 0) ? 1 : JR.dmin(1, JR.dmax(0, ((JR.i64(now - _start)) / _duration))))
            var value = ((t >= 1) ? _target : (_initial + (((_target - _initial)) * GDPositionTweens.eased(t, _easing))))
            _variables.set(_scene, _path, value)
            return (t >= 1)
        }
}

class GDPositionTweens_Transition is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPositionTweens_Transition" }

  layer { _layer }
  layer=(value) { _layer = value }
  owner { _owner }
  owner=(value) { _owner = value }
  name { _name }
  name=(value) { _name = value }
  horizontal { _horizontal }
  horizontal=(value) { _horizontal = value }
  distance { _distance }
  distance=(value) { _distance = value }
  angular { _angular }
  angular=(value) { _angular = value }
  resizing { _resizing }
  resizing=(value) { _resizing = value }
  scaling { _scaling }
  scaling=(value) { _scaling = value }
  initialScaleX { _initialScaleX }
  initialScaleX=(value) { _initialScaleX = value }
  initialScaleY { _initialScaleY }
  initialScaleY=(value) { _initialScaleY = value }
  initialSize { _initialSize }
  initialSize=(value) { _initialSize = value }
  alpha { _alpha }
  alpha=(value) { _alpha = value }
  initialOpacity { _initialOpacity }
  initialOpacity=(value) { _initialOpacity = value }
  initialAngle { _initialAngle }
  initialAngle=(value) { _initialAngle = value }
  easing { _easing }
  easing=(value) { _easing = value }
  start { _start }
  start=(value) { _start = value }
  duration { _duration }
  duration=(value) { _duration = value }
  destroy { _destroy }
  destroy=(value) { _destroy = value }
  advanced { _advanced }
  advanced=(value) { _advanced = value }
  otherDistance { _otherDistance }
  otherDistance=(value) { _otherDistance = value }
  otherAdvanced { _otherAdvanced }
  otherAdvanced=(value) { _otherAdvanced = value }

  initZeroes_GDPositionTweens_Transition() {
    _layer = null
    _owner = null
    _name = null
    _horizontal = false
    _distance = 0.0
    _angular = false
    _resizing = false
    _scaling = false
    _initialScaleX = 0.0
    _initialScaleY = 0.0
    _initialSize = 0
    _alpha = false
    _initialOpacity = 0.0
    _initialAngle = 0
    _easing = null
    _start = 0
    _duration = 0
    _destroy = false
    _advanced = 0
    _otherDistance = 0.0
    _otherAdvanced = 0
  }
  initFields_GDPositionTweens_Transition() {
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
            
  }
        
        construct new(layer, name, horizontal, target, easing, start, duration, destroy) {
    initZeroes_GDPositionTweens_Transition()
        super()
        initFields_GDPositionTweens_Transition()
            _layer = layer
            _owner = layer.gdObject
            _name = name
            _horizontal = horizontal
            _distance = (target - ((horizontal ? layer.getXP() : layer.getYP())))
            _easing = easing
            _start = start
            _duration = duration
            _destroy = destroy
        }
        

        progress(now) {
            return ((_duration <= 0) ? 1.0 : JR.dmax(0, JR.dmin(1, ((JR.i64(now - _start)) / _duration))))
        }
        

        update(now) {
            if (((_layer.gdObject != _owner) || JR.isDestroyed(_layer))) {
                return true
            }
            var t = this.progress(now)
            this.apply(GDPositionTweens.eased(t, _easing))
            if (((t >= 1) && _destroy)) {
                JR.setDestroyed(_layer, true)
            }
            return (t >= 1)
        }
        

        apply(progress) {
            var amount = JR.i32(JR.round((_distance * progress)))
            var delta = JR.i32(amount - _advanced)
            _advanced = amount
            var otherAmount = JR.i32(JR.round((_otherDistance * progress)))
            var otherDelta = JR.i32(otherAmount - _otherAdvanced)
            _otherAdvanced = otherAmount
            if (_scaling) {
                _owner.scaleX = ((_initialScaleX + (_distance * progress)))
                _owner.scaleY = ((_initialScaleY + (_otherDistance * progress)))
                JR.updateGDObject(_layer, 0)
            } else if (_resizing) {
                var dimension = (0).max(JR.i32(_initialSize + amount))
                _layer.gdObject.updateSize((_horizontal ? dimension : _layer.gdObject.width), (_horizontal ? _layer.gdObject.height : dimension))
                JR.updateSize(_layer)
            } else if (_alpha) {
                _layer.gdObject.opacity = ((_initialOpacity + (_distance * progress)))
                JR.updateGDObject(_layer, 0)
            } else if (_angular) {
                if ((delta != 0)) {
                    _layer.gdObject.setAngle(JR.i16((JR.i32(_initialAngle + amount))), _layer)
                }
            } else if (((delta != 0) || (otherDelta != 0))) {
                JR.setPosition(_layer, JR.i32(JR.getXP(_layer) + ((_horizontal ? delta : otherDelta))), JR.i32(JR.getYP(_layer) + ((_horizontal ? otherDelta : delta))), JR.getZP(_layer))
                JR.updateGDObject(_layer, 0)
            }
        }
}

class GDPositionTweens_VariableTransition is GDPositionTweens_Transition {
  javaClassName { "org.allbinary.game.canvas.GDPositionTweens_VariableTransition" }

  variables { _variables }
  variables=(value) { _variables = value }
  path { _path }
  path=(value) { _path = value }
  initial { _initial }
  initial=(value) { _initial = value }
  target { _target }
  target=(value) { _target = value }

  initZeroes_GDPositionTweens_VariableTransition() {
    _variables = null
    _path = null
    _initial = 0.0
    _target = 0.0
  }
  initFields_GDPositionTweens_VariableTransition() {
            
            
            
            
  }
        
        construct new(layer, name, path, variables, target, easing, start, duration, destroy) {
    initZeroes_GDPositionTweens_VariableTransition()
            super(layer, name, true, layer.getXP(), easing, start, duration, destroy)
            initFields_GDPositionTweens_VariableTransition()
            _variables = variables
            _path = path
            _target = target
            var value = variables.get(this.owner, path)
            _initial = ((value is Num) ? JR.doubleValue((value)) : 0.0)
        }
        

        apply(progress) {
            _variables.set(this.owner, _path, ((progress == 1.0) ? _target : (_initial + (((_target - _initial)) * progress))))
        }
}

