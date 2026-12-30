#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Character.rkt"
  "../../../../java/lang/StringBuilder.rkt")
(lazy-require ["./GDRichText.rkt" (GDRichText.jm_rgb_1)])
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
(define GDBitmapText%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDBitmapText")
    (field [f_glyphs JR.null])
    (field [f_lineHeight 0])
    (field [f_wrap 0])
    (field [f_atlasWidth 0])
    (field [f_scale 0.0])
    (field [f_atlas JR.null])
    (field [f_pixels JR.null])
    (field [f_mask JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_tint 0])
    (field [f_text JR.null])
    (field [f_recolor #f])
    (field [f_outlined JR.null])
    (field [f_buttonThickness 0])
    (field [f_buttonColor 0])
    (field [f_buttonPixels JR.null])
    (define/public (jm_buttonOutline_2 _thickness _color)
    (let ([_edge JR.null])
      (let/ec jreturn
        (when (eq? this (GDBitmapText.jstatic_EMPTY))
            (begin
            (jreturn (void))))
        (set! _edge (if (and (> _thickness 0) (not (= (string-length _color) 0))) (GDRichText.jm_rgb_1 _color) 0))
        (when (and (= (JR.get-field f_buttonThickness this) _thickness) (= (JR.get-field f_buttonColor this) _edge))
            (begin
            (jreturn (void))))
        (JR.set-field! f_buttonThickness this _thickness)
        (JR.set-field! f_buttonColor this _edge)
        (JR.set-field! f_recolor this #t))))
    (define/public (jm_text_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_text this)))))
    (define/public (jm_tint_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_tint this)))))
    (define/public (jm_width_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_height_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_setTint_1 _color)
    (let ()
      (let/ec jreturn
        (when (and (not (eq? this (GDBitmapText.jstatic_EMPTY))) (not (= (JR.get-field f_tint this) _color)))
            (begin
            (JR.set-field! f_tint this _color)
            (JR.set-field! f_recolor this #t))))))
    (define/public (jm_wordWidth_1 _start)
    (let ([_length JR.null][_glyph JR.null][_i JR.null])
      (let/ec jreturn
        (set! _length 0)
        (begin
            (set! _i _start)
            (let/ec jbreak (let jloop () (when (and (< _i (string-length (JR.get-field f_text this))) (not (Character.jm_isWhitespace_1 (JR.charAt (JR.get-field f_text this) _i))))
                (let/ec jcontinue
            (set! _glyph (JR.send (JR.get-field f_glyphs this) jm_get_1 (JR.castIntegral 'INT (JR.charAt (JR.get-field f_text this) _i))))
            (when (not (JR.null? _glyph))
                (begin
                (set! _length (JR.i32 (+ _length (vector-ref _glyph 6)))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _length))))
    (define/public (jm_colorGlyphs_2 _symbols _rgb)
    (let ([_glyph JR.null][_start JR.null][_x JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_outlined this (if (= (bitwise-and _rgb #xffffff) #xffffff) _symbols ""))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (string-length _symbols))
                (let/ec jcontinue
            (set! _glyph (JR.send (JR.get-field f_glyphs this) jm_get_1 (JR.castIntegral 'INT (JR.charAt _symbols _i))))
            (when (JR.null? _glyph)
                (begin
                (jcontinue (void))))
            (begin
                (set! _y 0)
                (let/ec jbreak (let jloop () (when (< _y (vector-ref _glyph 3))
                    (let/ec jcontinue
                (set! _start (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (vector-ref _glyph 1) _y)) (JR.get-field f_atlasWidth this))) (vector-ref _glyph 0))))
                (begin
                    (set! _x 0)
                    (let/ec jbreak (let jloop () (when (< _x (vector-ref _glyph 2))
                        (let/ec jcontinue
                    (vector-set! (JR.get-field f_atlas this) (JR.i32 (+ _start _x)) (bitwise-ior (bitwise-and (vector-ref (JR.get-field f_atlas this) (JR.i32 (+ _start _x))) (JR.i32 #xff000000)) (bitwise-and _rgb #xffffff))))
                        (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                    (set! _y (JR.i32 (+ _y 1))) (jloop))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_setText_1 _value)
    (let ([_maxWidth JR.null][_x JR.null][_y JR.null][_letter JR.null][_glyph JR.null][_i JR.null][_pass JR.null])
      (let/ec jreturn
        (when (or (eq? this (GDBitmapText.jstatic_EMPTY)) (equal? (JR.get-field f_text this) _value))
            (begin
            (jreturn (void))))
        (JR.set-field! f_text this _value)
        (set! _maxWidth 0)
        (begin
            (set! _pass 0)
            (let/ec jbreak (let jloop () (when (< _pass 2)
                (let/ec jcontinue
            (set! _x 0)
            (set! _y 0)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (string-length _value))
                    (let/ec jcontinue
                (set! _letter (JR.charAt _value _i))
                (when (= _letter 10)
                    (begin
                    (set! _x 0)
                    (set! _y (JR.i32 (+ _y (JR.get-field f_lineHeight this))))
                    (jcontinue (void))))
                (set! _glyph (JR.send (JR.get-field f_glyphs this) jm_get_1 (JR.castIntegral 'INT _letter)))
                (when (JR.null? _glyph)
                    (begin
                    (jcontinue (void))))
                (when (and (and (and (and (> (JR.get-field f_wrap this) 0) (> _x 0)) (> _i 0)) (Character.jm_isWhitespace_1 (JR.charAt _value (JR.i32 (- _i 1))))) (> (* (JR.toDouble (JR.i32 (+ _x (JR.send this jm_wordWidth_1 _i)))) (JR.get-field f_scale this)) (JR.toDouble (JR.get-field f_wrap this))))
                    (begin
                    (set! _x 0)
                    (set! _y (JR.i32 (+ _y (JR.get-field f_lineHeight this))))))
                (when (= _pass 1)
                    (begin
                    (when (>= (JR.indexOf (JR.get-field f_outlined this) _letter) 0)
                        (begin
                        (JR.send this jm_outline_3 _glyph (JR.i32 (+ _x (vector-ref _glyph 4))) (JR.i32 (+ _y (vector-ref _glyph 5))))))
                    (JR.send this jm_drawGlyph_3 _glyph (JR.i32 (+ _x (vector-ref _glyph 4))) (JR.i32 (+ _y (vector-ref _glyph 5))))))
                (set! _maxWidth (max _maxWidth (JR.i32 (+ (JR.i32 (+ _x (vector-ref _glyph 4))) (vector-ref _glyph 2)))))
                (set! _x (JR.i32 (+ _x (vector-ref _glyph 6)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (when (= _pass 0)
                (begin
                (JR.set-field! f_width this (max 1 (JR.castIntegral 'INT (ceil (* (JR.toDouble _maxWidth) (JR.get-field f_scale this))))))
                (JR.set-field! f_height this (max 1 (JR.castIntegral 'INT (ceil (* (JR.toDouble (JR.i32 (+ _y (JR.get-field f_lineHeight this)))) (JR.get-field f_scale this))))))
                (JR.set-field! f_mask this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
                (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_mask this)))))))
                (set! _pass (JR.i32 (+ _pass 1))) (jloop)))))
        (JR.set-field! f_recolor this #t))))
    (define/public (jm_drawGlyph_3 _glyph _dx _dy)
    (let ([_left JR.null][_top JR.null][_pixel JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _left (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _dx) (JR.get-field f_scale this)))))
        (set! _top (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _dy) (JR.get-field f_scale this)))))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (and (< (JR.toDouble _y) (* (JR.toDouble (vector-ref _glyph 3)) (JR.get-field f_scale this))) (< (JR.i32 (+ _top _y)) (JR.get-field f_height this)))
                (let/ec jcontinue
            (when (< (JR.i32 (+ _top _y)) 0)
                (begin
                (jcontinue (void))))
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (and (< (JR.toDouble _x) (* (JR.toDouble (vector-ref _glyph 2)) (JR.get-field f_scale this))) (< (JR.i32 (+ _left _x)) (JR.get-field f_width this)))
                    (let/ec jcontinue
                (when (< (JR.i32 (+ _left _x)) 0)
                    (begin
                    (jcontinue (void))))
                (set! _pixel (vector-ref (JR.get-field f_atlas this) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (vector-ref _glyph 1) (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _y) (JR.get-field f_scale this))))) (JR.get-field f_atlasWidth this))) (vector-ref _glyph 0))) (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _x) (JR.get-field f_scale this)))))))
                (when (not (= (JR.urshift _pixel 24) 0))
                    (begin
                    (vector-set! (JR.get-field f_mask this) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _top _y)) (JR.get-field f_width this))) _left)) _x)) _pixel))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop))))))))
    (define/public (jm_outline_3 _glyph _dx _dy)
    (let ([_left JR.null][_top JR.null][_pixel JR.null][_index JR.null][_col JR.null][_row JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _left (JR.castIntegral 'INT (* (JR.toDouble _dx) (JR.get-field f_scale this))))
        (set! _top (JR.castIntegral 'INT (* (JR.toDouble _dy) (JR.get-field f_scale this))))
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< (JR.toDouble _y) (* (JR.toDouble (vector-ref _glyph 3)) (JR.get-field f_scale this)))
                (let/ec jcontinue
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< (JR.toDouble _x) (* (JR.toDouble (vector-ref _glyph 2)) (JR.get-field f_scale this)))
                    (let/ec jcontinue
                (set! _pixel (vector-ref (JR.get-field f_atlas this) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (vector-ref _glyph 1) (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _y) (JR.get-field f_scale this))))) (JR.get-field f_atlasWidth this))) (vector-ref _glyph 0))) (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _x) (JR.get-field f_scale this)))))))
                (when (< (JR.urshift _pixel 24) 128)
                    (begin
                    (jcontinue (void))))
                (begin
                    (set! _row (max 0 (JR.i32 (- (JR.i32 (+ _top _y)) 1))))
                    (let/ec jbreak (let jloop () (when (<= _row (min (JR.i32 (- (JR.get-field f_height this) 1)) (JR.i32 (+ (JR.i32 (+ _top _y)) 1))))
                        (let/ec jcontinue
                    (begin
                        (set! _col (max 0 (JR.i32 (- (JR.i32 (+ _left _x)) 1))))
                        (let/ec jbreak (let jloop () (when (<= _col (min (JR.i32 (- (JR.get-field f_width this) 1)) (JR.i32 (+ (JR.i32 (+ _left _x)) 1))))
                            (let/ec jcontinue
                        (set! _index (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_width this))) _col)))
                        (when (= (vector-ref (JR.get-field f_mask this) _index) 0)
                            (begin
                            (vector-set! (JR.get-field f_mask this) _index (JR.i32 #xff202020)))))
                            (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                        (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop))))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_pixel JR.null][_red JR.null][_green JR.null][_blue JR.null][_i JR.null][_dx JR.null][_dy JR.null][_step JR.null])
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_pixels this)) 0)
            (begin
            (jreturn (void))))
        (when (JR.get-field f_recolor this)
            (begin
            (when (and (> (JR.get-field f_buttonThickness this) 0) (not (= (JR.length (JR.get-field f_buttonPixels this)) (JR.length (JR.get-field f_mask this)))))
                (begin
                (JR.set-field! f_buttonPixels this (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_mask this))))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_mask this)))
                    (let/ec jcontinue
                (set! _pixel (vector-ref (JR.get-field f_mask this) _i))
                (when (> (JR.get-field f_buttonThickness this) 0)
                    (begin
                    (vector-set! (JR.get-field f_buttonPixels this) _i (bitwise-ior (bitwise-and _pixel (JR.i32 #xff000000)) (bitwise-and (JR.get-field f_buttonColor this) #xffffff)))))
                (set! _red (JR.idiv (JR.i32 (* (bitwise-and (JR.urshift _pixel 16) 255) (bitwise-and (JR.urshift (JR.get-field f_tint this) 16) 255))) 255))
                (set! _green (JR.idiv (JR.i32 (* (bitwise-and (JR.urshift _pixel 8) 255) (bitwise-and (JR.urshift (JR.get-field f_tint this) 8) 255))) 255))
                (set! _blue (JR.idiv (JR.i32 (* (bitwise-and _pixel 255) (bitwise-and (JR.get-field f_tint this) 255))) 255))
                (vector-set! (JR.get-field f_pixels this) _i (bitwise-ior (bitwise-ior (bitwise-ior (bitwise-and _pixel (JR.i32 #xff000000)) (JR.i32 (arithmetic-shift _red (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift _green (bitwise-and 8 31)))) _blue)))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.set-field! f_recolor this #f)))
        (when (> (JR.get-field f_buttonThickness this) 0)
            (begin
            (begin
                (set! _step 0)
                (let/ec jbreak (let jloop () (when (< _step 16)
                    (let/ec jcontinue
                (set! _dx (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_buttonThickness this)) (cos (/ (* (JR.toDouble _step) (Math.jstatic_PI)) 8.0))))))
                (set! _dy (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble (JR.get-field f_buttonThickness this)) (sin (/ (* (JR.toDouble _step) (Math.jstatic_PI)) 8.0))))))
                (JR.send _graphics jm_drawRGB_8 (JR.get-field f_buttonPixels this) 0 (JR.get-field f_width this) (JR.i32 (+ _x _dx)) (JR.i32 (+ _y _dy)) (JR.get-field f_width this) (JR.get-field f_height this) #t))
                    (set! _step (JR.i32 (+ _step 1))) (jloop)))))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 (JR.get-field f_width this) _x _y (JR.get-field f_width this) (JR.get-field f_height this) #t))))))
(define (GDBitmapText.jclassValue) GDBitmapText%)
(JR.registerType "GDBitmapText" GDBitmapText%)

(define GDBitmapText.jcell_EMPTY 'jnone)
(define (GDBitmapText.jstatic_EMPTY)
  (when (eq? GDBitmapText.jcell_EMPTY 'jnone) (set! GDBitmapText.jcell_EMPTY (GDBitmapText.jnew_0)))
  GDBitmapText.jcell_EMPTY)
(define (GDBitmapText.jsetstatic_EMPTY value) (set! GDBitmapText.jcell_EMPTY value))

(define (GDBitmapText.jinit_0 this)
    (set-field! f_glyphs this (HashMap.jnew_0))
    
    
    
    
    (set-field! f_atlas this (JR.newTypedArray #\I 0 0))
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    (set-field! f_mask this (JR.newTypedArray #\I 0 0))
    
    
    
    (set-field! f_text this "")
    (set-field! f_recolor this #t)
    (set-field! f_outlined this "")
    
    
    (set-field! f_buttonPixels this (JR.newTypedArray #\I 0 0))
    (let ()
      (let/ec jreturn (void))))
(define (GDBitmapText.jnew_0)
  (define this (new GDBitmapText% [jclass "GDBitmapText"]))
  (GDBitmapText.jinit_0 this)
  this)

(define (GDBitmapText.jinit_6 this _asset _metrics _scale _wrap _tint _initial)
    (set-field! f_glyphs this (HashMap.jnew_0))
    
    
    
    
    (set-field! f_atlas this (JR.newTypedArray #\I 0 0))
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    (set-field! f_mask this (JR.newTypedArray #\I 0 0))
    
    
    
    (set-field! f_text this "")
    (set-field! f_recolor this #t)
    (set-field! f_outlined this "")
    
    
    (set-field! f_buttonPixels this (JR.newTypedArray #\I 0 0))
    (let ([_image JR.null][_fields JR.null][_glyph JR.null][_k JR.null][_i JR.null][_value JR.null][_code JR.null])
      (let/ec jreturn
        (set! _image (GDWorldImage.jm_load_1 _asset))
        (JR.set-field! f_atlasWidth this (JR.send _image jm_getWidth_0))
        (JR.set-field! f_atlas this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_atlasWidth this) (JR.send _image jm_getHeight_0)))))
        (JR.send _image jm_getRGB_7 (JR.get-field f_atlas this) 0 (JR.get-field f_atlasWidth this) 0 0 (JR.get-field f_atlasWidth this) (JR.send _image jm_getHeight_0))
        (JR.set-field! f_scale this _scale)
        (JR.set-field! f_wrap this _wrap)
        (JR.set-field! f_tint this _tint)
        (set! _fields (JR.split _metrics ","))
        (JR.set-field! f_lineHeight this (Integer.jm_parseInt_1 (vector-ref _fields 0)))
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (< (JR.i32 (+ _i 7)) (JR.length _fields))
                (let/ec jcontinue
            (set! _glyph (JR.newTypedArray #\I 0 7))
            (begin
                (set! _k 0)
                (let/ec jbreak (let jloop () (when (< _k 7)
                    (let/ec jcontinue
                (vector-set! _glyph _k (Integer.jm_parseInt_1 (vector-ref _fields (JR.i32 (+ (JR.i32 (+ _i _k)) 1))))))
                    (set! _k (JR.i32 (+ _k 1))) (jloop)))))
            (JR.send (JR.get-field f_glyphs this) jm_put_2 (Integer.jm_parseInt_1 (vector-ref _fields _i)) _glyph))
                (set! _i (JR.i32 (+ _i 8))) (jloop)))))
        (set! _value (StringBuilder.jnew_0))
        (when (not (= (string-length _initial) 0))
            (begin
            (let/ec jbreak (JR.forEach (JR.split _initial ",") (lambda (_code)
                    (let/ec jcontinue
                (send _value jm_append_1 (JR.charString (JR.castIntegral 'CHAR (Integer.jm_parseInt_1 _code))))))))))
        (JR.send this jm_setText_1 (JR.send _value jm_toString_0)))))
(define (GDBitmapText.jnew_6 _asset _metrics _scale _wrap _tint _initial)
  (define this (new GDBitmapText% [jclass "GDBitmapText"]))
  (GDBitmapText.jinit_6 this _asset _metrics _scale _wrap _tint _initial)
  this)



