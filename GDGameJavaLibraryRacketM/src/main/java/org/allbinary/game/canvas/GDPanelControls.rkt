#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/lang/Double.rkt")
(provide (all-defined-out))

; Translate panel slider limits and steps to the native 0..100 thumb position. 
(define GDPanelControls%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPanelControls")
    (field [f_values JR.null])
    (field [f_pending JR.null])
    (define/public (jm_update_6 _state _sliders _min _max _step _initial)
    (let ([_slider JR.null][_range JR.null][_x JR.null][_width JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _sliders jm_size_0))
                (let/ec jcontinue
            (set! _slider (JR.send _sliders jm_get_1 _i))
            (when (not (JR.send (JR.get-field f_values this) jm_containsKey_1 _slider))
                (begin
                (set! _range (GDPanelControls_Range.jnew_3 _min _max _step))
                (JR.send (JR.get-field f_values this) jm_put_2 _slider _range)
                (JR.send _range jm_assign_2 _slider (if (JR.send (JR.get-field f_pending this) jm_containsKey_1 _slider) (JR.send (JR.get-field f_pending this) jm_remove_1 _slider) _initial))))
            (set! _range (JR.send (JR.get-field f_values this) jm_get_1 _slider))
            (when (not (JR.send _state jm_enabled_2 _slider "PanelSpriteSlider"))
                (begin
                (when (not (= (JR.send _slider jm_Value_0) (JR.get-field f_percent _range)))
                    (begin
                    (JR.send _slider jm_setValue_1 (JR.get-field f_percent _range))))
                (jcontinue (void))))
            (if (JR.send _state jm_pressing_1 _slider)
                (begin
                (set! _x (JR.send _state jm_pressingX_1 _slider))
                (set! _width (max 1 (JR.i32 (- (JR.send _slider jm_getX2_0) (JR.send _slider jm_getXP_0)))))
                (JR.send _range jm_assign_2 _slider (+ _min (JR.fdiv (* (- _max _min) (JR.toDouble (JR.i32 (- _x (JR.send _slider jm_getXP_0))))) (JR.toDouble _width)))))
                (when (not (= (JR.send _slider jm_Value_0) (JR.get-field f_percent _range)))
                (begin
                (JR.send _range jm_assign_2 _slider (+ _min (/ (* (- _max _min) (JR.toDouble (JR.send _slider jm_Value_0))) 100.0)))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_set_2 _layer _value)
    (let ()
      (let/ec jreturn
        (if (JR.send (JR.get-field f_values this) jm_containsKey_1 _layer)
            (begin
            (JR.send (JR.send (JR.get-field f_values this) jm_get_1 _layer) jm_assign_2 _layer _value))
            (begin
            (JR.send (JR.get-field f_pending this) jm_put_2 _layer _value))))))
    (define/public (jm_get_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_values this) jm_containsKey_1 _layer) (JR.get-field f_value (JR.send (JR.get-field f_values this) jm_get_1 _layer)) (JR.send _layer jm_Value_0))))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_values this) jm_clear_0)
        (JR.send (JR.get-field f_pending this) jm_clear_0))))))
(define (GDPanelControls.jclassValue) GDPanelControls%)
(JR.registerType "GDPanelControls" GDPanelControls%)

(define (GDPanelControls.jinit_0 this)
    (set-field! f_values this (WeakHashMap.jnew_0))
    (set-field! f_pending this (WeakHashMap.jnew_0))
  (void))
(define (GDPanelControls.jnew_0)
  (define this (new GDPanelControls% [jclass "GDPanelControls"]))
  (GDPanelControls.jinit_0 this)
  this)

(define GDPanelControls_Range%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPanelControls_Range")
    (field [f_min 0.0])
    (field [f_max 0.0])
    (field [f_step 0.0])
    (field [f_value 0.0])
    (field [f_percent 0])
    (define/public (jm_assign_2 _layer _input)
    (let ([_normalized JR.null])
      (let/ec jreturn
            (set! _normalized (if (> (JR.get-field f_step this) 0.0) (+ (JR.get-field f_min this) (* (JR.round JR.d2l (JR.fdiv (- _input (JR.get-field f_min this)) (JR.get-field f_step this))) (JR.get-field f_step this))) _input))
            (JR.set-field! f_value this (max (JR.get-field f_min this) (min (JR.get-field f_max this) _normalized)))
            (JR.set-field! f_percent this (if (> (JR.get-field f_max this) (JR.get-field f_min this)) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (* (- (JR.get-field f_value this) (JR.get-field f_min this)) 100.0) (- (JR.get-field f_max this) (JR.get-field f_min this))))) 0))
            (JR.send _layer jm_setValue_1 (JR.get-field f_percent this)))))))
(define (GDPanelControls_Range.jclassValue) GDPanelControls_Range%)
(JR.registerType "GDPanelControls_Range" GDPanelControls_Range%)

(define (GDPanelControls_Range.jinit_3 this _min _max _step)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_min this _min)
            (JR.set-field! f_max this _max)
            (JR.set-field! f_step this _step))))
(define (GDPanelControls_Range.jnew_3 _min _max _step)
  (define this (new GDPanelControls_Range% [jclass "GDPanelControls_Range"]))
  (GDPanelControls_Range.jinit_3 this _min _max _step)
  this)




