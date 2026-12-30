#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
(define GDPlatformerTrajectory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPlatformerTrajectory")))
(define (GDPlatformerTrajectory.jclassValue) GDPlatformerTrajectory%)
(JR.registerType "GDPlatformerTrajectory" GDPlatformerTrajectory%)

(define (GDPlatformerTrajectory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDPlatformerTrajectory.jnew_0)
  (define this (new GDPlatformerTrajectory% [jclass "GDPlatformerTrajectory"]))
  (GDPlatformerTrajectory.jinit_0 this)
  this)

(define (GDPlatformerTrajectory.jm_jumpY_5 _time _sustain _speed _gravity _maxFall)
    (let ([_fallTime JR.null][_falling JR.null][_held JR.null][_decay JR.null])
      (let/ec jreturn
        (when (<= _gravity 0.0)
            (begin
            (jreturn (* (- _speed) _time))))
        (set! _fallTime (min _time (JR.fdiv _maxFall _gravity)))
        (set! _falling (+ (/ (* (* _gravity _fallTime) _fallTime) 2.0) (* _maxFall (- _time _fallTime))))
        (set! _held (min _time _sustain))
        (set! _decay (min (- _time _held) (JR.fdiv _speed _gravity)))
        (jreturn (+ (- _falling (* _speed (+ _held _decay))) (/ (* (* _gravity _decay) _decay) 2.0))))))

(define (GDPlatformerTrajectory.jm_peakTime_4 _sustain _speed _gravity _maxFall)
    (let ([_peak JR.null])
      (let/ec jreturn
        (when (<= _gravity 0.0)
            (begin
            (jreturn 0.0)))
        (when (<= _speed (min _maxFall (* _gravity _sustain)))
            (begin
            (jreturn (JR.fdiv _speed _gravity))))
        (set! _peak (/ (+ _sustain (JR.fdiv _speed _gravity)) 2.0))
        (when (<= _peak (JR.fdiv _maxFall _gravity))
            (begin
            (jreturn _peak)))
        (jreturn (+ _sustain (JR.fdiv (- _speed _maxFall) _gravity))))))

(define (GDPlatformerTrajectory.jm_speedForHeight_4 _height _sustain _gravity _maxFall)
    (let ([_energy JR.null][_heldSpeed JR.null][_change JR.null][_common JR.null])
      (let/ec jreturn
        (when (<= _gravity 0.0)
            (begin
            (jreturn 0.0)))
        (set! _energy (* (JR.i32 (* 2 (abs _height))) _gravity))
        (set! _heldSpeed (sqrt _energy))
        (set! _change (* _gravity _sustain))
        (when (<= _heldSpeed (min _change _maxFall))
            (begin
            (jreturn _heldSpeed)))
        (set! _common (sqrt (* 2.0 (+ (* _change _change) _energy))))
        (when (<= _common (* 2.0 _maxFall))
            (begin
            (jreturn (- _common _change))))
        (jreturn (+ (- _maxFall _change) (sqrt (max 0 (- (+ (* _change _change) _energy) (* _maxFall _maxFall)))))))))

(define (GDPlatformerTrajectory.jm_crossingTime_6 _y _descending _sustain _speed _gravity _maxFall)
    (let ([_peak JR.null][_left JR.null][_right JR.null][_terminalY JR.null][_middle JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (<= _gravity 0.0) (<= _maxFall 0.0))
            (begin
            (jreturn 0.0)))
        (set! _peak (GDPlatformerTrajectory.jm_peakTime_4 _sustain _speed _gravity _maxFall))
        (when (<= _y (GDPlatformerTrajectory.jm_jumpY_5 _peak _sustain _speed _gravity _maxFall))
            (begin
            (jreturn _peak)))
        (when (and (not _descending) (>= _y 0.0))
            (begin
            (jreturn 0.0)))
        (set! _left (if _descending _peak (JR.toDouble 0)))
        (set! _right (if _descending (max (+ _sustain (JR.fdiv _speed _gravity)) (JR.fdiv _maxFall _gravity)) _peak))
        (when _descending
            (begin
            (set! _terminalY (GDPlatformerTrajectory.jm_jumpY_5 _right _sustain _speed _gravity _maxFall))
            (when (>= _y _terminalY)
                (begin
                (jreturn (+ _right (JR.fdiv (- _y _terminalY) _maxFall)))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i 48)
                (let/ec jcontinue
            (set! _middle (/ (+ _left _right) 2.0))
            (if (eq? (< (GDPlatformerTrajectory.jm_jumpY_5 _middle _sustain _speed _gravity _maxFall) _y) _descending)
                (begin
                (set! _left _middle))
                (begin
                (set! _right _middle))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (/ (+ _left _right) 2.0)))))



