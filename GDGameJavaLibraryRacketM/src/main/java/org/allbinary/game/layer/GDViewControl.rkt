#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["./GDRichText.rkt" (GDRichText.jm_rgb_1)])
(provide (all-defined-out))

; Screen controls and outline for a primitive drawing object. 
(define GDViewControl%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDViewControl")
    (field [f_width 0])
    (field [f_size 0])
    (field [f_color 0])
    (field [f_trackHeight 0])
    (field [f_low 0.0])
    (field [f_high 0.0])
    (field [f_spacing 0.0])
    (field [f_value 0.0])
    (field [f_checkbox #f])
    (field [f_checked #f])
    (field [f_readOnly #f])
    (field [f_topAligned #f])
    (field [f_border #f])
    (field [f_left 0])
    (field [f_top 0])
    (field [f_right 0])
    (field [f_bottom 0])
    (field [f_outline 0])
    (field [f_thickness 0])
    (field [f_drawBorder #f])
    (field [f_pixels JR.null])
    (field [f_lineColor 0])
    (field [f_filledWidth 0])
    (define/public (jm_meter_4 _width _height _maximum _value)
    (let ()
      (let/ec jreturn
        (when (or (or (or (or (< _width 1) (< _height 1)) (> _width 4096)) (> _height 4096)) (> (JR.i32 (* _width _height)) 4194304))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Invalid continuous bar dimensions"))))
        (JR.send this jm_slider_8 _width _height 1 #x1877d3 0 _maximum 0 _value)
        (JR.set-field! f_readOnly this #t)
        (JR.set-field! f_topAligned this #t))))
    (define/public (jm_maximum_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_high this)))))
    (define/public (jm_isMeter_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_topAligned this)))))
    (define/public (jm_parseColor_1 _tint)
    (let ()
      (let/ec jreturn
        (jreturn (GDRichText.jm_rgb_1 (JR.replace _tint " " ""))))))
    (define/public (jm_slider_8 _length _height _thumb _tint _minimum _maximum _interval _initial)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this (max 1 _length))
        (JR.set-field! f_trackHeight this (max 1 _height))
        (JR.set-field! f_size this (max 1 _thumb))
        (JR.set-field! f_color this _tint)
        (JR.set-field! f_low this _minimum)
        (JR.set-field! f_high this _maximum)
        (JR.set-field! f_spacing this _interval)
        (JR.send this jm_setValue_1 _initial))))
    (define/public (jm_checkbox_3 _side _tint _initial)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_checkbox this #t)
        (JR.set-field! f_color this _tint)
        (JR.set-field! f_size this _side)
        (JR.set-field! f_checked this _initial))))
    (define/public (jm_setChecked_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_checked this _value))))
    (define/public (jm_setReadOnly_1 _readOnly)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_readOnly this _readOnly))))
    (define/public (jm_checked_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_checked this)))))
    (define/public (jm_setValue_1 _next)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_value this (min (JR.get-field f_high this) (max (JR.get-field f_low this) _next))))))
    (define/public (jm_setMaximum_1 _maximum)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_high this (max (JR.get-field f_low this) _maximum))
        (JR.send this jm_setValue_1 (JR.get-field f_value this)))))
    (define/public (jm_value_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_contains_2 _x _y)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_readOnly this)
            (begin
            (jreturn #f)))
        (when (JR.get-field f_checkbox this)
            (begin
            (jreturn (and (and (and (>= _x 0) (>= _y 0)) (< _x (JR.get-field f_size this))) (< _y (JR.get-field f_size this))))))
        (jreturn (and (and (and (not (JR.get-field f_border this)) (>= _x (JR.idiv (JR.i32 (- (JR.get-field f_size this))) 2))) (<= _x (JR.i32 (+ (JR.get-field f_width this) (JR.idiv (JR.get-field f_size this) 2))))) (<= (JR.i32 (abs _y)) (JR.get-field f_size this)))))))
    (define/public (jm_input_2 _x _press)
    (let ([_offset JR.null][_ticks JR.null][_inverse JR.null])
      (let/ec jreturn
        (when (JR.get-field f_readOnly this)
            (begin
            (jreturn (void))))
        (when (JR.get-field f_checkbox this)
            (begin
            (when _press
                (begin
                (JR.set-field! f_checked this (not (JR.get-field f_checked this)))))
            (jreturn (void))))
        (set! _offset (JR.fdiv (* (JR.toDouble _x) (- (JR.get-field f_high this) (JR.get-field f_low this))) (JR.toDouble (JR.get-field f_width this))))
        (if (> (JR.get-field f_spacing this) 0.0)
            (begin
            (set! _ticks (JR.round JR.d2l (JR.fdiv _offset (JR.get-field f_spacing this))))
            (set! _inverse (JR.fdiv 1.0 (JR.get-field f_spacing this)))
            (JR.send this jm_setValue_1 (+ (JR.get-field f_low this) (if (= _inverse (rint _inverse)) (JR.fdiv (JR.toDouble _ticks) _inverse) (* (JR.toDouble _ticks) (JR.get-field f_spacing this))))))
            (begin
            (JR.send this jm_setValue_1 (+ (JR.get-field f_low this) _offset)))))))
    (define/public (jm_rectangle_5 _x1 _y1 _x2 _y2 _tint)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_border this #t)
        (JR.set-field! f_drawBorder this #t)
        (JR.set-field! f_left this _x1)
        (JR.set-field! f_top this _y1)
        (JR.set-field! f_right this _x2)
        (JR.set-field! f_bottom this _y2)
        (JR.set-field! f_color this _tint))))
    (define/public (jm_beginFrame_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_drawBorder this #f))))
    (define/public (jm_paintMeter_3 _graphics _x _y)
    (let ([_filled JR.null][_length JR.null][_paint JR.null][_column JR.null][_offset JR.null])
      (let/ec jreturn
        (set! _filled (if (> (JR.get-field f_high this) (JR.get-field f_low this)) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (* (JR.toDouble (JR.get-field f_width this)) (- (JR.get-field f_value this) (JR.get-field f_low this))) (- (JR.get-field f_high this) (JR.get-field f_low this))))) 0))
        (set! _length (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_trackHeight this))))
        (when (or (or (not (= _length (JR.length (JR.get-field f_pixels this)))) (not (= _filled (JR.get-field f_filledWidth this)))) (not (= (JR.get-field f_lineColor this) (JR.get-field f_color this))))
            (begin
            (when (not (= (JR.length (JR.get-field f_pixels this)) _length))
                (begin
                (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 _length))))
            (JR.set-field! f_lineColor this (JR.get-field f_color this))
            (JR.set-field! f_filledWidth this _filled)
            (set! _paint (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_color this)))
            (begin
                (set! _column 0)
                (let/ec jbreak (let jloop () (when (< _column (JR.get-field f_width this))
                    (let/ec jcontinue
                (vector-set! (JR.get-field f_pixels this) _column (if (< _column _filled) _paint #x609ba9b8)))
                    (set! _column (JR.i32 (+ _column 1))) (jloop)))))
            (begin
                (set! _offset (JR.get-field f_width this))
                (let/ec jbreak (let jloop () (when (< _offset _length)
                    (let/ec jcontinue
                (JR.arraycopy (JR.get-field f_pixels this) 0 (JR.get-field f_pixels this) _offset (JR.get-field f_width this)))
                    (set! _offset (JR.i32 (+ _offset (JR.get-field f_width this)))) (jloop)))))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 (JR.get-field f_width this) _x (if (JR.get-field f_topAligned this) _y (JR.i32 (- _y (JR.idiv (JR.get-field f_trackHeight this) 2)))) (JR.get-field f_width this) (JR.get-field f_trackHeight this) #t))))
    (define/public (jm_edge_5 _graphics _x _y _width _height)
    (let ([_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_length JR.null])
      (let/ec jreturn
        (set! _left (max _x (JR.send _graphics jm_getClipX_0)))
        (set! _top (max _y (JR.send _graphics jm_getClipY_0)))
        (set! _right (min (JR.i32 (+ _x _width)) (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0)))))
        (set! _bottom (min (JR.i32 (+ _y _height)) (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0)))))
        (when (or (>= _left _right) (>= _top _bottom))
            (begin
            (jreturn (void))))
        (set! _length (JR.i32 (* (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)))))
        (when (or (> _length (JR.length (JR.get-field f_pixels this))) (not (= (JR.get-field f_lineColor this) (JR.get-field f_color this))))
            (begin
            (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 _length))
            (JR.set-field! f_lineColor this (JR.get-field f_color this))
            (Arrays.jm_fill_2 (JR.get-field f_pixels this) (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_color this)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 (JR.i32 (- _right _left)) _left _top (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)) #t))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_width JR.null][_height JR.null][_radius JR.null][_thumb JR.null][_ink JR.null][_pixel JR.null][_dx JR.null][_dy JR.null][_edge JR.null][_tick JR.null][_column JR.null][_row JR.null])
      (let/ec jreturn
        (when (JR.get-field f_border this)
            (begin
            (when (JR.get-field f_drawBorder this)
                (begin
                (set! _width (JR.i32 (- (JR.get-field f_right this) (JR.get-field f_left this))))
                (set! _height (JR.i32 (- (JR.get-field f_bottom this) (JR.get-field f_top this))))
                (JR.send this jm_edge_5 _graphics (JR.i32 (+ _x (JR.get-field f_left this))) (JR.i32 (+ _y (JR.get-field f_top this))) _width (JR.get-field f_thickness this))
                (JR.send this jm_edge_5 _graphics (JR.i32 (+ _x (JR.get-field f_left this))) (JR.i32 (- (JR.i32 (+ _y (JR.get-field f_bottom this))) (JR.get-field f_thickness this))) _width (JR.get-field f_thickness this))
                (JR.send this jm_edge_5 _graphics (JR.i32 (+ _x (JR.get-field f_left this))) (JR.i32 (+ _y (JR.get-field f_top this))) (JR.get-field f_thickness this) _height)
                (JR.send this jm_edge_5 _graphics (JR.i32 (- (JR.i32 (+ _x (JR.get-field f_right this))) (JR.get-field f_thickness this))) (JR.i32 (+ _y (JR.get-field f_top this))) (JR.get-field f_thickness this) _height)))
            (jreturn (void))))
        (when (and (and (JR.get-field f_readOnly this) (not (JR.get-field f_checkbox this))) (or (JR.get-field f_topAligned this) (>= (JR.get-field f_trackHeight this) (JR.get-field f_size this))))
            (begin
            (JR.send this jm_paintMeter_3 _graphics _x _y)
            (jreturn (void))))
        (set! _radius (JR.idiv (JR.get-field f_size this) 2))
        (set! _width (if (JR.get-field f_checkbox this) (JR.get-field f_size this) (JR.i32 (+ (JR.get-field f_width this) (JR.get-field f_size this)))))
        (when (or (<= _width 0) (<= (JR.get-field f_size this) 0))
            (begin
            (jreturn (void))))
        (when (not (= (JR.length (JR.get-field f_pixels this)) (JR.i32 (* _width (JR.get-field f_size this)))))
            (begin
            (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* _width (JR.get-field f_size this)))))))
        (set! _thumb (JR.i32 (+ _radius (if (> (JR.get-field f_high this) (JR.get-field f_low this)) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv (* (JR.toDouble (JR.get-field f_width this)) (- (JR.get-field f_value this) (JR.get-field f_low this))) (- (JR.get-field f_high this) (JR.get-field f_low this))))) 0))))
        (set! _ink (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_color this)))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row (JR.get-field f_size this))
                (let/ec jcontinue
            (begin
                (set! _column 0)
                (let/ec jbreak (let jloop () (when (< _column _width)
                    (let/ec jcontinue
                (set! _pixel 0)
                (if (JR.get-field f_checkbox this)
                    (begin
                    (set! _edge (or (or (or (< _row 2) (< _column 2)) (>= _row (JR.i32 (- (JR.get-field f_size this) 2)))) (>= _column (JR.i32 (- (JR.get-field f_size this) 2)))))
                    (set! _tick (and (and (<= (abs (JR.i32 (- (JR.i32 (+ _row (JR.i32 (abs (JR.i32 (- _column (JR.idiv (JR.get-field f_size this) 3))))))) (JR.idiv (JR.i32 (* (JR.get-field f_size this) 2)) 3)))) 1) (>= _column (JR.idiv (JR.get-field f_size this) 6))) (< _column (JR.idiv (JR.i32 (* (JR.get-field f_size this) 5)) 6))))
                    (set! _pixel (if (or _edge (and (JR.get-field f_checked this) (not _tick))) _ink (JR.i32 #xffffffff))))
                    (begin
                    (set! _dx (JR.i32 (- _column _thumb)))
                    (set! _dy (JR.i32 (- _row _radius)))
                    (if (<= (JR.i32 (+ (JR.i32 (* _dx _dx)) (JR.i32 (* _dy _dy)))) (JR.i32 (* _radius _radius)))
                        (begin
                        (set! _pixel _ink))
                        (when (and (and (and (>= _column _radius) (< _column (JR.i32 (- _width _radius)))) (>= _row (JR.i32 (- _radius (JR.idiv (JR.get-field f_trackHeight this) 2))))) (< _row (JR.i32 (+ (JR.i32 (- _radius (JR.idiv (JR.get-field f_trackHeight this) 2))) (JR.get-field f_trackHeight this)))))
                        (begin
                        (set! _pixel (if (< _column _thumb) _ink (JR.i32 #xff9ba9b8))))))))
                (vector-set! (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _row _width)) _column)) _pixel))
                    (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 _width (if (JR.get-field f_checkbox this) _x (JR.i32 (- _x _radius))) (if (JR.get-field f_checkbox this) _y (JR.i32 (- _y _radius))) _width (JR.get-field f_size this) #t))))))
(define (GDViewControl.jclassValue) GDViewControl%)
(JR.registerType "GDViewControl" GDViewControl%)

(define GDViewControl.jcell_EMPTY 'jnone)
(define (GDViewControl.jstatic_EMPTY)
  (when (eq? GDViewControl.jcell_EMPTY 'jnone) (set! GDViewControl.jcell_EMPTY (GDViewControl.jnew_0)))
  GDViewControl.jcell_EMPTY)
(define (GDViewControl.jsetstatic_EMPTY value) (set! GDViewControl.jcell_EMPTY value))

(define (GDViewControl.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_thickness this 1)
    
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    
    (set-field! f_filledWidth this (JR.i32 (- 1)))
  (void))
(define (GDViewControl.jnew_0)
  (define this (new GDViewControl% [jclass "GDViewControl"]))
  (GDViewControl.jinit_0 this)
  this)



