#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Per-instance aiming and post-event movement from the Turret behavior. 
(define GDTurret%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.GDTurret")
    (field [f_name JR.null])
    (field [f_minimum 0.0])
    (field [f_maximum 0.0])
    (field [f_speedMax 0.0])
    (field [f_acceleration 0.0])
    (field [f_deceleration 0.0])
    (field [f_rotate #f])
    (field [f_origin 0.0])
    (field [f_angle 0.0])
    (field [f_speed 0.0])
    (field [f_clockwise #f])
    (field [f_counterClockwise #f])
    (field [f_moved #f])
    (define/public (jm_limit_1 _value)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_minimum this) (JR.get-field f_maximum this))
            (begin
            (jreturn (GDTurret.jm_degrees_1 _value))))
        (when (< (JR.get-field f_minimum this) (JR.get-field f_maximum this))
            (begin
            (jreturn (max (JR.get-field f_minimum this) (min (JR.get-field f_maximum this) _value)))))
        (jreturn _value))))
    (define/public (jm_target_3 _anyType _x _y)
    (let ([_direction JR.null])
      (let/ec jreturn
        (set! _direction (toDegrees (atan2 (- _y (JR.toDouble (JR.send _anyType jm_Y_0))) (- _x (JR.toDouble (JR.send _anyType jm_X_0))))))
        (jreturn (+ (JR.get-field f_origin this) (GDTurret.jm_degrees_1 (- _direction (JR.get-field f_origin this))))))))
    (define/public (jm_angle_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angle this)))))
    (define/public (jm_moving_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_moved this)))))
    (define/public (jm_moveClockwise_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_clockwise this #t))))
    (define/public (jm_moveCounterClockwise_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_counterClockwise this #t))))
    (define/public (jm_moveToward_4 _anyType _x _y _margin)
    (let ([_target JR.null])
      (let/ec jreturn
        (set! _target (JR.send this jm_target_3 _anyType _x _y))
        (if (< (JR.get-field f_minimum this) (JR.get-field f_maximum this))
            (begin
            (when (> (JR.get-field f_angle this) (+ _target _margin))
                (begin
                (JR.send this jm_moveCounterClockwise_0)))
            (when (< (JR.get-field f_angle this) (- _target _margin))
                (begin
                (JR.send this jm_moveClockwise_0))))
            (when (= (JR.get-field f_minimum this) (JR.get-field f_maximum this))
            (begin
            (when (< (GDTurret.jm_degrees_1 (- (+ 180.0 _target) (JR.get-field f_angle this))) (- 180.0 _margin))
                (begin
                (JR.send this jm_moveCounterClockwise_0)))
            (when (< (GDTurret.jm_degrees_1 (- (+ 180.0 (JR.get-field f_angle this)) _target)) (- 180.0 _margin))
                (begin
                (JR.send this jm_moveClockwise_0)))))))))
    (define/public (jm_aimToward_3 _layer _x _y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_aim_2 _layer (JR.send this jm_target_3 (JR.get-field f_gdObject _layer) _x _y)))))
    (define/public (jm_aim_2 _layer _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_angle this (JR.send this jm_limit_1 _value))
        (when (JR.get-field f_rotate this)
            (begin
            (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.get-field f_angle this)) _layer))))))
    (define/public (jm_step_2 _layer _elapsedMillis)
    (let ([_seconds JR.null])
      (let/ec jreturn
        (set! _seconds (/ (JR.toDouble _elapsedMillis) 1000.0))
        (if (eq? (JR.get-field f_clockwise this) (JR.get-field f_counterClockwise this))
            (begin
            (if (> (JR.get-field f_speed this) 0.0)
                (begin
                (JR.set-field! f_speed this (max 0 (- (JR.get-field f_speed this) (* (JR.get-field f_deceleration this) _seconds)))))
                (when (< (JR.get-field f_speed this) 0.0)
                (begin
                (JR.set-field! f_speed this (min 0 (+ (JR.get-field f_speed this) (* (JR.get-field f_deceleration this) _seconds))))))))
            (begin
            (JR.update! (JR.get-field f_speed this) jold (+ jold (* (if (JR.get-field f_clockwise this) (JR.get-field f_acceleration this) (- (JR.get-field f_acceleration this))) _seconds)))
            (JR.set-field! f_speed this (max (- (JR.get-field f_speedMax this)) (min (JR.get-field f_speedMax this) (JR.get-field f_speed this))))))
        (JR.send this jm_aim_2 _layer (+ (JR.get-field f_angle this) (* (JR.get-field f_speed this) _seconds)))
        (JR.set-field! f_moved this (not (= (JR.get-field f_speed this) 0.0)))
        (JR.set-field! f_clockwise this #f)
        (JR.set-field! f_counterClockwise this #f))))))
(define (GDTurret.jclassValue) GDTurret%)
(JR.registerType "GDTurret" GDTurret%)

(define (GDTurret.jinit_7 this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_minimum this _minimum)
        (JR.set-field! f_maximum this _maximum)
        (JR.set-field! f_speedMax this _speedMax)
        (JR.set-field! f_acceleration this _acceleration)
        (JR.set-field! f_deceleration this _deceleration)
        (JR.set-field! f_rotate this _rotate)
        (JR.set-field! f_angle this (JR.send this jm_limit_1 (/ (+ _minimum _maximum) 2.0)))
        (JR.set-field! f_origin this (- (/ (+ _minimum _maximum) 2.0) 180.0)))))
(define (GDTurret.jnew_7 _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
  (define this (new GDTurret% [jclass "GDTurret"]))
  (GDTurret.jinit_7 this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
  this)

(define (GDTurret.jm_degrees_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (- _value (* 360.0 (floor (/ _value 360.0))))))))



