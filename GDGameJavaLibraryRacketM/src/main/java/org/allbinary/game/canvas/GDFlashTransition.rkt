#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt")
(provide (all-defined-out))

; The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
(define GDFlashTransition%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDFlashTransition")
    (field [f_clock JR.null])
    (field [f_start 0])
    (field [f_duration 0])
    (field [f_color 0])
    (field [f_opacity 0])
    (field [f_type JR.null])
    (field [f_direction JR.null])
    (field [f_row JR.null])
    (define/public (jm_ended_0)
    (let ()
      (let/ec jreturn
        (jreturn (>= (JR.i64 (- (JR.send (JR.get-field f_clock this) jm_sceneTime_0) (JR.get-field f_start this))) (JR.get-field f_duration this))))))
    (define/public (jm_progress_0)
    (let ([_elapsed JR.null][_t JR.null])
      (let/ec jreturn
        (set! _elapsed (max 0 (JR.i64 (- (JR.send (JR.get-field f_clock this) jm_sceneTime_0) (JR.get-field f_start this)))))
        (set! _t (if (= (JR.get-field f_duration this) 0) 1 (min 1.0 (JR.fdiv (JR.toDouble _elapsed) (JR.toDouble (JR.get-field f_duration this))))))
        (when (equal? (JR.get-field f_direction this) "Backward")
            (begin
            (jreturn (- 1.0 _t))))
        (when (equal? (JR.get-field f_direction this) "Both")
            (begin
            (jreturn (min (* 2.0 _t) (* 2.0 (- 1.0 _t))))))
        (jreturn _t))))
    (define/public (jm_paint_1 _graphics)
    (let ([_progress JR.null][_left JR.null][_top JR.null][_width JR.null][_height JR.null][_alpha JR.null][_w JR.null][_h JR.null][_circle JR.null][_radius JR.null][_original JR.null][_inset JR.null][_dy JR.null][_half JR.null][_y JR.null])
      (let/ec jreturn
        (set! _progress (JR.send this jm_progress_0))
        (when (<= _progress 0.0)
            (begin
            (jreturn (void))))
        (set! _left (JR.send _graphics jm_getClipX_0))
        (set! _top (JR.send _graphics jm_getClipY_0))
        (set! _width (JR.send _graphics jm_getClipWidth_0))
        (set! _height (JR.send _graphics jm_getClipHeight_0))
        (when (or (<= _width 0) (<= _height 0))
            (begin
            (jreturn (void))))
        (set! _alpha (if (equal? (JR.get-field f_type this) "Flash") (JR.castIntegral 'INT (JR.round JR.d2l (* _progress (JR.toDouble (JR.get-field f_opacity this))))) (JR.get-field f_opacity this)))
        (when (= _alpha 0)
            (begin
            (jreturn (void))))
        (set! _w (if (equal? (JR.get-field f_type this) "Horizontal") (JR.castIntegral 'INT (JR.round JR.d2l (* _progress (JR.toDouble _width)))) _width))
        (set! _h (if (equal? (JR.get-field f_type this) "Vertical") (JR.castIntegral 'INT (JR.round JR.d2l (* _progress (JR.toDouble _height)))) _height))
        (when (or (= _w 0) (= _h 0))
            (begin
            (jreturn (void))))
        (set! _circle (and (equal? (JR.get-field f_type this) "Circular") (< _progress 1.0)))
        (set! _radius (JR.castIntegral 'INT (ceil (* (+ (* (hypot _width _height) 0.5) 1.0) _progress))))
        (when (= _alpha 255)
            (begin
            (set! _original (JR.send _graphics jm_getColor_0))
            (dynamic-wind void (lambda () (begin
                (JR.send _graphics jm_setColor_1 (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_color this)))
                (if _circle
                    (begin
                    (JR.send _graphics jm_fillArc_6 (JR.i32 (- (JR.i32 (+ _left (JR.idiv _width 2))) _radius)) (JR.i32 (- (JR.i32 (+ _top (JR.idiv _height 2))) _radius)) (JR.i32 (* _radius 2)) (JR.i32 (* _radius 2)) 0 360))
                    (begin
                    (JR.send _graphics jm_fillRect_4 _left _top _w _h)))))
                (lambda ()
                (JR.send _graphics jm_setColor_1 _original)))
            (jreturn (void))))
        (when (< (JR.length (JR.get-field f_row this)) _w)
            (begin
            (JR.set-field! f_row this (JR.newTypedArray #\I 0 _w))))
        (Arrays.jm_fill_2 (JR.get-field f_row this) (bitwise-ior (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) (JR.get-field f_color this)))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y _h)
                (let/ec jcontinue
            (set! _inset 0)
            (when _circle
                (begin
                (set! _dy (JR.i32 (- _y (JR.idiv _height 2))))
                (when (>= (JR.i32 (abs _dy)) _radius)
                    (begin
                    (jcontinue (void))))
                (set! _half (JR.castIntegral 'INT (sqrt (- (* (JR.toDouble _radius) (JR.toDouble _radius)) (* (JR.toDouble _dy) (JR.toDouble _dy))))))
                (set! _inset (max 0 (JR.i32 (- (JR.idiv _width 2) _half))))))
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_row this) 0 _w (JR.i32 (+ _left _inset)) (JR.i32 (+ _top _y)) (JR.i32 (- _w (JR.i32 (* 2 _inset)))) 1 #t))
                (set! _y (JR.i32 (+ _y 1))) (jloop))))))))))
(define (GDFlashTransition.jclassValue) GDFlashTransition%)
(JR.registerType "GDFlashTransition" GDFlashTransition%)

(define GDFlashTransition.jcell_NONE 'jnone)
(define (GDFlashTransition.jstatic_NONE)
  (when (eq? GDFlashTransition.jcell_NONE 'jnone) (set! GDFlashTransition.jcell_NONE (JR.newArray JR.null 0)))
  GDFlashTransition.jcell_NONE)
(define (GDFlashTransition.jsetstatic_NONE value) (set! GDFlashTransition.jcell_NONE value))

(define (GDFlashTransition.jinit_6 this _clock _color _seconds _type _direction _opacity)
    
    
    
    
    
    
    
    (set-field! f_row this (JR.newTypedArray #\I 0 0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_clock this _clock)
        (JR.set-field! f_start this (JR.send _clock jm_sceneTime_0))
        (JR.set-field! f_duration this (max 0 (JR.round JR.d2l (* _seconds 1000.0))))
        (JR.set-field! f_color this (bitwise-and _color #xffffff))
        (JR.set-field! f_opacity this (if (<= _opacity 0) 255 (min 255 _opacity)))
        (JR.set-field! f_type this (if (= (string-length _type) 0) "Flash" _type))
        (JR.set-field! f_direction this _direction))))
(define (GDFlashTransition.jnew_6 _clock _color _seconds _type _direction _opacity)
  (define this (new GDFlashTransition% [jclass "GDFlashTransition"]))
  (GDFlashTransition.jinit_6 this _clock _color _seconds _type _direction _opacity)
  this)



