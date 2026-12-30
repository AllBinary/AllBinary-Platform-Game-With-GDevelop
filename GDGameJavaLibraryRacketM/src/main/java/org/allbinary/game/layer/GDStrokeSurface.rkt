#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/lang/System.rkt")
(provide (all-defined-out))

; Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
(define GDStrokeSurface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDStrokeSurface")
    (field [f_stride 0])
    (field [f_rows 0])
    (field [f_pixels JR.null])
    (field [f_left 0])
    (field [f_top 0])
    (field [f_right 0])
    (field [f_bottom 0])
    (field [f_color 0])
    (define/public (jm_width_0)
    (let ()
      (let/ec jreturn
        (jreturn (max 0 (JR.i32 (- (JR.get-field f_right this) (JR.get-field f_left this))))))))
    (define/public (jm_height_0)
    (let ()
      (let/ec jreturn
        (jreturn (max 0 (JR.i32 (- (JR.get-field f_bottom this) (JR.get-field f_top this))))))))
    (define/public (jm_left_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_left this)))))
    (define/public (jm_top_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_top this)))))
    (define/public (jm_setColor_1 _rgb)
    (let ()
      (let/ec jreturn
        (when (not (eq? this (GDStrokeSurface.jstatic_EMPTY)))
            (begin
            (JR.set-field! f_color this (bitwise-ior (JR.i32 #xff000000) _rgb)))))))
    (define/public (jm_clear_0)
    (let ([_y JR.null])
      (let/ec jreturn
        (when (= (JR.send this jm_width_0) 0)
            (begin
            (jreturn (void))))
        (begin
            (set! _y (JR.get-field f_top this))
            (let/ec jbreak (let jloop () (when (< _y (JR.get-field f_bottom this))
                (let/ec jcontinue
            (Arrays.jm_fill_4 (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_stride this))) (JR.get-field f_left this))) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_stride this))) (JR.get-field f_right this))) 0))
                (set! _y (JR.i32 (+ _y 1))) (jloop)))))
        (JR.set-field! f_left this (JR.get-field f_stride this))
        (JR.set-field! f_right this 0)
        (JR.set-field! f_top this (JR.get-field f_rows this))
        (JR.set-field! f_bottom this 0))))
    (define/public (jm_stroke_5 _x1 _y1 _x2 _y2 _diameter)
    (let ([_radius JR.null][_minX JR.null][_minY JR.null][_maxX JR.null][_maxY JR.null][_dx JR.null][_dy JR.null][_squared JR.null][_t JR.null][_rx JR.null][_ry JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (when (or (<= _diameter 0.0) (eq? this (GDStrokeSurface.jstatic_EMPTY)))
            (begin
            (jreturn (void))))
        (set! _radius (max 0.5 (/ _diameter 2.0)))
        (set! _minX (max 0 (JR.castIntegral 'INT (floor (- (min _x1 _x2) _radius)))))
        (set! _minY (max 0 (JR.castIntegral 'INT (floor (- (min _y1 _y2) _radius)))))
        (set! _maxX (min (JR.i32 (- (JR.get-field f_stride this) 1)) (JR.castIntegral 'INT (ceil (+ (max _x1 _x2) _radius)))))
        (set! _maxY (min (JR.i32 (- (JR.get-field f_rows this) 1)) (JR.castIntegral 'INT (ceil (+ (max _y1 _y2) _radius)))))
        (set! _dx (- _x2 _x1))
        (set! _dy (- _y2 _y1))
        (set! _squared (+ (* _dx _dx) (* _dy _dy)))
        (begin
            (set! _y _minY)
            (let/ec jbreak (let jloop () (when (<= _y _maxY)
                (let/ec jcontinue
            (begin
                (set! _x _minX)
                (let/ec jbreak (let jloop () (when (<= _x _maxX)
                    (let/ec jcontinue
                (set! _t (if (= _squared 0.0) 0 (max 0 (min 1 (JR.fdiv (+ (* (- (JR.toDouble _x) _x1) _dx) (* (- (JR.toDouble _y) _y1) _dy)) _squared)))))
                (set! _rx (- (- (JR.toDouble _x) _x1) (* _t _dx)))
                (set! _ry (- (- (JR.toDouble _y) _y1) (* _t _dy)))
                (when (<= (+ (* _rx _rx) (* _ry _ry)) (* _radius _radius))
                    (begin
                    (vector-set! (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_stride this))) _x)) (JR.get-field f_color this))
                    (JR.set-field! f_left this (min (JR.get-field f_left this) _x))
                    (JR.set-field! f_top this (min (JR.get-field f_top this) _y))
                    (JR.set-field! f_right this (max (JR.get-field f_right this) (JR.i32 (+ _x 1))))
                    (JR.set-field! f_bottom this (max (JR.get-field f_bottom this) (JR.i32 (+ _y 1)))))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop))))))))
    (define/public (jm_pixel_2 _x _y)
    (let ()
      (let/ec jreturn
        (when (or (or (or (< _x (JR.get-field f_left this)) (>= _x (JR.get-field f_right this))) (< _y (JR.get-field f_top this))) (>= _y (JR.get-field f_bottom this)))
            (begin
            (jreturn 0)))
        (jreturn (vector-ref (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_stride this))) _x)))))))
    (define/public (jm_snapshot_0)
    (let ([_image JR.null][_row JR.null])
      (let/ec jreturn
        (when (= (JR.send this jm_width_0) 0)
            (begin
            (jreturn (GDStrokeSurface.jstatic_EMPTY))))
        (set! _image (GDStrokeSurface.jnew_2 (JR.send this jm_width_0) (JR.send this jm_height_0)))
        (JR.set-field! f_left _image 0)
        (JR.set-field! f_top _image 0)
        (JR.set-field! f_right _image (JR.get-field f_stride _image))
        (JR.set-field! f_bottom _image (JR.get-field f_rows _image))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row (JR.get-field f_rows _image))
                (let/ec jcontinue
            (JR.arraycopy (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _row (JR.get-field f_top this))) (JR.get-field f_stride this))) (JR.get-field f_left this))) (JR.get-field f_pixels _image) (JR.i32 (* _row (JR.get-field f_stride _image))) (JR.get-field f_stride _image)))
                (set! _row (JR.i32 (+ _row 1))) (jloop)))))
        (jreturn _image))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (when (and (> (JR.send this jm_width_0) 0) (> (JR.send this jm_height_0) 0))
            (begin
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* (JR.get-field f_top this) (JR.get-field f_stride this))) (JR.get-field f_left this))) (JR.get-field f_stride this) (JR.i32 (+ _x (JR.get-field f_left this))) (JR.i32 (+ _y (JR.get-field f_top this))) (JR.send this jm_width_0) (JR.send this jm_height_0) #t))))))))
(define (GDStrokeSurface.jclassValue) GDStrokeSurface%)
(JR.registerType "GDStrokeSurface" GDStrokeSurface%)

(define GDStrokeSurface.jcell_EMPTY 'jnone)
(define (GDStrokeSurface.jstatic_EMPTY)
  (when (eq? GDStrokeSurface.jcell_EMPTY 'jnone) (set! GDStrokeSurface.jcell_EMPTY (GDStrokeSurface.jnew_2 0 0)))
  GDStrokeSurface.jcell_EMPTY)
(define (GDStrokeSurface.jsetstatic_EMPTY value) (set! GDStrokeSurface.jcell_EMPTY value))

(define (GDStrokeSurface.jinit_2 this _width _height)
    
    
    
    
    
    
    
    (set-field! f_color this (JR.i32 #xff000000))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_stride this _width)
        (JR.set-field! f_rows this _height)
        (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (JR.set-field! f_left this _width)
        (JR.set-field! f_top this _height))))
(define (GDStrokeSurface.jnew_2 _width _height)
  (define this (new GDStrokeSurface% [jclass "GDStrokeSurface"]))
  (GDStrokeSurface.jinit_2 this _width _height)
  this)



