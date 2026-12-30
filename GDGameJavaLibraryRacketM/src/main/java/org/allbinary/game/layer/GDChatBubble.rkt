#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_LEFT Graphics.jstatic_TOP)])
(lazy-require ["./GDRichText.rkt" (GDRichText.jnew_0 GDRichText.jm_rgb_1)])
(provide (all-defined-out))

; Screen-space speech bubble with a multiline label and optional name tag. 
(define GDChatBubble%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDChatBubble")
    (field [f_background 0])
    (field [f_tag 0])
    (field [f_message JR.null])
    (field [f_title JR.null])
    (field [f_lines JR.null])
    (field [f_x 0])
    (field [f_y 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_style JR.null])
    (field [f_nameStyle JR.null])
    (field [f_nameLayers JR.null])
    (field [f_pixels JR.null])
    (field [f_heading JR.null])
    (define/public (jm_update_4 _x _y _message _title)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_x this _x)
        (JR.set-field! f_y this _y)
        (JR.set-field! f_title this _title)
        (when (not (equal? (JR.get-field f_message this) _message))
            (begin
            (JR.set-field! f_message this _message)
            (JR.set-field! f_lines this (JR.split _message "\n" (JR.i32 (- 1)))))))))
    (define/public (jm_nameLayer_1 _layer)
    (let ()
      (let/ec jreturn
        (when (or (= (JR.length (JR.get-field f_nameLayers this)) 0) (not (eq? (vector-ref (JR.get-field f_nameLayers this) 0) _layer)))
            (begin
            (JR.set-field! f_nameLayers this (vector _layer)))))))
    (define/public (jm_paint_2 _graphics _layer)
    (let ([_w JR.null][_h JR.null][_px JR.null][_py JR.null][_radius JR.null][_inset JR.null][_start JR.null][_end JR.null][_col JR.null][_row JR.null][_labelWidth JR.null][_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_size (JR.get-field f_style this) (if (> (JR.length (JR.get-field f_lines this)) 4) 16 20))
        (JR.set-field! f_color (JR.get-field f_style this) 0)
        (set! _w (max 100 (JR.i32 (+ (JR.get-field f_width (JR.get-field f_gdObject _layer)) 48))))
        (set! _h (max 60 (JR.i32 (+ (JR.get-field f_height (JR.get-field f_gdObject _layer)) 36))))
        (set! _px (JR.i32 (- (JR.get-field f_x this) 32)))
        (set! _py (JR.i32 (- (JR.i32 (- (JR.get-field f_y this) 24)) _h)))
        (when (or (not (= _w (JR.get-field f_width this))) (not (= _h (JR.get-field f_height this))))
            (begin
            (JR.set-field! f_width this _w)
            (JR.set-field! f_height this _h)
            (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* _w (JR.i32 (+ _h 24))))))
            (begin
                (set! _row 0)
                (let/ec jbreak (let jloop () (when (< _row (JR.i32 (+ _h 24)))
                    (let/ec jcontinue
                (set! _radius (max 0 (JR.i32 (- 10 (min _row (JR.i32 (- (JR.i32 (- _h 1)) _row)))))))
                (set! _inset (if (< _row _h) (JR.i32 (- 10 (JR.castIntegral 'INT (sqrt (JR.i32 (- 100 (JR.i32 (* _radius _radius)))))))) 0))
                (set! _start (if (< _row _h) _inset 32))
                (set! _end (if (< _row _h) (JR.i32 (- _w _inset)) (JR.i32 (- (JR.i32 (+ (JR.i32 (+ 32 _h)) 24)) _row))))
                (begin
                    (set! _col _start)
                    (let/ec jbreak (let jloop () (when (< _col _end)
                        (let/ec jcontinue
                    (vector-set! (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _row _w)) _col)) (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_background this))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 _w _px _py _w (JR.i32 (+ _h 24)) #t)
        (when (not (= (string-length (JR.get-field f_title this)) 0))
            (begin
            (set! _labelWidth (JR.i32 (+ 15 (JR.i32 (* (string-length (JR.get-field f_title this)) 10)))))
            (when (not (= (JR.length (JR.get-field f_heading this)) (JR.i32 (* _labelWidth 24))))
                (begin
                (JR.set-field! f_heading this (JR.newTypedArray #\I 0 (JR.i32 (* _labelWidth 24))))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_heading this)))
                        (let/ec jcontinue
                    (vector-set! (JR.get-field f_heading this) _i (bitwise-ior (JR.i32 #xff000000) (JR.get-field f_tag this))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_heading this) 0 _labelWidth (JR.i32 (- _px 3)) (JR.i32 (- _py 15)) _labelWidth 24 #t)
            (when (not (= (JR.length (JR.get-field f_nameLayers this)) 0))
                (begin
                (JR.set-field! f_size (JR.get-field f_nameStyle this) 15)
                (JR.set-field! f_color (JR.get-field f_nameStyle this) #xffffff)
                (JR.send (JR.get-field f_nameStyle this) jm_paint_4 _graphics (vector-ref (JR.get-field f_nameLayers this) 0) (JR.i32 (+ _px 4)) (JR.i32 (- _py 12)))))))
        (when (not (JR.send (JR.get-field f_style this) jm_paint_4 _graphics _layer (JR.i32 (+ _px 24)) (JR.i32 (+ _py 18))))
            (begin
            (JR.send this jm_fallback_1 _graphics))))))
    (define/public (jm_fallback_1 _graphics)
    (let ([_font JR.null][_row JR.null][_longest JR.null][_line JR.null][_left JR.null][_top JR.null][_previous JR.null][_index JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (set! _row (JR.send _font jm_getHeight_0))
        (set! _longest (JR.send _font jm_stringWidth_1 (JR.get-field f_title this)))
        (let/ec jbreak (JR.forEach (JR.get-field f_lines this) (lambda (_line)
                (let/ec jcontinue
            (set! _longest (max _longest (JR.send _font jm_stringWidth_1 _line)))))))
        (set! _left (JR.i32 (- (JR.get-field f_x this) 32)))
        (set! _top (JR.i32 (- (JR.i32 (- (JR.get-field f_y this) 24)) (JR.get-field f_height this))))
        (set! _previous (JR.send _graphics jm_getColor_0))
        (JR.send _graphics jm_setColor_1 (JR.get-field f_background this))
        (JR.send _graphics jm_fillRoundRect_6 _left _top (JR.i32 (+ _longest 48)) (JR.i32 (+ (JR.i32 (* _row (JR.length (JR.get-field f_lines this)))) 36)) 20 20)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index 25)
                (let/ec jcontinue
            (JR.send _graphics jm_drawLine_4 (JR.get-field f_x this) (JR.i32 (- (JR.get-field f_y this) _index)) (JR.i32 (+ (JR.get-field f_x this) _index)) (JR.i32 (- (JR.get-field f_y this) _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _graphics jm_setColor_1 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length (JR.get-field f_lines this)))
                (let/ec jcontinue
            (JR.send _graphics jm_drawString_4 (vector-ref (JR.get-field f_lines this) _index) (JR.i32 (+ _left 24)) (JR.i32 (+ (JR.i32 (+ _top 18)) (JR.i32 (* _index _row)))) (bitwise-ior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (not (= (string-length (JR.get-field f_title this)) 0))
            (begin
            (JR.send _graphics jm_setColor_1 (JR.get-field f_tag this))
            (JR.send _graphics jm_fillRoundRect_6 (JR.i32 (- _left 3)) (JR.i32 (- _top (JR.idiv _row 2))) (JR.i32 (+ (JR.send _font jm_stringWidth_1 (JR.get-field f_title this)) 16)) (JR.i32 (+ _row 6)) 10 10)
            (JR.send _graphics jm_setColor_1 #xffffff)
            (JR.send _graphics jm_drawString_4 (JR.get-field f_title this) (JR.i32 (+ _left 4)) (JR.i32 (+ (JR.i32 (- _top (JR.idiv _row 2))) 3)) (bitwise-ior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP)))))
        (JR.send _graphics jm_setColor_1 _previous))))))
(define (GDChatBubble.jclassValue) GDChatBubble%)
(JR.registerType "GDChatBubble" GDChatBubble%)

(define GDChatBubble.jcell_NONE 'jnone)
(define (GDChatBubble.jstatic_NONE)
  (when (eq? GDChatBubble.jcell_NONE 'jnone) (set! GDChatBubble.jcell_NONE (GDChatBubble.jnew_2 "255;255;255" "")))
  GDChatBubble.jcell_NONE)
(define (GDChatBubble.jsetstatic_NONE value) (set! GDChatBubble.jcell_NONE value))

(define (GDChatBubble.jinit_2 this _background _tag)
    
    
    (set-field! f_message this "")
    (set-field! f_title this "")
    (set-field! f_lines this (JR.newArray JR.null 0))
    
    
    
    
    (set-field! f_style this (GDRichText.jnew_0))
    (set-field! f_nameStyle this (GDRichText.jnew_0))
    (set-field! f_nameLayers this (JR.newArray JR.null 0))
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    (set-field! f_heading this (JR.newTypedArray #\I 0 0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_background this (GDRichText.jm_rgb_1 _background))
        (JR.set-field! f_tag this (if (= (string-length _tag) 0) (JR.get-field f_background this) (GDRichText.jm_rgb_1 _tag))))))
(define (GDChatBubble.jnew_2 _background _tag)
  (define this (new GDChatBubble% [jclass "GDChatBubble"]))
  (GDChatBubble.jinit_2 this _background _tag)
  this)



