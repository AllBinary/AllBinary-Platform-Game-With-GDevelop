// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalArgumentException

// Per-emitter history in update frames, independent of render frequency. 
class GDShadowClones is JObject {
  javaClassName { "org.allbinary.game.canvas.GDShadowClones" }

  owner { _owner }
  owner=(value) { _owner = value }
  clones { _clones }
  clones=(value) { _clones = value }
  history { _history }
  history=(value) { _history = value }
  head { _head }
  head=(value) { _head = value }

  initZeroes_GDShadowClones() {
    _owner = null
    _clones = null
    _history = null
    _head = 0
  }
  initFields_GDShadowClones() {
        
        _clones = ArrayList.new()
        _history = ArrayList.new()
        
  }
    
    construct new(owner) {
    initZeroes_GDShadowClones()
        super()
        initFields_GDShadowClones()
        _owner = owner
    }
    

    trim(count) {
        while ((_clones.size() > count)) {
            var clone = _clones.remove(JR.i32(_clones.size() - 1))
            _owner.linkedGDGameLayerList.remove(clone)
            clone.linkedGDGameLayerList.remove(_owner)
            if (!clone.isDestroyed()) {
                clone.setDestroyed(true)
            }
        }
    }
    

    expired() {
        if (!_owner.isDestroyed()) {
            return false
        }
        this.trim(0)
        return true
    }
    

    static scale(value, end, ratio, copyScale, copyFlip) {
        var magnitude = ((end != 1) ? (((value).abs * ((1 - ratio))) + (end * ratio)) : (copyScale ? (value).abs : 1))
        return (((copyFlip && (value < 0)) ? -magnitude : magnitude))
    }
    

    animate(state, factory, count, gap, start, end, targetScale, scaleX, scaleY, angle, animation, frame, horizontal, vertical) {
        if ((((count < 0) || (gap < 0)) || (JR.lmul(count, (gap).max(1)) >= Integer.MAX_VALUE))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Invalid shadow history size"))
        }
        var source = _owner.gdObject
        var size = JR.i32(JR.imul(count, gap) + 1)
        if ((_history.size() != size)) {
            _history.clear()
            _head = 0
            if (true) {
                var i = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        i = JR.i32(i + 1)
                    }
                    jfirst = false
                    if (!((i < size))) break
                var initial = GDShadowClones_Pose.new()
                initial.read(_owner)
                _history.add(initial)
                }
            }
        }
        _history.get(_head).read(_owner)
        this.trim(count)
        var lastOpacity = JR.dmax(end, (((start - end)) / (JR.i32(count + 1))))
        var lastScale = JR.dmax(targetScale, (1.0 / (JR.i32(count + 1))))
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < count))) break
            var pose = _history.get(JR.irem((JR.i32(JR.i32(_head + size) - JR.imul((JR.i32(i + 1)), gap))), size))
            if (((_clones.size() == i) || _clones.get(i).isDestroyed())) {
                var next = factory.create(state, pose.x, pose.y, source.gdLayerName)
                if ((_clones.size() == i)) {
                    _clones.add(next)
                } else {
                    _owner.linkedGDGameLayerList.remove(_clones.set(i, next))
                }
                _owner.linkedGDGameLayerList.add(next)
                next.linkedGDGameLayerList.add(_owner)
                next.gdObject.zOrder = JR.i32(source.zOrder - 1)
                next.moveDXYZ(0, 0, JR.i32(next.gdObject.zOrder - next.getZP()))
                state.updateDepth(next)
            }
            var clone = _clones.get(i)
            var anyType = clone.gdObject
            var ratio = (((i + 1.0)) / count)
            clone.setPosition(pose.x, pose.y, anyType.zOrder)
            anyType.opacity = ((source.opacity * (((start * ((1 - ratio))) + (lastOpacity * ratio)))))
            anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical)
            if (angle) {
                anyType.setAngle(pose.angle, clone)
            }
            if ((animation && anyType.setAnimationByIndex(pose.animation))) {
                clone.resetAnimation()
            }
            if (frame) {
                clone.pauseAnimation()
                clone.changeFrame(pose.frame)
            }
            clone.updateGDObject(0)
            }
        }
        _head = JR.irem((JR.i32(_head + 1)), size)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/lang/Integer" for Integer

class GDShadowClones_Pose is JObject {
  javaClassName { "org.allbinary.game.canvas.GDShadowClones_Pose" }

  x { _x }
  x=(value) { _x = value }
  y { _y }
  y=(value) { _y = value }
  angle { _angle }
  angle=(value) { _angle = value }
  scaleX { _scaleX }
  scaleX=(value) { _scaleX = value }
  scaleY { _scaleY }
  scaleY=(value) { _scaleY = value }
  animation { _animation }
  animation=(value) { _animation = value }
  frame { _frame }
  frame=(value) { _frame = value }

  initZeroes_GDShadowClones_Pose() {
    _x = 0
    _y = 0
    _angle = 0
    _scaleX = 0.0
    _scaleY = 0.0
    _animation = 0
    _frame = 0
  }
  initFields_GDShadowClones_Pose() {
            
            
            
            
            
            
            
  }

  construct new() {
    initZeroes_GDShadowClones_Pose()
    super()
    initFields_GDShadowClones_Pose()
  }
        

        read(owner) {
            var anyType = owner.gdObject
            _x = anyType.X()
            _y = anyType.Y()
            _angle = anyType.Angle()
            _scaleX = anyType.scaleX
            _scaleY = anyType.scaleY
            _animation = anyType.animation
            _frame = owner.getIndexedAnimationInterface().getFrame()
        }
}

