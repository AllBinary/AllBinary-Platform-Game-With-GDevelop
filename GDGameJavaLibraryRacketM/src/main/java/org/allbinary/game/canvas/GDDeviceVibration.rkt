#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

; A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
(define GDDeviceVibration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDeviceVibration")
    (field [f_pattern JR.null])
    (field [f_index 0])
    (field [f_remaining 0])
    (field [f_pulseCount 0])
    (field [f_lastPulse 0])
    (define/public (jm_pulseCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pulseCount this)))))
    (define/public (jm_lastPulse_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_lastPulse this)))))
    (define/public (jm_active_0)
    (let ()
      (let/ec jreturn
        (jreturn (< (JR.get-field f_index this) (JR.length (JR.get-field f_pattern this)))))))
    (define/public (jm_stop_0)
    (let ()
      (let/ec jreturn
        (when (JR.send this jm_active_0)
            (begin
            (JR.send (GDDeviceVibration.jstatic_output) jm_vibrate_1 0)))
        (JR.set-field! f_pattern this (GDDeviceVibration.jstatic_EMPTY))
        (JR.set-field! f_index this 0)
        (JR.set-field! f_remaining this 0))))
    (define/public (jm_start_1 _duration)
    (let ()
      (let/ec jreturn
        (JR.send this jm_stop_0)
        (when (> _duration 0)
            (begin
            (JR.send this jm_play_1 (JR.typedArray #\I (vector _duration))))))))
    (define/public (jm_startPattern_1 _text)
    (let ([_parts JR.null][_values JR.null][_i JR.null])
      (let/ec jreturn
        (set! _parts (JR.split _text "," (JR.i32 (- 1))))
        (set! _values (JR.newTypedArray #\I 0 (JR.length _parts)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _parts))
                (let/ec jcontinue
            (with-handlers ([(lambda (jerror) (JR.catches? jerror "NumberFormatException")) (lambda (jerror) (let ([_invalid (JR.caughtThrowable jerror)])
                (jreturn (void))))])
                (vector-set! _values _i (max 0 (Integer.jm_parseInt_1 (JR.send (vector-ref _parts _i) jm_trim_0))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send this jm_stop_0)
        (JR.send this jm_play_1 _values))))
    (define/public (jm_play_1 _values)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pattern this _values)
        (JR.set-field! f_remaining this (vector-ref _values 0))
        (JR.send this jm_advance_2 0 #t))))
    (define/public (jm_advance_1 _elapsed)
    (let ()
      (let/ec jreturn
        (when (> _elapsed 0)
            (begin
            (JR.send this jm_advance_2 _elapsed #f))))))
    (define/public (jm_advance_2 _elapsed _starting)
    (let ([_previous JR.null][_delta JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_active_0))
            (begin
            (jreturn (void))))
        (set! _previous (JR.get-field f_index this))
        (set! _delta (max 0 _elapsed))
        (let/ec jbreak (let jloop () (when (and (JR.send this jm_active_0) (>= _delta (JR.get-field f_remaining this)))
                (let/ec jcontinue
            (set! _delta (JR.i64 (- _delta (JR.get-field f_remaining this))))
            (JR.update! (JR.get-field f_index this) jold (JR.i32 (+ jold 1)))
            (when (JR.send this jm_active_0)
                (begin
                (JR.set-field! f_remaining this (vector-ref (JR.get-field f_pattern this) (JR.get-field f_index this)))))) (jloop))))
        (when (not (JR.send this jm_active_0))
            (begin
            (jreturn (void))))
        (JR.update! (JR.get-field f_remaining this) jold (JR.i32 (- jold (JR.castIntegral 'INT _delta))))
        (when (and (= (bitwise-and (JR.get-field f_index this) 1) 0) (or (not (= _previous (JR.get-field f_index this))) _starting))
            (begin
            (JR.update! (JR.get-field f_pulseCount this) jold (JR.i32 (+ jold 1)))
            (JR.set-field! f_lastPulse this (vector-ref (JR.get-field f_pattern this) (JR.get-field f_index this)))
            (JR.send (GDDeviceVibration.jstatic_output) jm_vibrate_1 (JR.get-field f_remaining this)))))))))
(define (GDDeviceVibration.jclassValue) GDDeviceVibration%)
(JR.registerType "GDDeviceVibration" GDDeviceVibration%)

(define GDDeviceVibration.jcell_output 'jnone)
(define (GDDeviceVibration.jstatic_output)
  (when (eq? GDDeviceVibration.jcell_output 'jnone) (set! GDDeviceVibration.jcell_output (GDDeviceVibration_Output.jnew_0)))
  GDDeviceVibration.jcell_output)
(define (GDDeviceVibration.jsetstatic_output value) (set! GDDeviceVibration.jcell_output value))

(define GDDeviceVibration.jcell_platformInstalled 'jnone)
(define (GDDeviceVibration.jstatic_platformInstalled)
  (when (eq? GDDeviceVibration.jcell_platformInstalled 'jnone) (set! GDDeviceVibration.jcell_platformInstalled #f))
  GDDeviceVibration.jcell_platformInstalled)
(define (GDDeviceVibration.jsetstatic_platformInstalled value) (set! GDDeviceVibration.jcell_platformInstalled value))

(define GDDeviceVibration.jcell_EMPTY 'jnone)
(define (GDDeviceVibration.jstatic_EMPTY)
  (when (eq? GDDeviceVibration.jcell_EMPTY 'jnone) (set! GDDeviceVibration.jcell_EMPTY (JR.newTypedArray #\I 0 0)))
  GDDeviceVibration.jcell_EMPTY)
(define (GDDeviceVibration.jsetstatic_EMPTY value) (set! GDDeviceVibration.jcell_EMPTY value))

(define (GDDeviceVibration.jinit_0 this)
    (set-field! f_pattern this (GDDeviceVibration.jstatic_EMPTY))
    
    
    
    
  (void))
(define (GDDeviceVibration.jnew_0)
  (define this (new GDDeviceVibration% [jclass "GDDeviceVibration"]))
  (GDDeviceVibration.jinit_0 this)
  this)

(define (GDDeviceVibration.jm_installPlatform_1 _output)
    (let ()
      (let/ec jreturn
        (set! GDDeviceVibration.jcell_output _output)
        (set! GDDeviceVibration.jcell_platformInstalled #t))))

(define (GDDeviceVibration.jm_installDisplay_1 _output)
    (let ()
      (let/ec jreturn
        (when (not (GDDeviceVibration.jstatic_platformInstalled))
            (begin
            (set! GDDeviceVibration.jcell_output _output))))))

(define GDDeviceVibration_Output%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDeviceVibration_Output")
    (define/public (jm_vibrate_1 _milliseconds)
    (let ()
      (let/ec jreturn (void))))))
(define (GDDeviceVibration_Output.jclassValue) GDDeviceVibration_Output%)
(JR.registerType "GDDeviceVibration_Output" GDDeviceVibration_Output%)

(define (GDDeviceVibration_Output.jinit_0 this)
  (void))
(define (GDDeviceVibration_Output.jnew_0)
  (define this (new GDDeviceVibration_Output% [jclass "GDDeviceVibration_Output"]))
  (GDDeviceVibration_Output.jinit_0 this)
  this)




