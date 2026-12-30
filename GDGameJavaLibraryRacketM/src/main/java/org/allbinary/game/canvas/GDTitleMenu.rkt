#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Selection and hit areas for a sprite-backed GDevelop title menu. 
(define GDTitleMenu%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDTitleMenu")
    (field [f_horizontal #f])
    (field [f_keyboard #f])
    (field [f_names JR.null])
    (field [f_disabled JR.null])
    (field [f_bounds JR.null])
    (field [f_selected 0])
    (field [f_clicked JR.null])
    (field [f_lastFrame 0])
    (field [f_focused #f])
    (field [f_initialized #f])
    (field [f_initialVisibility #f])
    (define/public (jm_clicked_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_clicked this)))))
    (define/public (jm_move_1 _step)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_names this)))
                (let/ec jcontinue
            (JR.set-field! f_selected this (JR.irem (JR.i32 (+ (JR.i32 (+ (JR.get-field f_selected this) _step)) (JR.length (JR.get-field f_names this)))) (JR.length (JR.get-field f_names this))))
            (when (not (vector-ref (JR.get-field f_disabled this) (JR.get-field f_selected this)))
                (begin
                (jbreak (void)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_enable_2 _name _enabled)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_names this)))
                (let/ec jcontinue
            (when (JR.equals (vector-ref (JR.get-field f_names this) _i) _name)
                (begin
                (vector-set! (JR.get-field f_disabled this) _i (not _enabled))
                (when (and (not _enabled) (= (JR.get-field f_selected this) _i))
                    (begin
                    (JR.send this jm_move_1 1))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_show_2 _layer _visible)
    (let ()
      (let/ec jreturn
        (when (not (JR.get-field f_initialized this))
            (begin
            (JR.set-field! f_initialVisibility this _visible)
            (JR.set-field! f_initialized this #t)))
        (JR.send _layer jm_setVisible_1 _visible)
        (JR.set-field! f_clicked this "")
        (JR.set-field! f_focused this #f)
        (JR.set-field! f_selected this 0)
        (when (and (> (JR.length (JR.get-field f_disabled this)) 0) (vector-ref (JR.get-field f_disabled this) 0))
            (begin
            (JR.send this jm_move_1 1))))))
    (define/public (jm_reset_1 _layer)
    (let ([_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_lastFrame this (JR.i32 (- 1)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_disabled this)))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_disabled this) _i #f))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send this jm_show_2 _layer (JR.get-field f_initialVisibility this)))))
    (define/public (jm_input_2 _state _layer)
    (let ([_hit JR.null][_next JR.null][_previous JR.null])
      (let/ec jreturn
        (when (or (not (JR.send _layer jm_isVisible_0)) (= (JR.length (JR.get-field f_names this)) 0))
            (begin
            (jreturn #f)))
        (when (= (JR.get-field f_lastFrame this) (JR.send _state jm_frameIndex_0))
            (begin
            (jreturn (not (= (string-length (JR.get-field f_clicked this)) 0)))))
        (JR.set-field! f_lastFrame this (JR.send _state jm_frameIndex_0))
        (JR.set-field! f_clicked this "")
        (set! _hit (JR.send _state jm_titleHit_2 _layer (JR.get-field f_bounds this)))
        (if (and (>= _hit 0) (not (vector-ref (JR.get-field f_disabled this) _hit)))
            (begin
            (JR.set-field! f_selected this _hit)
            (JR.set-field! f_focused this #t)
            (JR.set-field! f_clicked this (vector-ref (JR.get-field f_names this) _hit)))
            (when (JR.get-field f_keyboard this)
            (begin
            (set! _next (or (JR.send _state jm_justPressed_1 (if (JR.get-field f_horizontal this) "Right" "Down")) (JR.send _state jm_justPressed_1 (if (JR.get-field f_horizontal this) "d" "s"))))
            (set! _previous (or (JR.send _state jm_justPressed_1 (if (JR.get-field f_horizontal this) "Left" "Up")) (JR.send _state jm_justPressed_1 (if (JR.get-field f_horizontal this) "a" "w"))))
            (when (or _next _previous)
                (begin
                (JR.send this jm_move_1 (if _next 1 (JR.i32 (- 1))))
                (JR.set-field! f_focused this #t)))
            (when (and (not (vector-ref (JR.get-field f_disabled this) (JR.get-field f_selected this))) (or (JR.send _state jm_justPressed_1 "Return") (JR.send _state jm_justPressed_1 "Space")))
                (begin
                (JR.set-field! f_clicked this (vector-ref (JR.get-field f_names this) (JR.get-field f_selected this))))))))
        (jreturn (not (= (string-length (JR.get-field f_clicked this)) 0))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_index JR.null][_left JR.null][_top JR.null][_width JR.null][_height JR.null][_row JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_names this)))
                (let/ec jcontinue
            (set! _index (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
            (set! _left (JR.i32 (+ _x (vector-ref (JR.get-field f_bounds this) _index))))
            (set! _top (JR.i32 (+ _y (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _index 1))))))
            (set! _width (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _index 2))))
            (set! _height (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _index 3))))
            (if (vector-ref (JR.get-field f_disabled this) _i)
                (begin
                (JR.send _graphics jm_setColor_1 #x393939)
                (begin
                    (set! _row 0)
                    (let/ec jbreak (let jloop () (when (< _row _height)
                        (let/ec jcontinue
                    (JR.send _graphics jm_fillRect_4 _left (JR.i32 (+ _top _row)) _width 1))
                        (set! _row (JR.i32 (+ _row 3))) (jloop))))))
                (when (and (JR.get-field f_focused this) (= _i (JR.get-field f_selected this)))
                (begin
                (JR.send _graphics jm_setColor_1 #xffffff)
                (JR.send _graphics jm_drawRect_4 (JR.i32 (- _left 2)) (JR.i32 (- _top 2)) (JR.i32 (+ _width 3)) (JR.i32 (+ _height 3)))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))
(define (GDTitleMenu.jclassValue) GDTitleMenu%)
(JR.registerType "GDTitleMenu" GDTitleMenu%)

(define GDTitleMenu.jcell_EMPTY 'jnone)
(define (GDTitleMenu.jstatic_EMPTY)
  (when (eq? GDTitleMenu.jcell_EMPTY 'jnone) (set! GDTitleMenu.jcell_EMPTY (GDTitleMenu.jnew_4 #f #f (JR.newArray JR.null 0) (JR.newTypedArray #\I 0 0))))
  GDTitleMenu.jcell_EMPTY)
(define (GDTitleMenu.jsetstatic_EMPTY value) (set! GDTitleMenu.jcell_EMPTY value))

(define (GDTitleMenu.jinit_4 this _horizontal _keyboard _names _bounds)
    
    
    
    
    
    
    (set-field! f_clicked this "")
    (set-field! f_lastFrame this (JR.i32 (- 1)))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_horizontal this _horizontal)
        (JR.set-field! f_keyboard this _keyboard)
        (JR.set-field! f_names this _names)
        (JR.set-field! f_disabled this (JR.newTypedArray #\Z #f (JR.length _names)))
        (JR.set-field! f_bounds this _bounds))))
(define (GDTitleMenu.jnew_4 _horizontal _keyboard _names _bounds)
  (define this (new GDTitleMenu% [jclass "GDTitleMenu"]))
  (GDTitleMenu.jinit_4 this _horizontal _keyboard _names _bounds)
  this)



