#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_STYLE_BOLD Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_PLAIN)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_center_4)])
(provide (all-defined-out))

; Score and retry controls for the GameOverDialog extension. 
(define GDGameOverDialog%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameOverDialog")
    (field [f_header JR.null])
    (field [f_highScore JR.null])
    (field [f_retry JR.null])
    (field [f_maximum 0])
    (field [f_bounds JR.null])
    (field [f_ready #f])
    (field [f_scoreLabel JR.null])
    (field [f_challenge JR.null])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ready this #f))))
    (define/public (jm_setScore_1 _score)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scoreLabel this (JR.concat (JR.concat "You got " (JR.str _score)) " points!"))
        (JR.set-field! f_challenge this (if (< _score (JR.get-field f_maximum this)) (JR.concat (JR.concat "Can you get " (JR.str (JR.get-field f_maximum this))) " points?") (JR.get-field f_highScore this)))
        (JR.set-field! f_ready this #t))))
    (define/public (jm_retryClicked_2 _state _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (JR.get-field f_ready this) (JR.send _layer jm_isVisible_0)) (= (JR.send _state jm_titleHit_2 _layer (JR.get-field f_bounds this)) 0))))))
    (define/public (jm_paint_5 _graphics _x _y _width _height)
    (let ([_font JR.null][_color JR.null][_center JR.null][_left JR.null][_top JR.null][_w JR.null][_h JR.null])
      (let/ec jreturn
        (when (or (or (or (or (not (JR.get-field f_ready this)) (<= _width 0)) (<= _height 0)) (<= (vector-ref (JR.get-field f_bounds this) 0) 0)) (<= (vector-ref (JR.get-field f_bounds this) 1) 0))
            (begin
            (jreturn (void))))
        (set! _font (JR.send _graphics jm_getFont_0))
        (set! _color (JR.send _graphics jm_getColor_0))
        (dynamic-wind void (lambda () (begin
            (set! _center (JR.i32 (+ _x (JR.idiv _width 2))))
            (GDSettingsDialog.jm_box_6 _graphics _x _y _width _height #x20213b)
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 12 (JR.idiv _height 11))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_header this) _center (JR.i32 (+ _y (JR.idiv _height 4))))
            (JR.send _graphics jm_setFont_1 (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 10 (JR.idiv _height 16))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_scoreLabel this) _center (JR.i32 (+ _y (JR.idiv (JR.i32 (* _height 2)) 5))))
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_challenge this) _center (JR.i32 (+ _y (JR.idiv (JR.i32 (* _height 3)) 5))))
            (set! _left (JR.i32 (+ _x (JR.idiv (JR.i32 (* (vector-ref (JR.get-field f_bounds this) 2) _width)) (vector-ref (JR.get-field f_bounds this) 0)))))
            (set! _top (JR.i32 (+ _y (JR.idiv (JR.i32 (* (vector-ref (JR.get-field f_bounds this) 3) _height)) (vector-ref (JR.get-field f_bounds this) 1)))))
            (set! _w (JR.idiv (JR.i32 (* (vector-ref (JR.get-field f_bounds this) 4) _width)) (vector-ref (JR.get-field f_bounds this) 0)))
            (set! _h (JR.idiv (JR.i32 (* (vector-ref (JR.get-field f_bounds this) 5) _height)) (vector-ref (JR.get-field f_bounds this) 1)))
            (GDSettingsDialog.jm_box_6 _graphics _left _top _w _h #x783ac2)
            (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_retry this) (JR.i32 (+ _left (JR.idiv _w 2))) (JR.i32 (+ _top (JR.idiv _h 2))))))
            (lambda ()
            (JR.send _graphics jm_setFont_1 _font)
            (JR.send _graphics jm_setColor_1 _color))))))))
(define (GDGameOverDialog.jclassValue) GDGameOverDialog%)
(JR.registerType "GDGameOverDialog" GDGameOverDialog%)

(define GDGameOverDialog.jcell_EMPTY 'jnone)
(define (GDGameOverDialog.jstatic_EMPTY)
  (when (eq? GDGameOverDialog.jcell_EMPTY 'jnone) (set! GDGameOverDialog.jcell_EMPTY (GDGameOverDialog.jnew_5 "" "" "" 0 (JR.newTypedArray #\I 0 0))))
  GDGameOverDialog.jcell_EMPTY)
(define (GDGameOverDialog.jsetstatic_EMPTY value) (set! GDGameOverDialog.jcell_EMPTY value))

(define (GDGameOverDialog.jinit_5 this _header _highScore _retry _maximum _bounds)
    
    
    
    
    
    
    (set-field! f_scoreLabel this "")
    (set-field! f_challenge this "")
    (let ()
      (let/ec jreturn
        (JR.set-field! f_header this _header)
        (JR.set-field! f_highScore this _highScore)
        (JR.set-field! f_retry this _retry)
        (JR.set-field! f_maximum this _maximum)
        (JR.set-field! f_bounds this _bounds))))
(define (GDGameOverDialog.jnew_5 _header _highScore _retry _maximum _bounds)
  (define this (new GDGameOverDialog% [jclass "GDGameOverDialog"]))
  (GDGameOverDialog.jinit_5 this _header _highScore _retry _maximum _bounds)
  this)



