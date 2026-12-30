#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/lang/Long.rkt")
(provide (all-defined-out))

; Integrates one flock per object collection. All steering uses the same pre-step positions. 
(define GDFlock%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDFlock")
    (field [f_flock JR.null])
    (field [f_stepped JR.null])
    (field [f_birds JR.null])
    (define/public (jm_bird_1 _layer)
    (let ([_bird JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_flock this) jm_containsKey_1 _layer))
            (begin
            (set! _bird (GDFlock_Bird.jnew_0))
            (JR.set-field! f_x _bird (JR.toDouble (JR.send _layer jm_getXP_0)))
            (JR.set-field! f_y _bird (JR.toDouble (JR.send _layer jm_getYP_0)))
            (JR.send (JR.get-field f_flock this) jm_put_2 _layer _bird)))
        (jreturn (JR.send (JR.get-field f_flock this) jm_get_1 _layer)))))
    (define/public (jm_set_3 _layer _key _value)
    (let ([_bird JR.null])
      (let/ec jreturn
        (set! _bird (JR.send this jm_bird_1 _layer))
        (JR.update! (JR.get-field f_changed _bird) jold (bitwise-ior jold (GDFlock.jm_settingMask_1 _key)))
        (GDFlock.jm_apply_3 _bird _key _value))))
    (define/public (jm_needsConfiguration_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.get-field f_configured (JR.send this jm_bird_1 _layer)))))))
    (define/public (jm_initial_3 _layer _key _value)
    (let ([_bird JR.null])
      (let/ec jreturn
        (set! _bird (JR.send this jm_bird_1 _layer))
        (when (eq? (bitwise-and (JR.get-field f_changed _bird) (GDFlock.jm_settingMask_1 _key)) 0)
            (begin
            (GDFlock.jm_apply_3 _bird _key _value))))))
    (define/public (jm_seek_3 _layer _target _weight)
    (let ()
      (let/ec jreturn
        (JR.send this jm_seek_4 _layer (JR.send (JR.get-field f_gdObject _target) jm_CenterX_0) (JR.send (JR.get-field f_gdObject _target) jm_CenterY_0) _weight))))
    (define/public (jm_seek_4 _layer _x _y _weight)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_bird_1 _layer) jm_point_3 (- _x (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))) (- _y (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))) _weight))))
    (define/public (jm_avoid_5 _layer _x _y _radius _weight)
    (let ([_bird JR.null][_speed JR.null][_dx JR.null][_dy JR.null][_distance JR.null])
      (let/ec jreturn
        (set! _bird (JR.send this jm_bird_1 _layer))
        (set! _speed (hypot (JR.get-field f_vx _bird) (JR.get-field f_vy _bird)))
        (when (or (= _speed 0.0) (<= _radius 0.0))
            (begin
            (jreturn (void))))
        (set! _dx (- _x (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))))
        (set! _dy (- _y (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))))
        (set! _distance (JR.fdiv (JR.i32 (- (* (JR.get-field f_vy _bird) _dx) (* (JR.get-field f_vx _bird) _dy))) _speed))
        (if (and (> _distance 0.0) (< _distance _radius))
            (begin
            (JR.send _bird jm_point_3 (- _dy) _dx _weight))
            (when (and (< _distance 0.0) (> _distance (- _radius)))
            (begin
            (JR.send _bird jm_point_3 _dy (- _dx) _weight)))))))
    (define/public (jm_step_4 _layers _frame _elapsed _rotate)
    (let ([_size JR.null][_layer JR.null][_bird JR.null][_i JR.null][_seconds JR.null])
      (let/ec jreturn
        (when (and (JR.send (JR.get-field f_stepped this) jm_containsKey_1 _layers) (eq? (JR.send (JR.get-field f_stepped this) jm_get_1 _layers) _frame))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_stepped this) jm_put_2 _layers _frame)
        (set! _size (JR.send _layers jm_size_0))
        (when (< (JR.length (JR.get-field f_birds this)) _size)
            (begin
            (JR.set-field! f_birds this (JR.newArray JR.null _size))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (set! _bird (JR.send this jm_bird_1 _layer))
            (when (not (= (JR.send _layer jm_getXP_0) (JR.round JR.d2i (JR.get-field f_x _bird))))
                (begin
                (JR.set-field! f_x _bird (JR.toDouble (JR.send _layer jm_getXP_0)))))
            (when (not (= (JR.send _layer jm_getYP_0) (JR.round JR.d2i (JR.get-field f_y _bird))))
                (begin
                (JR.set-field! f_y _bird (JR.toDouble (JR.send _layer jm_getYP_0)))))
            (JR.set-field! f_rotate _bird _rotate)
            (JR.set-field! f_configured _bird #t)
            (vector-set! (JR.get-field f_birds this) _i _bird))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_birds this) _i) jm_steer_2 (JR.get-field f_birds this) _size))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _seconds (* (max 0 _elapsed) 0.001))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_birds this) _i) jm_move_2 (JR.send _layers jm_get_1 _i) _seconds))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_remove_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_flock this) jm_remove_1 _layer))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_flock this) jm_clear_0)
        (JR.send (JR.get-field f_stepped this) jm_clear_0)
        (JR.set-field! f_birds this (JR.newArray JR.null 0)))))))
