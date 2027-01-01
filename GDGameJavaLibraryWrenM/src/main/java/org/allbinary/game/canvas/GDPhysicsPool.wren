// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR, IllegalArgumentException

// Keep solver scratch objects scoped to one Box2D step. 
class GDPhysicsPool is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPhysicsPool" }

  pool { _pool }
  pool=(value) { _pool = value }
  rotationStack { _rotationStack }
  rotationStack=(value) { _rotationStack = value }
  vectorStack { _vectorStack }
  vectorStack=(value) { _vectorStack = value }
  rotations { _rotations }
  rotations=(value) { _rotations = value }
  vectors { _vectors }
  vectors=(value) { _vectors = value }

  initZeroes_GDPhysicsPool() {
    _pool = null
    _rotationStack = null
    _vectorStack = null
    _rotations = 0
    _vectors = 0
  }
  initFields_GDPhysicsPool() {
        _pool = DefaultWorldPool.new(World.WORLD_POOL_SIZE, World.WORLD_POOL_CONTAINER_SIZE)
        _rotationStack = ArrayList.new()
        _vectorStack = ArrayList.new()
        
        
  }

  construct new() {
    initZeroes_GDPhysicsPool()
    super()
    initFields_GDPhysicsPool()
  }
    

    step(world, seconds, velocityIterations, positionIterations) {
        var startRotations = _rotations
        var startVectors = _vectors
        world.step(seconds, velocityIterations, positionIterations)
        if ((_rotations > startRotations)) {
            this.pushRot(JR.i32(_rotations - startRotations))
        }
        if ((_vectors > startVectors)) {
            this.pushVec2(JR.i32(_vectors - startVectors))
        }
    }
    

    popRot() {
        if ((_rotations == _rotationStack.size())) {
            _rotationStack.add(Rot.new())
        }
        return _rotationStack.get(Fn.new {
var jold = _rotations
_rotations = JR.i32(jold + 1)
return jold
}.call())
    }
    

    pushRot(count) {
        if (((count < 0) || (count > _rotations))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Rotation pool underflow"))
        }
        _rotations = JR.i32(_rotations - count)
    }
    

    popVec2() {
        if ((_vectors == _vectorStack.size())) {
            _vectorStack.add(Vec2.new())
        }
        return _vectorStack.get(Fn.new {
var jold = _vectors
_vectors = JR.i32(jold + 1)
return jold
}.call())
    }
    

    popVec2Array(count) {
        var values = List.filled(count, null)
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < count))) break
            values[index] = this.popVec2()
            }
        }
        return values
    }
    

    pushVec2(count) {
        if (((count < 0) || (count > _vectors))) {
            Fiber.abort(JR.exception("IllegalArgumentException", "Vector pool underflow"))
        }
        _vectors = JR.i32(_vectors - count)
    }
    

    getPolyContactStack() {
        return _pool.getPolyContactStack()
    }
    

    getCircleContactStack() {
        return _pool.getCircleContactStack()
    }
    

    getPolyCircleContactStack() {
        return _pool.getPolyCircleContactStack()
    }
    

    getEdgeCircleContactStack() {
        return _pool.getEdgeCircleContactStack()
    }
    

    getEdgePolyContactStack() {
        return _pool.getEdgePolyContactStack()
    }
    

    getChainCircleContactStack() {
        return _pool.getChainCircleContactStack()
    }
    

    getChainPolyContactStack() {
        return _pool.getChainPolyContactStack()
    }
    

    popVec3() {
        return _pool.popVec3()
    }
    

    popVec3Array(count) {
        return _pool.popVec3Array(count)
    }
    

    pushVec3(count) {
        _pool.pushVec3(count)
    }
    

    popMat22() {
        return _pool.popMat22()
    }
    

    popMat22Array(count) {
        return _pool.popMat22Array(count)
    }
    

    pushMat22(count) {
        _pool.pushMat22(count)
    }
    

    popMat33() {
        return _pool.popMat33()
    }
    

    pushMat33(count) {
        _pool.pushMat33(count)
    }
    

    popAABB() {
        return _pool.popAABB()
    }
    

    popAABBArray(count) {
        return _pool.popAABBArray(count)
    }
    

    pushAABB(count) {
        _pool.pushAABB(count)
    }
    

    getCollision() {
        return _pool.getCollision()
    }
    

    getTimeOfImpact() {
        return _pool.getTimeOfImpact()
    }
    

    getDistance() {
        return _pool.getDistance()
    }
    

    getFloatArray(count) {
        return _pool.getFloatArray(count)
    }
    

    getIntArray(count) {
        return _pool.getIntArray(count)
    }
    

    getVec2Array(count) {
        return _pool.getVec2Array(count)
    }
}

import "../../../../java/util/ArrayList" for ArrayList
import "../../../../org/jbox2d/common/Rot" for Rot
import "../../../../org/jbox2d/common/Vec2" for Vec2
import "../../../../org/jbox2d/dynamics/World" for World
import "../../../../org/jbox2d/pooling/normal/DefaultWorldPool" for DefaultWorldPool

