#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["./GDRichText.rkt" (GDRichText.jm_rgb_1)])
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; State transitions for built-in sprite button effects with a single idle frame. 
(define GDButtonEffect%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDButtonEffect")
    (field [f_mode JR.null])
    (field [f_state JR.null])
    (field [f_target JR.null])
    (field [f_easing JR.null])
    (field [f_start 0])
    (field [f_duration 0])
    (field [f_from 0.0])
    (field [f_to 0.0])
    (field [f_value 0.0])
    (field [f_color 0])
    (field [f_fromColor 0])
    (field [f_toColor 0])
    (field [f_source JR.null])
    (field [f_output JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_drawWidth 0])
    (field [f_drawHeight 0])
    (field [f_thickness 0])
    (field [f_edge 0])
    (field [f_outlined #f])
    (field [f_outline JR.null])
    (define/public (jm_target_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_target this)))))
    (define/public (jm_value_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_color_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_color this)))))
    (define/public (jm_ease_1 _t)
    (let ([_shift JR.null][_bump JR.null])
      (let/ec jreturn
        (when (equal? "easeOutQuad" (JR.get-field f_easing this))
            (begin
            (jreturn (* _t (- 2.0 _t)))))
        (when (equal? "easeInOutQuad" (JR.get-field f_easing this))
            (begin
            (jreturn (if (< _t 0.5) (* (* 2.0 _t) _t) (- 1.0 (* (* 2.0 (- 1.0 _t)) (- 1.0 _t)))))))
        (when (equal? "easeOutBounce" (JR.get-field f_easing this))
            (begin
            (when (< _t (/ 1.0 2.75))
                (begin
                (jreturn (* (* 7.5625 _t) _t))))
            (set! _shift (if (< _t (/ 2.0 2.75)) 1.5 (if (< _t (/ 2.5 2.75)) 2.25 2.625)))
            (set! _bump (- _t (/ _shift 2.75)))
            (jreturn (+ (* (* 7.5625 _bump) _bump) (if (= _shift 1.5) 0.75 (if (= _shift 2.25) 0.9375 0.984375))))))
        (jreturn _t))))
    (define/public (jm_update_6 _layer _next _requested _now _easing _millis)
    (let ([_changed JR.null][_elapsed JR.null][_progress JR.null][_a JR.null][_b JR.null][_shift JR.null])
      (let/ec jreturn
        (set! _changed (not (equal? _next (JR.get-field f_state this))))
        (if _changed
            (begin
            (JR.set-field! f_duration this (if (= (string-length (JR.get-field f_state this)) 0) 0 _millis))
            (JR.set-field! f_state this _next)
            (JR.set-field! f_start this _now)
            (JR.set-field! f_easing this _easing)
            (JR.set-field! f_target this _requested)
            (when (JR.endsWith (JR.get-field f_mode this) "ButtonAnimationName")
                (begin
                (when (and (not (= (string-length _requested) 0)) (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 _requested)))
                    (begin
                    (JR.send _layer jm_resetAnimation_0)))
                (jreturn (void))))
            (if (JR.endsWith (JR.get-field f_mode this) "ButtonColorTintTween")
                (begin
                (JR.set-field! f_fromColor this (JR.get-field f_color this))
                (JR.set-field! f_toColor this (GDRichText.jm_rgb_1 _requested)))
                (when (not (JR.endsWith (JR.get-field f_mode this) "ButtonObjectEffects"))
                (begin
                (JR.set-field! f_from this (JR.get-field f_value this))
                (JR.set-field! f_to this (Double.jm_parseDouble_1 _requested))))))
            (when (= (JR.get-field f_duration this) 0)
            (begin
            (jreturn (void)))))
        (set! _elapsed (max 0 (JR.i64 (- _now (JR.get-field f_start this)))))
        (when (>= _elapsed (JR.get-field f_duration this))
            (begin
            (JR.set-field! f_duration this 0)))
        (set! _progress (if (= (JR.get-field f_duration this) 0) (JR.toDouble 1) (JR.send this jm_ease_1 (JR.fdiv (JR.toDouble _elapsed) (JR.toDouble (JR.get-field f_duration this))))))
        (JR.set-field! f_value this (+ (JR.get-field f_from this) (* (- (JR.get-field f_to this) (JR.get-field f_from this)) _progress)))
        (when (JR.endsWith (JR.get-field f_mode this) "ButtonAngleTween")
            (begin
            (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2l (JR.get-field f_value this))) _layer)
            (jreturn (void))))
        (when (JR.endsWith (JR.get-field f_mode this) "ButtonScaleTween")
            (begin
            (JR.set-field! f_scaleX (JR.get-field f_gdObject _layer) (JR.f32 (JR.get-field f_value this)))
            (JR.set-field! f_scaleY (JR.get-field f_gdObject _layer) (JR.f32 (JR.get-field f_value this)))))
        (when (JR.endsWith (JR.get-field f_mode this) "ButtonColorTintTween")
            (begin
            (JR.set-field! f_color this 0)
            (begin
                (set! _shift 0)
                (let/ec jbreak (let jloop () (when (<= _shift 16)
                    (let/ec jcontinue
                (set! _a (bitwise-and (JR.urshift (JR.get-field f_fromColor this) _shift) 255))
                (set! _b (bitwise-and (JR.urshift (JR.get-field f_toColor this) _shift) 255))
                (JR.update! (JR.get-field f_color this) jold (bitwise-ior jold (JR.i32 (arithmetic-shift (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble _a) (* (JR.toDouble (JR.i32 (- _b _a))) _progress)))) (bitwise-and _shift 31))))))
                    (set! _shift (JR.i32 (+ _shift 8))) (jloop)))))))
        (JR.send this jm_rasterize_1 _layer))))
    (define/public (jm_rasterize_1 _layer)
    (let ([_scale JR.null][_count JR.null][_grey JR.null][_brightness JR.null][_red JR.null][_green JR.null][_blue JR.null][_row JR.null][_px JR.null][_r JR.null][_g JR.null][_b JR.null][_rgb JR.null][_x JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_source this)) 0)
            (begin
            (jreturn (void))))
        (set! _scale (JR.endsWith (JR.get-field f_mode this) "ButtonScaleTween"))
        (JR.set-field! f_drawWidth this (max 1 (if _scale (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_width this)) (JR.get-field f_value this)))) (JR.get-field f_width (JR.get-field f_gdObject _layer)))))
        (JR.set-field! f_drawHeight this (max 1 (if _scale (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_height this)) (JR.get-field f_value this)))) (JR.get-field f_height (JR.get-field f_gdObject _layer)))))
        (set! _count (JR.i32 (* (JR.get-field f_drawWidth this) (JR.get-field f_drawHeight this))))
        (when (< (JR.length (JR.get-field f_output this)) _count)
            (begin
            (JR.set-field! f_output this (JR.newTypedArray #\I 0 _count))))
        (set! _grey (equal? "BlackAndWhite" (JR.get-field f_target this)))
        (set! _brightness (if (JR.endsWith (JR.get-field f_mode this) "ButtonObjectEffectTween") (JR.get-field f_value this) (JR.toDouble 1)))
        (set! _red (/ (* (JR.toDouble (bitwise-and (arithmetic-shift (JR.get-field f_color this) (- (bitwise-and 16 31))) 255)) _brightness) 255.0))
        (set! _green (/ (* (JR.toDouble (bitwise-and (arithmetic-shift (JR.get-field f_color this) (- (bitwise-and 8 31))) 255)) _brightness) 255.0))
        (set! _blue (/ (* (JR.toDouble (bitwise-and (JR.get-field f_color this) 255)) _brightness) 255.0))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y (JR.get-field f_drawHeight this))
                (let/ec jcontinue
            (set! _row (JR.i32 (* (JR.idiv (JR.i32 (* _y (JR.get-field f_height this))) (JR.get-field f_drawHeight this)) (JR.get-field f_width this))))
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< _x (JR.get-field f_drawWidth this))
                    (let/ec jcontinue
                (set! _px (vector-ref (JR.get-field f_source this) (JR.i32 (+ _row (JR.idiv (JR.i32 (* _x (JR.get-field f_width this))) (JR.get-field f_drawWidth this))))))
                (set! _r (min 255 (JR.castIntegral 'INT (* (JR.toDouble (bitwise-and (arithmetic-shift _px (- (bitwise-and 16 31))) 255)) _red))))
                (set! _g (min 255 (JR.castIntegral 'INT (* (JR.toDouble (bitwise-and (arithmetic-shift _px (- (bitwise-and 8 31))) 255)) _green))))
                (set! _b (min 255 (JR.castIntegral 'INT (* (JR.toDouble (bitwise-and _px 255)) _blue))))
                (set! _rgb (if _grey (JR.i32 (* (JR.idiv (JR.i32 (+ (JR.i32 (+ (JR.i32 (* _r 299)) (JR.i32 (* _g 587)))) (JR.i32 (* _b 114)))) 1000) #x010101)) (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _r (bitwise-and 16 31))) (JR.i32 (arithmetic-shift _g (bitwise-and 8 31)))) _b)))
                (vector-set! (JR.get-field f_output this) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_drawWidth this))) _x)) (bitwise-ior (bitwise-and _px (JR.i32 #xff000000)) _rgb)))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop)))))
        (JR.set-field! f_outlined this (equal? "Outline" (JR.get-field f_target this)))
        (when (JR.get-field f_outlined this)
            (begin
            (when (not (= (JR.length (JR.get-field f_outline this)) _count))
                (begin
                (JR.set-field! f_outline this (JR.newTypedArray #\I 0 _count))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _count)
                    (let/ec jcontinue
                (vector-set! (JR.get-field f_outline this) _i (bitwise-ior (bitwise-and (vector-ref (JR.get-field f_output this) _i) (JR.i32 #xff000000)) (JR.get-field f_edge this))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_dx JR.null][_dy JR.null][_step JR.null])
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_output this)) 0)
            (begin
            (jreturn #f)))
        (when (JR.get-field f_outlined this)
            (begin
            (begin
                (set! _step 0)
                (let/ec jbreak (let jloop () (when (< _step 16)
                    (let/ec jcontinue
                (set! _dx (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_thickness this)) (cos (/ (* (JR.toDouble _step) (Math.jstatic_PI)) 8.0))))))
                (set! _dy (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_thickness this)) (sin (/ (* (JR.toDouble _step) (Math.jstatic_PI)) 8.0))))))
                (JR.send _graphics jm_drawRGB_8 (JR.get-field f_outline this) 0 (JR.get-field f_drawWidth this) (JR.i32 (+ _x _dx)) (JR.i32 (+ _y _dy)) (JR.get-field f_drawWidth this) (JR.get-field f_drawHeight this) #t))
                    (set! _step (JR.i32 (+ _step 1))) (jloop)))))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_output this) 0 (JR.get-field f_drawWidth this) _x _y (JR.get-field f_drawWidth this) (JR.get-field f_drawHeight this) #t)
        (jreturn #t))))))
(define (GDButtonEffect.jclassValue) GDButtonEffect%)
(JR.registerType "GDButtonEffect" GDButtonEffect%)

(define GDButtonEffect.jcell_EMPTY 'jnone)
(define (GDButtonEffect.jstatic_EMPTY)
  (when (eq? GDButtonEffect.jcell_EMPTY 'jnone) (set! GDButtonEffect.jcell_EMPTY (GDButtonEffect.jnew_0)))
  GDButtonEffect.jcell_EMPTY)
(define (GDButtonEffect.jsetstatic_EMPTY value) (set! GDButtonEffect.jcell_EMPTY value))

(define (GDButtonEffect.jinit_0 this)
    (set-field! f_mode this "")
    (set-field! f_state this "")
    (set-field! f_target this "")
    (set-field! f_easing this "")
    
    
    
    
    
    (set-field! f_color this #xffffff)
    
    
    (set-field! f_source this (JR.newTypedArray #\I 0 0))
    (set-field! f_output this (JR.newTypedArray #\I 0 0))
    
    
    
    
    
    
    
    (set-field! f_outline this (JR.newTypedArray #\I 0 0))
    (let ()
      (let/ec jreturn (void))))
(define (GDButtonEffect.jnew_0)
  (define this (new GDButtonEffect% [jclass "GDButtonEffect"]))
  (GDButtonEffect.jinit_0 this)
  this)

(define (GDButtonEffect.jinit_4 this _mode _asset _thickness _outline)
    (set-field! f_mode this "")
    (set-field! f_state this "")
    (set-field! f_target this "")
    (set-field! f_easing this "")
    
    
    
    
    
    (set-field! f_color this #xffffff)
    
    
    (set-field! f_source this (JR.newTypedArray #\I 0 0))
    (set-field! f_output this (JR.newTypedArray #\I 0 0))
    
    
    
    
    
    
    
    (set-field! f_outline this (JR.newTypedArray #\I 0 0))
    (let ([_image JR.null])
      (let/ec jreturn
        (JR.set-field! f_mode this _mode)
        (JR.set-field! f_thickness this _thickness)
        (when (not (= (string-length _outline) 0))
            (begin
            (JR.set-field! f_edge this (GDRichText.jm_rgb_1 _outline))))
        (when (or (JR.endsWith _mode "ButtonAnimationName") (JR.endsWith _mode "ButtonAngleTween"))
            (begin
            (jreturn (void))))
        (set! _image (GDWorldImage.jm_load_1 _asset))
        (JR.set-field! f_width this (JR.send _image jm_getWidth_0))
        (JR.set-field! f_height this (JR.send _image jm_getHeight_0))
        (JR.set-field! f_source this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
        (JR.send _image jm_getRGB_7 (JR.get-field f_source this) 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this)))))
(define (GDButtonEffect.jnew_4 _mode _asset _thickness _outline)
  (define this (new GDButtonEffect% [jclass "GDButtonEffect"]))
  (GDButtonEffect.jinit_4 this _mode _asset _thickness _outline)
  this)



