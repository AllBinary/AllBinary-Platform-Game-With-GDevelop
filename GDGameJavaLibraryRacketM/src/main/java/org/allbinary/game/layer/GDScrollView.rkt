#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; A vertical ScrollableText surface with a fixed track and a draggable thumb. 
(define GDScrollView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDScrollView")
    (field [f_width 0])
    (field [f_height 0])
    (field [f_track 0])
    (field [f_thumb 0])
    (field [f_stride 0])
    (field [f_limit 0])
    (field [f_pixels JR.null])
    (field [f_view JR.null])
    (field [f_pointer 0])
    (field [f_start 0])
    (field [f_initial 0])
    (field [f_thumbDrag #f])
    (field [f_page #f])
    (field [f_offset 0])
    (define/public (jm_position_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_offset this)))))
    (define/public (jm_range_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_limit this)))))
    (define/public (jm_thumbY_1 _position)
    (let ()
      (let/ec jreturn
        (jreturn (if (= (JR.get-field f_limit this) 0) 0 (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 (* (JR.f32 _position) (JR.f32 (JR.i32 (- (JR.get-field f_height this) (JR.get-field f_thumb this)))))) (JR.f32 (JR.get-field f_limit this))))))))))
    (define/public (jm_drag_5 _id _x _y _currentY _released)
    (let ([_top JR.null][_delta JR.null][_change JR.null])
      (let/ec jreturn
        (when (or (or (or (or (= (JR.get-field f_limit this) 0) (< _x 0)) (< _y 0)) (>= _x (JR.get-field f_width this))) (>= _y (JR.get-field f_height this)))
            (begin
            (jreturn (void))))
        (when (= (JR.get-field f_pointer this) (JR.i32 (- 1)))
            (begin
            (JR.set-field! f_pointer this _id)
            (JR.set-field! f_initial this (JR.get-field f_offset this))
            (JR.set-field! f_start this _y)
            (JR.set-field! f_thumbDrag this (and (> (JR.get-field f_track this) 0) (>= _x (JR.i32 (- (JR.get-field f_width this) (JR.get-field f_track this))))))
            (set! _top (JR.send this jm_thumbY_1 (JR.get-field f_offset this)))
            (JR.set-field! f_page this (and (JR.get-field f_thumbDrag this) (or (< _y _top) (>= _y (JR.i32 (+ _top (JR.get-field f_thumb this)))))))))
        (when (not (= (JR.get-field f_pointer this) _id))
            (begin
            (jreturn (void))))
        (if (JR.get-field f_page this)
            (begin
            (when _released
                (begin
                (JR.set-field! f_offset this (if (< _currentY (JR.send this jm_thumbY_1 (JR.get-field f_initial this))) 0 (JR.get-field f_limit this))))))
            (begin
            (set! _delta (JR.i32 (- _currentY (JR.get-field f_start this))))
            (set! _change (if (JR.get-field f_thumbDrag this) (JR.round JR.d2i (JR.fdiv (JR.f32 (* (JR.f32 _delta) (JR.f32 (JR.get-field f_limit this)))) (max 1 (JR.i32 (- (JR.get-field f_height this) (JR.get-field f_thumb this)))))) (JR.i32 (- _delta))))
            (JR.set-field! f_offset this (max 0 (min (JR.get-field f_limit this) (JR.i32 (+ (JR.get-field f_initial this) _change)))))))
        (when _released
            (begin
            (JR.set-field! f_pointer this (JR.i32 (- 1))))))))
    (define/public (jm_end_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointer this (JR.i32 (- 1))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_position JR.null][_top JR.null][_textWidth JR.null][_dest JR.null][_start JR.null][_color JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (set! _position (JR.get-field f_offset this))
        (set! _top (JR.send this jm_thumbY_1 _position))
        (set! _textWidth (JR.i32 (- (JR.get-field f_width this) (JR.get-field f_track this))))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row (JR.get-field f_height this))
                (let/ec jcontinue
            (set! _dest (JR.i32 (* _row (JR.get-field f_width this))))
            (JR.arraycopy (JR.get-field f_pixels this) (JR.i32 (* (JR.i32 (+ _position _row)) (JR.get-field f_stride this))) (JR.get-field f_view this) _dest _textWidth)
            (when (= (JR.get-field f_track this) 0)
                (begin
                (jcontinue (void))))
            (JR.arraycopy (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_stride this))) _textWidth)) (JR.get-field f_view this) (JR.i32 (+ _dest _textWidth)) (JR.get-field f_track this))
            (when (and (>= _row _top) (< _row (JR.i32 (+ _top (JR.get-field f_thumb this)))))
                (begin
                (set! _start (JR.i32 (+ (JR.i32 (* (JR.i32 (- _row _top)) (JR.get-field f_stride this))) (JR.get-field f_width this))))
                (begin
                    (set! _col 0)
                    (let/ec jbreak (let jloop () (when (< _col (JR.get-field f_track this))
                        (let/ec jcontinue
                    (set! _color (vector-ref (JR.get-field f_pixels this) (JR.i32 (+ _start _col))))
                    (when (> (JR.urshift _color 24) 127)
                        (begin
                        (vector-set! (JR.get-field f_view this) (JR.i32 (+ (JR.i32 (+ _dest _textWidth)) _col)) _color))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_view this) 0 (JR.get-field f_width this) _x _y (JR.get-field f_width this) (JR.get-field f_height this) #t))))))
(define (GDScrollView.jclassValue) GDScrollView%)
(JR.registerType "GDScrollView" GDScrollView%)

(define GDScrollView.jcell_EMPTY 'jnone)
(define (GDScrollView.jstatic_EMPTY)
  (when (eq? GDScrollView.jcell_EMPTY 'jnone) (set! GDScrollView.jcell_EMPTY (GDScrollView.jnew_0)))
  GDScrollView.jcell_EMPTY)
(define (GDScrollView.jsetstatic_EMPTY value) (set! GDScrollView.jcell_EMPTY value))

(define (GDScrollView.jinit_0 this)
    
    
    
    
    
    
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    (set-field! f_view this (JR.newTypedArray #\I 0 0))
    (set-field! f_pointer this (JR.i32 (- 1)))
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (GDScrollView.jnew_0)
  (define this (new GDScrollView% [jclass "GDScrollView"]))
  (GDScrollView.jinit_0 this)
  this)

(define (GDScrollView.jinit_5 this _asset _width _height _track _thumb)
    
    
    
    
    
    
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    (set-field! f_view this (JR.newTypedArray #\I 0 0))
    (set-field! f_pointer this (JR.i32 (- 1)))
    
    
    
    
    
    (let ([_atlas JR.null])
      (let/ec jreturn
        (set! _atlas (GDWorldImage.jm_load_1 _asset))
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_track this _track)
        (JR.set-field! f_thumb this _thumb)
        (JR.set-field! f_stride this (JR.send _atlas jm_getWidth_0))
        (JR.set-field! f_limit this (JR.i32 (- (JR.send _atlas jm_getHeight_0) _height)))
        (when (or (or (< (JR.get-field f_limit this) 0) (< (JR.get-field f_stride this) (JR.i32 (+ _width _track)))) (> _thumb _height))
            (begin
            (raise (JR.newException "IllegalArgumentException" _asset))))
        (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_stride this) (JR.send _atlas jm_getHeight_0)))))
        (JR.set-field! f_view this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (JR.send _atlas jm_getRGB_7 (JR.get-field f_pixels this) 0 (JR.get-field f_stride this) 0 0 (JR.get-field f_stride this) (JR.send _atlas jm_getHeight_0)))))
(define (GDScrollView.jnew_5 _asset _width _height _track _thumb)
  (define this (new GDScrollView% [jclass "GDScrollView"]))
  (GDScrollView.jinit_5 this _asset _width _height _track _thumb)
  this)



