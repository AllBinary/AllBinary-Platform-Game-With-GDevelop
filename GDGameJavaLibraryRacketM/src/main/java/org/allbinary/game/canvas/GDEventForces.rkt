#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/WeakHashMap.rkt")
(provide (all-defined-out))

; Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
(define GDEventForces%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDEventForces")
    (field [f_motions JR.null])
    (define/public (jm_setVelocity_3 _layer _x _y)
    (let ([_motion JR.null])
      (let/ec jreturn
        (set! _motion (GDEventForces_Motion.jnew_0))
        (JR.set-field! f_vx _motion _x)
        (JR.set-field! f_vy _motion _y)
        (JR.send (JR.get-field f_motions this) jm_put_2 (JR.get-field f_gdObject _layer) _motion))))
    (define/public (jm_add_3 _layer _degrees _speed)
    (let ([_motion JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (JR.send (JR.get-field f_motions this) jm_put_2 (JR.get-field f_gdObject _layer) (GDEventForces_Motion.jnew_0))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (JR.update! (JR.get-field f_vx _motion) jold (+ jold (* (cos (toRadians _degrees)) _speed)))
        (JR.update! (JR.get-field f_vy _motion) jold (+ jold (* (sin (toRadians _degrees)) _speed))))))
    (define/public (jm_speed_1 _layer)
    (let ([_motion JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (jreturn 0.0)))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (jreturn (hypot (JR.get-field f_vx _motion) (JR.get-field f_vy _motion))))))
    (define/public (jm_angle_1 _layer)
    (let ([_motion JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (jreturn (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_ForceAngle_0)))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (jreturn (JR.frem (+ 360.0 (toDegrees (atan2 (JR.get-field f_vy _motion) (JR.get-field f_vx _motion)))) 360.0)))))
    (define/public (jm_reflectNormal_3 _layer _nx _ny)
    (let ([_motion JR.null][_dot JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (jreturn (void))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (set! _dot (JR.i32 (+ (* (JR.get-field f_vx _motion) _nx) (* (JR.get-field f_vy _motion) _ny))))
        (when (>= _dot 0.0)
            (begin
            (jreturn (void))))
        (JR.update! (JR.get-field f_vx _motion) jold (- jold (* (* 2.0 _dot) _nx)))
        (JR.update! (JR.get-field f_vy _motion) jold (- jold (* (* 2.0 _dot) _ny)))
        (JR.set-field! f_xFraction _motion 0.0)
        (JR.set-field! f_yFraction _motion 0.0))))
    (define/public (jm_reflect_3 _layer _horizontal _sign)
    (let ([_motion JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (jreturn (void))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (if _horizontal
            (begin
            (JR.set-field! f_vx _motion (JR.i32 (* _sign (abs (JR.get-field f_vx _motion)))))
            (JR.set-field! f_xFraction _motion 0.0))
            (begin
            (JR.set-field! f_vy _motion (JR.i32 (* _sign (abs (JR.get-field f_vy _motion)))))
            (JR.set-field! f_yFraction _motion 0.0))))))
    (define/public (jm_stop_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_motions this) jm_remove_1 (JR.get-field f_gdObject _layer))
        (JR.send _layer jm_StopForce_0))))
    (define/public (jm_impulse_4 _layer _degrees _speed _elapsed)
    (let ([_motion JR.null][_distance JR.null])
      (let/ec jreturn
        (when (or (<= _elapsed 0) (JR.send _layer jm_isDestroyed_0))
            (begin
            (jreturn (void))))
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (JR.send (JR.get-field f_motions this) jm_put_2 (JR.get-field f_gdObject _layer) (GDEventForces_Motion.jnew_0))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (set! _distance (/ (* _speed (JR.toDouble _elapsed)) 1000.0))
        (JR.send this jm_advance_5 _layer _motion (* (cos (toRadians _degrees)) _distance) (* (sin (toRadians _degrees)) _distance) _elapsed))))
    (define/public (jm_component_3 _layer _horizontal _frame)
    (let ([_motion JR.null][_base JR.null])
      (let/ec jreturn
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (when (JR.null? _motion)
            (begin
            (jreturn 0.0)))
        (set! _base (if _horizontal (JR.get-field f_vx _motion) (JR.get-field f_vy _motion)))
        (when (not (= (JR.get-field f_impulseFrame _motion) _frame))
            (begin
            (jreturn _base)))
        (jreturn (+ _base (if _horizontal (JR.get-field f_frameX _motion) (JR.get-field f_frameY _motion)))))))
    (define/public (jm_impulseXY_4 _layer _vx _vy _elapsed)
    (let ()
      (let/ec jreturn
        (JR.send this jm_moveBy_4 _layer (/ (* _vx (JR.toDouble _elapsed)) 1000.0) (/ (* _vy (JR.toDouble _elapsed)) 1000.0) _elapsed))))
    (define/public (jm_impulseXY_5 _layer _vx _vy _elapsed _frame)
    (let ([_motion JR.null])
      (let/ec jreturn
        (JR.send this jm_impulseXY_4 _layer _vx _vy _elapsed)
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (when (not (= (JR.get-field f_impulseFrame _motion) _frame))
            (begin
            (JR.set-field! f_frameX _motion 0.0)
            (JR.set-field! f_frameY _motion 0.0)
            (JR.set-field! f_impulseFrame _motion _frame)))
        (JR.update! (JR.get-field f_frameX _motion) jold (+ jold _vx))
        (JR.update! (JR.get-field f_frameY _motion) jold (+ jold _vy)))))
    (define/public (jm_moveBy_4 _layer _dx _dy _elapsed)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (JR.send (JR.get-field f_motions this) jm_put_2 (JR.get-field f_gdObject _layer) (GDEventForces_Motion.jnew_0))))
        (JR.send this jm_advance_5 _layer (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)) _dx _dy _elapsed))))
    (define/public (jm_rotate_2 _layer _degrees)
    (let ([_motion JR.null][_turn JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer)))
            (begin
            (JR.send (JR.get-field f_motions this) jm_put_2 (JR.get-field f_gdObject _layer) (GDEventForces_Motion.jnew_0))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
        (JR.update! (JR.get-field f_angleFraction _motion) jold (+ jold _degrees))
        (set! _turn (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_angleFraction _motion))))
        (JR.update! (JR.get-field f_angleFraction _motion) jold (- jold (JR.toDouble _turn)))
        (when (not (= _turn 0))
            (begin
            (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0) _turn))) _layer))))))
    (define/public (jm_advance_5 _layer _motion _x _y _elapsed)
    (let ([_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_xFraction _motion) jold (+ jold _x))
        (JR.update! (JR.get-field f_yFraction _motion) jold (+ jold _y))
        (set! _dx (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_xFraction _motion))))
        (set! _dy (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_yFraction _motion))))
        (JR.update! (JR.get-field f_xFraction _motion) jold (- jold (JR.toDouble _dx)))
        (JR.update! (JR.get-field f_yFraction _motion) jold (- jold (JR.toDouble _dy)))
        (JR.send _layer jm_setPosition_3 (JR.i32 (+ (JR.send _layer jm_getXP_0) _dx)) (JR.i32 (+ (JR.send _layer jm_getYP_0) _dy)) (JR.send _layer jm_getZP_0))
        (JR.send _layer jm_updateGDObject_1 _elapsed))))
    (define/public (jm_step_2 _layers _elapsed)
    (let ([_layer JR.null][_motion JR.null][_i JR.null])
      (let/ec jreturn
        (when (<= _elapsed 0)
            (begin
            (jreturn (void))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (or (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 (JR.get-field f_gdObject _layer))) (JR.send _layer jm_isDestroyed_0))
                (begin
                (jcontinue (void))))
            (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 (JR.get-field f_gdObject _layer)))
            (JR.send this jm_advance_5 _layer _motion (/ (* (JR.get-field f_vx _motion) _elapsed) 1000.0) (/ (* (JR.get-field f_vy _motion) _elapsed) 1000.0) _elapsed))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_motions this) jm_clear_0))))))