(define (GDFlock.jclassValue) GDFlock%)
(JR.registerType "GDFlock" GDFlock%)

(define (GDFlock.jinit_0 this)
    (set-field! f_flock this (WeakHashMap.jnew_0))
    (set-field! f_stepped this (IdentityHashMap.jnew_0))
    (set-field! f_birds this (JR.newArray JR.null 0))
  (void))
(define (GDFlock.jnew_0)
  (define this (new GDFlock% [jclass "GDFlock"]))
  (GDFlock.jinit_0 this)
  this)

(define (GDFlock.jm_settingMask_1 _key)
    (let ()
      (let/ec jreturn
        (let ([jswitch _key]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn 1) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn 2) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn 4) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn 8) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn 16) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn 32) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn 64) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn 128) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn 0))]) (cond
        [(or (equal? jswitch "MaxSpeed")) (jcase1)]
        [(or (equal? jswitch "MaxAcceleration")) (jcase2)]
        [(or (equal? jswitch "AlignmentWeight")) (jcase3)]
        [(or (equal? jswitch "SeparationWeight")) (jcase4)]
        [(or (equal? jswitch "CohesionWeight")) (jcase5)]
        [(or (equal? jswitch "AlignmentRadius")) (jcase6)]
        [(or (equal? jswitch "SeparationRadius")) (jcase7)]
        [(or (equal? jswitch "CohesionRadius")) (jcase8)] [else (jcase9)])))))))

(define (GDFlock.jm_apply_3 _bird _key _value)
    (let ()
      (let/ec jreturn
        (let ([jswitch _key]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.set-field! f_speed _bird (max 0 _value))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (JR.set-field! f_acceleration _bird (max 0 _value))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_alignment _bird _value)
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.set-field! f_separation _bird _value)
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (JR.set-field! f_cohesion _bird _value)
                (jbreak (void)) (jcase6))]
        [jcase6 (lambda () (void)
                (JR.set-field! f_alignmentRadius _bird (max 0 _value))
                (jbreak (void)) (jcase7))]
        [jcase7 (lambda () (void)
                (JR.set-field! f_separationRadius _bird (max 0 _value))
                (jbreak (void)) (jcase8))]
        [jcase8 (lambda () (void)
                (JR.set-field! f_cohesionRadius _bird (max 0 _value))
                (jbreak (void)))]) (cond
        [(or (equal? jswitch "MaxSpeed")) (jcase1)]
        [(or (equal? jswitch "MaxAcceleration")) (jcase2)]
        [(or (equal? jswitch "AlignmentWeight")) (jcase3)]
        [(or (equal? jswitch "SeparationWeight")) (jcase4)]
        [(or (equal? jswitch "CohesionWeight")) (jcase5)]
        [(or (equal? jswitch "AlignmentRadius")) (jcase6)]
        [(or (equal? jswitch "SeparationRadius")) (jcase7)]
        [(or (equal? jswitch "CohesionRadius")) (jcase8)] [else (void)])))))))

