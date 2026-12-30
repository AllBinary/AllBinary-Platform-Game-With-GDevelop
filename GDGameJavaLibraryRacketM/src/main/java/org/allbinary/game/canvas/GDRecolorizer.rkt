#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDWorldImage.rkt" (GDWorldImage.jnew_1)])
(lazy-require ["./GDInstructionOperands.rkt" (GDInstructionOperands.jm_channel_4)])
(provide (all-defined-out))

; Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
(define GDRecolorizer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDRecolorizer")
    (field [f_rules JR.null])
    (field [f_sources JR.null])
    (field [f_rendered JR.null])
    (define/public (jm_frame_2 _animation _frame)
    (let ([_frames JR.null][_source JR.null][_image JR.null][_width JR.null][_height JR.null][_pixels JR.null][_mapped JR.null])
      (let/ec jreturn
        (set! _frames (vector-ref (JR.get-field f_sources this) (max 0 (min _animation (JR.i32 (- (JR.length (JR.get-field f_sources this)) 1))))))
        (set! _source (vector-ref _frames (floorMod _frame (JR.length _frames))))
        (when (not (JR.send (JR.get-field f_rendered this) jm_containsKey_1 _source))
            (begin
            (set! _image (JR.send _source jm_getSource_0))
            (set! _width (JR.send _image jm_getWidth_0))
            (set! _height (JR.send _image jm_getHeight_0))
            (set! _pixels (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
            (JR.send _image jm_getRGB_7 _pixels 0 _width 0 0 _width _height)
            (GDRecolorizer.jm_apply_2 _pixels (JR.get-field f_rules this))
            (set! _mapped (GDWorldImage.jnew_1 _image))
            (JR.send _mapped jm_setFrame_1 _pixels)
            (JR.send (JR.get-field f_rendered this) jm_put_2 _source _mapped)))
        (jreturn (JR.send (JR.get-field f_rendered this) jm_get_1 _source)))))))
(define (GDRecolorizer.jclassValue) GDRecolorizer%)
(JR.registerType "GDRecolorizer" GDRecolorizer%)

(define GDRecolorizer.jcell_EMPTY 'jnone)
(define (GDRecolorizer.jstatic_EMPTY)
  (when (eq? GDRecolorizer.jcell_EMPTY 'jnone) (set! GDRecolorizer.jcell_EMPTY (GDRecolorizer.jnew_0)))
  GDRecolorizer.jcell_EMPTY)
(define (GDRecolorizer.jsetstatic_EMPTY value) (set! GDRecolorizer.jcell_EMPTY value))

(define (GDRecolorizer.jinit_0 this)
    
    
    (set-field! f_rendered this (HashMap.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rules this (JR.newArray JR.null 0))
        (JR.set-field! f_sources this (JR.newArray JR.null 0 0)))))
(define (GDRecolorizer.jnew_0)
  (define this (new GDRecolorizer% [jclass "GDRecolorizer"]))
  (GDRecolorizer.jinit_0 this)
  this)

(define (GDRecolorizer.jinit_3 this _previous _sources _rule)
    
    
    (set-field! f_rendered this (HashMap.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sources this _sources)
        (JR.set-field! f_rules this (JR.newArray JR.null (JR.i32 (+ (JR.length (JR.get-field f_rules _previous)) 1))))
        (JR.arraycopy (JR.get-field f_rules _previous) 0 (JR.get-field f_rules this) 0 (JR.length (JR.get-field f_rules _previous)))
        (vector-set! (JR.get-field f_rules this) (JR.length (JR.get-field f_rules _previous)) _rule))))
(define (GDRecolorizer.jnew_3 _previous _sources _rule)
  (define this (new GDRecolorizer% [jclass "GDRecolorizer"]))
  (GDRecolorizer.jinit_3 this _previous _sources _rule)
  this)

(define (GDRecolorizer.jm_apply_2 _pixels _rules)
    (let ([_pixel JR.null][_color JR.null][_j JR.null][_i JR.null])
      (let/ec jreturn
        (set! _pixel (GDRecolorizer_Hsl.jnew_1 0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _pixels))
                (let/ec jcontinue
            (set! _color (vector-ref _pixels _i))
            (when (= (JR.urshift _color 24) 0)
                (begin
                (jcontinue (void))))
            (JR.send _pixel jm_set_1 _color)
            (begin
                (set! _j (JR.i32 (- (JR.length _rules) 1)))
                (let/ec jbreak (let jloop () (when (>= _j 0)
                    (let/ec jcontinue
                (when (JR.send (vector-ref _rules _j) jm_matches_1 _pixel)
                    (begin
                    (vector-set! _pixels _i (bitwise-ior (bitwise-and _color (JR.i32 #xff000000)) (JR.send (vector-ref _rules _j) jm_rgb_1 _pixel)))
                    (jbreak (void)))))
                    (set! _j (JR.i32 (- _j 1))) (jloop))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))

(define GDRecolorizer_Hsl%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDRecolorizer_Hsl")
    (field [f_hue 0.0])
    (field [f_saturation 0.0])
    (field [f_lightness 0.0])
    (define/public (jm_set_1 _color)
    (let ([_r JR.null][_g JR.null][_b JR.null][_high JR.null][_low JR.null][_range JR.null])
      (let/ec jreturn
            (set! _r (/ (JR.toDouble (bitwise-and (arithmetic-shift _color (- (bitwise-and 16 31))) 255)) 255.0))
            (set! _g (/ (JR.toDouble (bitwise-and (arithmetic-shift _color (- (bitwise-and 8 31))) 255)) 255.0))
            (set! _b (/ (JR.toDouble (bitwise-and _color 255)) 255.0))
            (set! _high (max _r (max _g _b)))
            (set! _low (min _r (min _g _b)))
            (set! _range (- _high _low))
            (JR.set-field! f_lightness this (/ (+ _high _low) 2.0))
            (if (= _range 0.0)
                (begin
                (JR.set-field! f_hue this 0.0)
                (JR.set-field! f_saturation this 0.0))
                (begin
                (JR.set-field! f_saturation this (JR.fdiv _range (if (> (JR.get-field f_lightness this) 0.5) (- (- 2.0 _high) _low) (+ _high _low))))
                (if (= _high _r)
                    (begin
                    (JR.set-field! f_hue this (+ (JR.fdiv (- _g _b) _range) (JR.toDouble (if (< _g _b) 6 0)))))
                    (if (= _high _g)
                    (begin
                    (JR.set-field! f_hue this (+ (JR.fdiv (- _b _r) _range) 2.0)))
                    (begin
                    (JR.set-field! f_hue this (+ (JR.fdiv (- _r _g) _range) 4.0)))))
                (JR.update! (JR.get-field f_hue this) jold (/ jold 6.0)))))))))
(define (GDRecolorizer_Hsl.jclassValue) GDRecolorizer_Hsl%)
(JR.registerType "GDRecolorizer_Hsl" GDRecolorizer_Hsl%)

(define (GDRecolorizer_Hsl.jinit_1 this _color)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.send this jm_set_1 _color))))
(define (GDRecolorizer_Hsl.jnew_1 _color)
  (define this (new GDRecolorizer_Hsl% [jclass "GDRecolorizer_Hsl"]))
  (GDRecolorizer_Hsl.jinit_1 this _color)
  this)


(define GDRecolorizer_Rule%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDRecolorizer_Rule")
    (field [f_from JR.null])
    (field [f_to JR.null])
    (field [f_hueScope 0.0])
    (field [f_saturationScope 0.0])
    (field [f_lightnessScope 0.0])
    (define/public (jm_matches_1 _pixel)
    (let ([_difference JR.null])
      (let/ec jreturn
            (set! _difference (- (GDRecolorizer_Rule.jm_wrap_1 (+ (- (JR.get-field f_hue _pixel) (JR.get-field f_hue (JR.get-field f_from this))) 0.5)) 0.5))
            (jreturn (and (and (or (>= (JR.get-field f_hueScope this) 0.5) (<= (abs _difference) (JR.get-field f_hueScope this))) (<= (abs (- (JR.get-field f_saturation _pixel) (JR.get-field f_saturation (JR.get-field f_from this)))) (JR.get-field f_saturationScope this))) (<= (abs (- (JR.get-field f_lightness _pixel) (JR.get-field f_lightness (JR.get-field f_from this)))) (JR.get-field f_lightnessScope this)))))))
    (define/public (jm_rgb_1 _pixel)
    (let ([_hue JR.null][_saturation JR.null][_lightness JR.null])
      (let/ec jreturn
            (set! _hue (JR.i32 (* 360 (if (= (JR.get-field f_saturation _pixel) 0) (JR.get-field f_hue (JR.get-field f_to this)) (GDRecolorizer_Rule.jm_wrap_1 (+ (- (JR.get-field f_hue _pixel) (JR.get-field f_hue (JR.get-field f_from this))) (JR.get-field f_hue (JR.get-field f_to this))))))))
            (set! _saturation (if (> (JR.get-field f_lightness _pixel) 0.999) (JR.get-field f_saturation (JR.get-field f_to this)) (GDRecolorizer_Rule.jm_clamp_1 (- (+ (JR.get-field f_saturation _pixel) (JR.get-field f_saturation (JR.get-field f_to this))) (JR.get-field f_saturation (JR.get-field f_from this))))))
            (set! _lightness (GDRecolorizer_Rule.jm_clamp_1 (- (+ (JR.get-field f_lightness _pixel) (JR.get-field f_lightness (JR.get-field f_to this))) (JR.get-field f_lightness (JR.get-field f_from this)))))
            (jreturn (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 0) (bitwise-and 16 31))) (JR.i32 (arithmetic-shift (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 8) (bitwise-and 8 31)))) (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 4))))))))
(define (GDRecolorizer_Rule.jclassValue) GDRecolorizer_Rule%)
(JR.registerType "GDRecolorizer_Rule" GDRecolorizer_Rule%)

(define (GDRecolorizer_Rule.jinit_5 this _from _to _hue _saturation _lightness)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_from this (GDRecolorizer_Hsl.jnew_1 _from))
            (JR.set-field! f_to this (GDRecolorizer_Hsl.jnew_1 _to))
            (JR.set-field! f_hueScope this (max 0 (/ _hue 360.0)))
            (JR.set-field! f_saturationScope this (max 0 (/ _saturation 100.0)))
            (JR.set-field! f_lightnessScope this (max 0 (/ _lightness 100.0))))))
(define (GDRecolorizer_Rule.jnew_5 _from _to _hue _saturation _lightness)
  (define this (new GDRecolorizer_Rule% [jclass "GDRecolorizer_Rule"]))
  (GDRecolorizer_Rule.jinit_5 this _from _to _hue _saturation _lightness)
  this)

(define (GDRecolorizer_Rule.jm_clamp_1 _value)
    (let ()
      (let/ec jreturn
            (jreturn (max 0 (min 1 _value))))))

(define (GDRecolorizer_Rule.jm_wrap_1 _value)
    (let ()
      (let/ec jreturn
            (jreturn (- _value (floor _value))))))