(define (GDEventForces.jclassValue) GDEventForces%)
(JR.registerType "GDEventForces" GDEventForces%)

(define (GDEventForces.jinit_0 this)
    (set-field! f_motions this (WeakHashMap.jnew_0))
  (void))
(define (GDEventForces.jnew_0)
  (define this (new GDEventForces% [jclass "GDEventForces"]))
  (GDEventForces.jinit_0 this)
  this)

(define GDEventForces_Motion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDEventForces_Motion")
    (field [f_vx 0.0])
    (field [f_vy 0.0])
    (field [f_xFraction 0.0])
    (field [f_yFraction 0.0])
    (field [f_angleFraction 0.0])
    (field [f_impulseFrame 0])
    (field [f_frameX 0.0])
    (field [f_frameY 0.0])))
(define (GDEventForces_Motion.jclassValue) GDEventForces_Motion%)
(JR.registerType "GDEventForces_Motion" GDEventForces_Motion%)

(define (GDEventForces_Motion.jinit_0 this)
        
        
        
        
        
        (set-field! f_impulseFrame this (JR.i32 (- 1)))
        
        
  (void))
(define (GDEventForces_Motion.jnew_0)
  (define this (new GDEventForces_Motion% [jclass "GDEventForces_Motion"]))
  (GDEventForces_Motion.jinit_0 this)
  this)




