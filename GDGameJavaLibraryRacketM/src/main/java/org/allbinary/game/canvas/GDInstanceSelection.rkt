#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/util/Random.rkt"
  "../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))

; Picks are scoped by the generated condition/action IDs, including parent event picks. 
(define GDInstanceSelection%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstanceSelection")
    (field [f_members JR.null])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_members this) jm_clear_0))))
    (define/public (jm_include_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_members this) jm_put_2 _layer #t))))
    (define/public (jm_includes_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.equals #t (JR.send (JR.get-field f_members this) jm_get_1 _layer))))))
    (define/public (jm_consider_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_members this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_members this) jm_put_2 _layer #f))))))
    (define/public (jm_restrict_1 _layers)
    (let ([_layer JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i (JR.i32 (- (JR.send _layers jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (JR.equals #f (JR.send (JR.get-field f_members this) jm_get_1 _layer))
                (begin
                (JR.send _layers jm_remove_1 _i))))
                (set! _i (JR.i32 (- _i 1))) (jloop))))))))
    (define/public (jm_choose_2 _layers _random)
    (let ([_live JR.null][_layer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _live 0)
        (let/ec jbreak (JR.forEach _layers (lambda (_layer)
                (let/ec jcontinue
            (JR.send this jm_consider_1 _layer)
            (when (not (JR.send _layer jm_isDestroyed_0))
                (begin
                (set! _live (JR.i32 (+ _live 1)))))))))
        (when (= _live 0)
            (begin
            (jreturn #f)))
        (set! _index (JR.send _random jm_nextInt_1 _live))
        (let/ec jbreak (JR.forEach _layers (lambda (_layer)
                (let/ec jcontinue
            (when (and (not (JR.send _layer jm_isDestroyed_0)) (= (let ([jvalue _index]) (set! _index (JR.i32 (- _index 1))) jvalue) 0))
                (begin
                (JR.send this jm_include_1 _layer)
                (jreturn #t)))))))
        (jreturn #f))))
    (define/public (jm_facing_4 _subjects _targets _tolerance _inverted)
    (let ([_matched JR.null][_layer JR.null][_subject JR.null][_x JR.null][_y JR.null][_any JR.null][_target JR.null][_dx JR.null][_dy JR.null][_angle JR.null][_delta JR.null][_second JR.null][_first JR.null])
      (let/ec jreturn
        (set! _matched #f)
        (when (not _inverted)
            (begin
            (let/ec jbreak (JR.forEach _targets (lambda (_layer)
                    (let/ec jcontinue
                (JR.send this jm_consider_1 _layer)))))))
        (let/ec jbreak (JR.forEach _subjects (lambda (_first)
                (let/ec jcontinue
            (JR.send this jm_consider_1 _first)
            (when (JR.send _first jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _subject (JR.get-field f_gdObject _first))
            (set! _x (+ (JR.toDouble (JR.send _subject jm_X_0)) (* (JR.toDouble (JR.get-field f_width _subject)) 0.5)))
            (set! _y (+ (JR.toDouble (JR.send _subject jm_Y_0)) (* (JR.toDouble (JR.get-field f_height _subject)) 0.5)))
            (set! _any #f)
            (let/ec jbreak (JR.forEach _targets (lambda (_second)
                    (let/ec jcontinue
                (when (or (eq? _first _second) (JR.send _second jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (set! _target (JR.get-field f_gdObject _second))
                (set! _dx (- (+ (JR.toDouble (JR.send _target jm_X_0)) (* (JR.toDouble (JR.get-field f_width _target)) 0.5)) _x))
                (set! _dy (- (+ (JR.toDouble (JR.send _target jm_Y_0)) (* (JR.toDouble (JR.get-field f_height _target)) 0.5)) _y))
                (set! _angle (toDegrees (atan2 _dy _dx)))
                (set! _delta (IEEEremainder (- (JR.toDouble (JR.send _subject jm_Angle_0)) _angle) 360.0))
                (when (<= (abs _delta) (* _tolerance 0.5))
                    (begin
                    (set! _any #t)
                    (when (not _inverted)
                        (begin
                        (JR.send this jm_include_1 _second)))))))))
            (when (not (eq? _any _inverted))
                (begin
                (JR.send this jm_include_1 _first)
                (set! _matched #t)))))))
        (jreturn _matched))))))
(define (GDInstanceSelection.jclassValue) GDInstanceSelection%)
(JR.registerType "GDInstanceSelection" GDInstanceSelection%)

(define (GDInstanceSelection.jinit_0 this)
    (set-field! f_members this (IdentityHashMap.jnew_0))
  (void))
(define (GDInstanceSelection.jnew_0)
  (define this (new GDInstanceSelection% [jclass "GDInstanceSelection"]))
  (GDInstanceSelection.jinit_0 this)
  this)