(define GDFlock_Bird%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDFlock_Bird")
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_vx 0.0])
    (field [f_vy 0.0])
    (field [f_ax 0.0])
    (field [f_ay 0.0])
    (field [f_requestX 0.0])
    (field [f_requestY 0.0])
    (field [f_speed 0.0])
    (field [f_acceleration 0.0])
    (field [f_cohesion 0.0])
    (field [f_separation 0.0])
    (field [f_alignment 0.0])
    (field [f_cohesionRadius 0.0])
    (field [f_separationRadius 0.0])
    (field [f_alignmentRadius 0.0])
    (field [f_rotate #f])
    (field [f_configured #f])
    (field [f_changed 0])
    (define/public (jm_point_3 _dx _dy _weight)
    (let ([_length JR.null])
      (let/ec jreturn
            (set! _length (hypot _dx _dy))
            (when (> _length 0.0)
                (begin
                (JR.update! (JR.get-field f_requestX this) jold (+ jold (JR.fdiv (* _weight _dx) _length)))
                (JR.update! (JR.get-field f_requestY this) jold (+ jold (JR.fdiv (* _weight _dy) _length))))))))
    (define/public (jm_steer_2 _neighbors _size)
    (let ([_separateX JR.null][_separateY JR.null][_alignX JR.null][_alignY JR.null][_gatherX JR.null][_gatherY JR.null][_close JR.null][_parallel JR.null][_gather JR.null][_other JR.null][_dx JR.null][_dy JR.null][_distance JR.null][_i JR.null][_desired JR.null][_factor JR.null][_length JR.null])
      (let/ec jreturn
            (set! _separateX 0.0)
            (set! _separateY 0.0)
            (set! _alignX 0.0)
            (set! _alignY 0.0)
            (set! _gatherX 0.0)
            (set! _gatherY 0.0)
            (set! _close (* (JR.get-field f_separationRadius this) (JR.get-field f_separationRadius this)))
            (set! _parallel (* (JR.get-field f_alignmentRadius this) (JR.get-field f_alignmentRadius this)))
            (set! _gather (* (JR.get-field f_cohesionRadius this) (JR.get-field f_cohesionRadius this)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _other (vector-ref _neighbors _i))
                (when (eq? _other this)
                    (begin
                    (jcontinue (void))))
                (set! _dx (- (JR.get-field f_x _other) (JR.get-field f_x this)))
                (set! _dy (- (JR.get-field f_y _other) (JR.get-field f_y this)))
                (set! _distance (+ (* _dx _dx) (* _dy _dy)))
                (when (and (< _distance _close) (> _distance 0.0))
                    (begin
                    (set! _separateX (- _separateX (JR.fdiv _dx _distance)))
                    (set! _separateY (- _separateY (JR.fdiv _dy _distance)))))
                (when (< _distance _parallel)
                    (begin
                    (set! _alignX (+ _alignX (JR.get-field f_vx _other)))
                    (set! _alignY (+ _alignY (JR.get-field f_vy _other)))))
                (when (< _distance _gather)
                    (begin
                    (set! _gatherX (+ _gatherX _dx))
                    (set! _gatherY (+ _gatherY _dy)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.send this jm_point_3 _separateX _separateY (JR.get-field f_separation this))
            (JR.send this jm_point_3 _alignX _alignY (JR.get-field f_alignment this))
            (JR.send this jm_point_3 _gatherX _gatherY (JR.get-field f_cohesion this))
            (set! _desired (hypot (JR.get-field f_requestX this) (JR.get-field f_requestY this)))
            (set! _factor (if (> _desired 0.0) (JR.fdiv (JR.get-field f_speed this) _desired) (JR.toDouble 0)))
            (JR.set-field! f_ax this (- (* (JR.get-field f_requestX this) _factor) (JR.get-field f_vx this)))
            (JR.set-field! f_ay this (- (* (JR.get-field f_requestY this) _factor) (JR.get-field f_vy this)))
            (set! _length (hypot (JR.get-field f_ax this) (JR.get-field f_ay this)))
            (when (> _length (JR.get-field f_acceleration this))
                (begin
                (JR.update! (JR.get-field f_ax this) jold (* jold (JR.fdiv (JR.get-field f_acceleration this) _length)))
                (JR.update! (JR.get-field f_ay this) jold (* jold (JR.fdiv (JR.get-field f_acceleration this) _length)))))
            (JR.set-field! f_requestX this 0.0)
            (JR.set-field! f_requestY this 0.0))))
    (define/public (jm_move_2 _layer _seconds)
    (let ([_oldX JR.null][_oldY JR.null][_length JR.null][_anyType JR.null][_heading JR.null])
      (let/ec jreturn
            (set! _oldX (JR.get-field f_vx this))
            (set! _oldY (JR.get-field f_vy this))
            (JR.update! (JR.get-field f_vx this) jold (+ jold (* (JR.get-field f_ax this) _seconds)))
            (JR.update! (JR.get-field f_vy this) jold (+ jold (* (JR.get-field f_ay this) _seconds)))
            (set! _length (hypot (JR.get-field f_vx this) (JR.get-field f_vy this)))
            (when (> _length (JR.get-field f_speed this))
                (begin
                (JR.update! (JR.get-field f_vx this) jold (* jold (JR.fdiv (JR.get-field f_speed this) _length)))
                (JR.update! (JR.get-field f_vy this) jold (* jold (JR.fdiv (JR.get-field f_speed this) _length)))))
            (JR.update! (JR.get-field f_x this) jold (+ jold (* (* (+ _oldX (JR.get-field f_vx this)) _seconds) 0.5)))
            (JR.update! (JR.get-field f_y this) jold (+ jold (* (* (+ _oldY (JR.get-field f_vy this)) _seconds) 0.5)))
            (set! _anyType (JR.get-field f_gdObject _layer))
            (JR.send _anyType jm_setX_1 (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_x this))))
            (JR.send _anyType jm_setY_1 (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_y this))))
            (when (and (JR.get-field f_rotate this) (> _length 0.0))
                (begin
                (set! _heading (JR.castIntegral 'SHORT (floorMod (JR.castIntegral 'INT (JR.round JR.d2l (toDegrees (atan2 (JR.get-field f_vy this) (JR.get-field f_vx this))))) 360)))
                (if (> (JR.length (JR.get-field f_worldImage _layer)) 0)
                    (begin
                    (JR.send _anyType jm_setAngle_1 _heading))
                    (begin
                    (JR.send _anyType jm_setAngle_2 _heading _layer)))))
            (JR.send _layer jm_updatePosition_0))))))
(define (GDFlock_Bird.jclassValue) GDFlock_Bird%)
(JR.registerType "GDFlock_Bird" GDFlock_Bird%)

(define (GDFlock_Bird.jinit_0 this)
        
        
        
        
        
        
        
        
        (set-field! f_speed this 360.0)
        (set-field! f_acceleration this 360.0)
        (set-field! f_cohesion this 1.0)
        (set-field! f_separation this 10.0)
        (set-field! f_alignment this 1.0)
        (set-field! f_cohesionRadius this 64.0)
        (set-field! f_separationRadius this 32.0)
        (set-field! f_alignmentRadius this 48.0)
        (set-field! f_rotate this #t)
        
        
  (void))
(define (GDFlock_Bird.jnew_0)
  (define this (new GDFlock_Bird% [jclass "GDFlock_Bird"]))
  (GDFlock_Bird.jinit_0 this)
  this)




