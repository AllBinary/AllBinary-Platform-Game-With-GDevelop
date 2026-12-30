#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../org/jbox2d/pooling/IWorldPool.rkt")
(lazy-require ["../../../../org/jbox2d/common/Rot.rkt" (Rot.jnew_0)])
(lazy-require ["../../../../org/jbox2d/common/Vec2.rkt" (Vec2.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/World.rkt" (World.jstatic_WORLD_POOL_SIZE World.jstatic_WORLD_POOL_CONTAINER_SIZE)])
(lazy-require ["../../../../org/jbox2d/pooling/normal/DefaultWorldPool.rkt" (DefaultWorldPool.jnew_2)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/jbox2d/pooling/IWorldPool.rkt"))

; Keep solver scratch objects scoped to one Box2D step. 
(define GDPhysicsPool%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsPool")
    (field [f_pool JR.null])
    (field [f_rotationStack JR.null])
    (field [f_vectorStack JR.null])
    (field [f_rotations 0])
    (field [f_vectors 0])
    (define/public (jm_step_4 _world _seconds _velocityIterations _positionIterations)
    (let ([_startRotations JR.null][_startVectors JR.null])
      (let/ec jreturn
        (set! _startRotations (JR.get-field f_rotations this))
        (set! _startVectors (JR.get-field f_vectors this))
        (JR.send _world jm_step_3 _seconds _velocityIterations _positionIterations)
        (when (> (JR.get-field f_rotations this) _startRotations)
            (begin
            (JR.send this jm_pushRot_1 (JR.i32 (- (JR.get-field f_rotations this) _startRotations)))))
        (when (> (JR.get-field f_vectors this) _startVectors)
            (begin
            (JR.send this jm_pushVec2_1 (JR.i32 (- (JR.get-field f_vectors this) _startVectors))))))))
    (define/public (jm_popRot_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_rotations this) (JR.send (JR.get-field f_rotationStack this) jm_size_0))
            (begin
            (JR.send (JR.get-field f_rotationStack this) jm_add_1 (Rot.jnew_0))))
        (jreturn (JR.send (JR.get-field f_rotationStack this) jm_get_1 (JR.update-post! (JR.get-field f_rotations this) jold (JR.i32 (+ jold 1))))))))
    (define/public (jm_pushRot_1 _count)
    (let ()
      (let/ec jreturn
        (when (or (< _count 0) (> _count (JR.get-field f_rotations this)))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Rotation pool underflow"))))
        (JR.update! (JR.get-field f_rotations this) jold (JR.i32 (- jold _count))))))
    (define/public (jm_popVec2_0)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_vectors this) (JR.send (JR.get-field f_vectorStack this) jm_size_0))
            (begin
            (JR.send (JR.get-field f_vectorStack this) jm_add_1 (Vec2.jnew_0))))
        (jreturn (JR.send (JR.get-field f_vectorStack this) jm_get_1 (JR.update-post! (JR.get-field f_vectors this) jold (JR.i32 (+ jold 1))))))))
    (define/public (jm_popVec2Array_1 _count)
    (let ([_values JR.null][_index JR.null])
      (let/ec jreturn
        (set! _values (JR.newArray JR.null _count))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _count)
                (let/ec jcontinue
            (vector-set! _values _index (JR.send this jm_popVec2_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _values))))
    (define/public (jm_pushVec2_1 _count)
    (let ()
      (let/ec jreturn
        (when (or (< _count 0) (> _count (JR.get-field f_vectors this)))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Vector pool underflow"))))
        (JR.update! (JR.get-field f_vectors this) jold (JR.i32 (- jold _count))))))
    (define/public (jm_getPolyContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getPolyContactStack_0)))))
    (define/public (jm_getCircleContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getCircleContactStack_0)))))
    (define/public (jm_getPolyCircleContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getPolyCircleContactStack_0)))))
    (define/public (jm_getEdgeCircleContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getEdgeCircleContactStack_0)))))
    (define/public (jm_getEdgePolyContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getEdgePolyContactStack_0)))))
    (define/public (jm_getChainCircleContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getChainCircleContactStack_0)))))
    (define/public (jm_getChainPolyContactStack_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getChainPolyContactStack_0)))))
    (define/public (jm_popVec3_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popVec3_0)))))
    (define/public (jm_popVec3Array_1 _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popVec3Array_1 _count)))))
    (define/public (jm_pushVec3_1 _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_pushVec3_1 _count))))
    (define/public (jm_popMat22_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popMat22_0)))))
    (define/public (jm_popMat22Array_1 _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popMat22Array_1 _count)))))
    (define/public (jm_pushMat22_1 _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_pushMat22_1 _count))))
    (define/public (jm_popMat33_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popMat33_0)))))
    (define/public (jm_pushMat33_1 _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_pushMat33_1 _count))))
    (define/public (jm_popAABB_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popAABB_0)))))
    (define/public (jm_popAABBArray_1 _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_popAABBArray_1 _count)))))
    (define/public (jm_pushAABB_1 _count)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_pool this) jm_pushAABB_1 _count))))
    (define/public (jm_getCollision_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getCollision_0)))))
    (define/public (jm_getTimeOfImpact_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getTimeOfImpact_0)))))
    (define/public (jm_getDistance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getDistance_0)))))
    (define/public (jm_getFloatArray_1 _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getFloatArray_1 _count)))))
    (define/public (jm_getIntArray_1 _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getIntArray_1 _count)))))
    (define/public (jm_getVec2Array_1 _count)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_pool this) jm_getVec2Array_1 _count)))))))
(define (GDPhysicsPool.jclassValue) GDPhysicsPool%)
(JR.registerType "GDPhysicsPool" GDPhysicsPool%)

(define (GDPhysicsPool.jinit_0 this)
    (set-field! f_pool this (DefaultWorldPool.jnew_2 (World.jstatic_WORLD_POOL_SIZE) (World.jstatic_WORLD_POOL_CONTAINER_SIZE)))
    (set-field! f_rotationStack this (ArrayList.jnew_0))
    (set-field! f_vectorStack this (ArrayList.jnew_0))
    
    
  (void))
(define (GDPhysicsPool.jnew_0)
  (define this (new GDPhysicsPool% [jclass "GDPhysicsPool"]))
  (GDPhysicsPool.jinit_0 this)
  this)



