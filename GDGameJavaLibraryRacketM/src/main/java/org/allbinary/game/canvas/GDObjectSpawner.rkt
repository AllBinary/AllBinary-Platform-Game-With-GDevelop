#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt")
(provide (all-defined-out))

; Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
(define GDObjectSpawner%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDObjectSpawner")
    (field [f_children JR.null])
    (field [f_maximum 0])
    (field [f_offsetX 0])
    (field [f_offsetY 0])
    (field [f_last 0])
    (field [f_full #f])
    (field [f_unlimited #f])
    (field [f_capacity 0])
    (field [f_period 0.0])
    (field [f_spawned #f])
    (define/public (jm_configure_6 _period _capacity _maximum _offsetX _offsetY _unlimited)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_period this _period)
        (JR.set-field! f_capacity this _capacity)
        (JR.set-field! f_maximum this _maximum)
        (JR.set-field! f_offsetX this _offsetX)
        (JR.set-field! f_offsetY this _offsetY)
        (JR.set-field! f_unlimited this _unlimited))))
    (define/public (jm_capacity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_capacity this)))))
    (define/public (jm_period_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_period this)))))
    (define/public (jm_active_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_children this) jm_size_0)))))
    (define/public (jm_spawn_3 _state _owner _target)
    (let ([_now JR.null][_child JR.null][_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_spawned this #f)
        (set! _now (JR.send _state jm_sceneTime_0))
        (begin
            (set! _i (JR.i32 (- (JR.send (JR.get-field f_children this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (set! _child (JR.send (JR.get-field f_children this) jm_get_1 _i))
            (when (or (JR.send _child jm_isDestroyed_0) (not (JR.send (JR.get-field f_instances _target) jm_contains_1 _child)))
                (begin
                (JR.send (JR.get-field f_children this) jm_remove_1 _i))))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (when (and (> (JR.get-field f_maximum this) 0) (>= (JR.send (JR.get-field f_children this) jm_size_0) (JR.get-field f_maximum this)))
            (begin
            (JR.set-field! f_full this #t)
            (jreturn (void))))
        (when (or (JR.get-field f_full this) (< _now (JR.get-field f_last this)))
            (begin
            (JR.set-field! f_last this _now)
            (JR.set-field! f_full this #f)))
        (when (or (and (not (JR.get-field f_unlimited this)) (<= (JR.get-field f_capacity this) 0)) (<= (JR.toDouble (JR.i64 (- _now (JR.get-field f_last this)))) (* 1000.0 (JR.get-field f_period this))))
            (begin
            (jreturn (void))))
        (set! _child (JR.send _target jm_create_4 _state (JR.i32 (+ (JR.send (JR.get-field f_gdObject _owner) jm_BoundingBoxCenterX_0) (JR.get-field f_offsetX this))) (JR.i32 (+ (JR.send (JR.get-field f_gdObject _owner) jm_BoundingBoxCenterY_0) (JR.get-field f_offsetY this))) (JR.get-field f_gdLayerName (JR.get-field f_gdObject _owner))))
        (JR.send (JR.get-field f_linkedGDGameLayerList _child) jm_add_1 _owner)
        (JR.send (JR.get-field f_linkedGDGameLayerList _owner) jm_add_1 _child)
        (JR.send (JR.get-field f_children this) jm_add_1 _child)
        (when (not (JR.get-field f_unlimited this))
            (begin
            (JR.update! (JR.get-field f_capacity this) jold (JR.i32 (- jold 1)))))
        (JR.set-field! f_last this _now)
        (JR.set-field! f_spawned this #t))))))
(define (GDObjectSpawner.jclassValue) GDObjectSpawner%)
(JR.registerType "GDObjectSpawner" GDObjectSpawner%)

(define (GDObjectSpawner.jinit_0 this)
    (set-field! f_children this (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    
  (void))
(define (GDObjectSpawner.jnew_0)
  (define this (new GDObjectSpawner% [jclass "GDObjectSpawner"]))
  (GDObjectSpawner.jinit_0 this)
  this)



