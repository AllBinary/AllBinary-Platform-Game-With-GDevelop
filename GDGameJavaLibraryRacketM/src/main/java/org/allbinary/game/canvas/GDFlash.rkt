#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

; One running flash per behavior and object, advanced in layer time. 
(define GDFlash%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDFlash")
    (field [f_kind JR.null])
    (field [f_halfPeriod 0.0])
    (field [f_elapsed 0])
    (field [f_duration 0])
    (field [f_running #f])
    (field [f_original #f])
    (field [f_opacity 0.0])
    (field [f_target 0.0])
    (field [f_color JR.null])
    (field [f_tint JR.null])
    (field [f_effect JR.null])
    (define/public (jm_running_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_running this)))))
    (define/public (jm_period_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_halfPeriod this)))))
    (define/public (jm_period_1 _seconds)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_halfPeriod this (max 0.001 _seconds)))))
    (define/public (jm_start_6 _layer _state _seconds _tint _target _effect)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_running this) (not (equal? (JR.get-field f_effect this) _effect)))
            (begin
            (JR.send this jm_stop_2 _layer _state)))
        (when (not (JR.get-field f_running this))
            (begin
            (JR.set-field! f_color this (JR.get-field f_basicColor (JR.get-field f_gdObject _layer)))
            (JR.set-field! f_opacity this (JR.get-field f_opacity (JR.get-field f_gdObject _layer)))
            (JR.set-field! f_original this (if (equal? (JR.get-field f_kind this) "FlashEffect") (Boolean.jm_parseBoolean_1 (JR.send (JR.send _state jm_effects_1 _layer) jm_getOrDefault_2 _effect "false")) (JR.send _layer jm_isVisible_0)))
            (JR.set-field! f_running this #t)
            (JR.set-field! f_elapsed this 0)))
        (JR.set-field! f_tint this _tint)
        (JR.set-field! f_effect this _effect)
        (JR.set-field! f_target this (max 0 (min 255 _target)))
        (JR.set-field! f_duration this (if (> _seconds 0.0) (JR.i64 (+ (JR.get-field f_elapsed this) (max 1 (JR.round JR.d2l (* _seconds 1000.0))))) 0))
        (JR.send this jm_step_3 _layer _state 0))))
    (define/public (jm_stop_2 _layer _state)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_running this)
            (begin
            (JR.set-field! f_running this #f)
            (JR.send this jm_apply_4 _layer _state #f 0))))))
    (define/public (jm_step_3 _layer _state _delta)
    (let ([_phase JR.null][_t JR.null][_ease JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_running this))
            (begin
            (jreturn (void))))
        (JR.update! (JR.get-field f_elapsed this) jold (JR.i64 (+ jold _delta)))
        (when (and (> (JR.get-field f_duration this) 0) (>= (JR.get-field f_elapsed this) (JR.get-field f_duration this)))
            (begin
            (JR.send this jm_stop_2 _layer _state)
            (jreturn (void))))
        (set! _phase (remainder (JR.ldiv (JR.get-field f_elapsed this) (max 1.0 (* 1000.0 (JR.get-field f_halfPeriod this)))) 2))
        (set! _t (if (<= _phase 1.0) _phase (- 2.0 _phase)))
        (set! _ease (if (< _t 0.5) (* (* (* 4.0 _t) _t) _t) (- 1.0 (* (* (* 4.0 (- 1.0 _t)) (- 1.0 _t)) (- 1.0 _t)))))
        (JR.send this jm_apply_4 _layer _state (< _phase 1.0) _ease))))
    (define/public (jm_apply_4 _layer _state _on _ease)
    (let ()
      (let/ec jreturn
        (let ([jswitch (JR.get-field f_kind this)]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.send _layer jm_setVisible_1 (not (eq? _on (JR.get-field f_original this))))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (JR.set-field! f_basicColor (JR.get-field f_gdObject _layer) (if _on (JR.get-field f_tint this) (JR.get-field f_color this)))
                (JR.send _layer jm_setBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject _layer)))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_opacity (JR.get-field f_gdObject _layer) (JR.f32 (+ (JR.get-field f_opacity this) (* (- (JR.get-field f_target this) (JR.get-field f_opacity this)) _ease))))
                (JR.send _layer jm_updateGDObject_1 0)
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.send (JR.send _state jm_effects_1 _layer) jm_put_2 (JR.get-field f_effect this) (JR.boolean (not (eq? _on (JR.get-field f_original this)))))
                (jbreak (void)))]) (cond
        [(or (equal? jswitch "Flash")) (jcase1)]
        [(or (equal? jswitch "FlashColor")) (jcase2)]
        [(or (equal? jswitch "FlashOpacity")) (jcase3)]
        [(or (equal? jswitch "FlashEffect")) (jcase4)] [else (void)])))))))))
(define (GDFlash.jclassValue) GDFlash%)
(JR.registerType "GDFlash" GDFlash%)

(define (GDFlash.jinit_2 this _kind _period)
    
    
    
    
    
    
    
    
    
    
    (set-field! f_effect this "")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_kind this _kind)
        (JR.set-field! f_halfPeriod this _period))))
(define (GDFlash.jnew_2 _kind _period)
  (define this (new GDFlash% [jclass "GDFlash"]))
  (GDFlash.jinit_2 this _kind _period)
  this)



