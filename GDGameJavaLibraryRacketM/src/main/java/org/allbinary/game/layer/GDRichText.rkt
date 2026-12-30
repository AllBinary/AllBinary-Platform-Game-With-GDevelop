#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Integer.rkt")
(provide (all-defined-out))

; Text properties used by BBText and label-effect events. 
(define GDRichText%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRichText")
    (field [f_markup #f])
    (field [f_family JR.null])
    (field [f_align JR.null])
    (field [f_size 0])
    (field [f_fontScale 0.0])
    (field [f_fontPixels 0.0])
    (field [f_naturalWrap 0.0])
    (field [f_wrap 0])
    (field [f_color 0])
    (field [f_outline 0])
    (field [f_outlineWidth 0])
    (field [f_shadow #f])
    (field [f_shadowColor 0])
    (field [f_distance 0])
    (field [f_direction 0.0])
    (field [f_drawnLines 0])
    (field [f_drawnStyles 0])
    (define/public (jm_refreshDimensions_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_size this (max 1 (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_fontPixels this) (JR.get-field f_fontScale this))))))
        (JR.set-field! f_wrap this (max 0 (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_naturalWrap this) (JR.get-field f_fontScale this)))))))))
    (define/public (jm_configure_5 _font _alignment _fontSize _color _width)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_markup this #t)
        (JR.set-field! f_family this _font)
        (JR.set-field! f_align this _alignment)
        (JR.set-field! f_size this _fontSize)
        (JR.set-field! f_fontPixels this (JR.toDouble _fontSize))
        (JR.set-field! f_naturalWrap this (JR.toDouble _width))
        (JR.set-field! f_color this _color)
        (JR.set-field! f_wrap this _width))))
    (define/public (jm_configureOutlined_6 _alignment _fontSize _color _width _strokeColor _strokeWidth)
    (let ()
      (let/ec jreturn
        (JR.send this jm_configure_5 (JR.get-field f_family this) _alignment _fontSize _color _width)
        (JR.set-field! f_markup this #f)
        (JR.set-field! f_outline this (GDRichText.jm_rgb_1 _strokeColor))
        (JR.set-field! f_outlineWidth this _strokeWidth))))
    (define/public (jm_paint_4 _graphics _layer _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (GDRichText.jstatic_renderer) jm_paint_5 this _graphics _layer _x _y)))))))
(define (GDRichText.jclassValue) GDRichText%)
(JR.registerType "GDRichText" GDRichText%)

(define GDRichText.jcell_NONE 'jnone)
(define (GDRichText.jstatic_NONE)
  (when (eq? GDRichText.jcell_NONE 'jnone) (set! GDRichText.jcell_NONE (GDRichText.jnew_0)))
  GDRichText.jcell_NONE)
(define (GDRichText.jsetstatic_NONE value) (set! GDRichText.jcell_NONE value))

(define GDRichText.jcell_renderer 'jnone)
(define (GDRichText.jstatic_renderer)
  (when (eq? GDRichText.jcell_renderer 'jnone) (set! GDRichText.jcell_renderer (GDRichText_Renderer.jnew_0)))
  GDRichText.jcell_renderer)
(define (GDRichText.jsetstatic_renderer value) (set! GDRichText.jcell_renderer value))

(define (GDRichText.jinit_0 this)
    
    (set-field! f_family this "Arial")
    (set-field! f_align this "left")
    (set-field! f_size this 24)
    (set-field! f_fontScale this 1.0)
    (set-field! f_fontPixels this 24.0)
    
    
    (set-field! f_color this #xffffff)
    
    
    
    
    
    
    
    
  (void))
(define (GDRichText.jnew_0)
  (define this (new GDRichText% [jclass "GDRichText"]))
  (GDRichText.jinit_0 this)
  this)

(define (GDRichText.jm_install_1 _renderer)
    (let ()
      (let/ec jreturn
        (set! GDRichText.jcell_renderer _renderer))))

(define (GDRichText.jm_rgb_1 _value)
    (let ([_first JR.null][_last JR.null])
      (let/ec jreturn
        (when (JR.startsWith _value "#")
            (begin
            (jreturn (Integer.jm_parseInt_2 (JR.substring _value 1) 16))))
        (set! _first (JR.indexOf _value (char->integer #\;)))
        (set! _last (JR.lastIndexOf _value (char->integer #\;)))
        (when (or (<= _first 0) (= _first _last))
            (begin
            (raise (JR.newException "IllegalArgumentException" _value))))
        (jreturn (JR.bitor (JR.bitor (JR.i32 (arithmetic-shift (Integer.jm_parseInt_1 (JR.substring _value 0 _first)) (bitwise-and 16 31))) (JR.i32 (arithmetic-shift (Integer.jm_parseInt_1 (JR.substring _value (JR.i32 (+ _first 1)) _last)) (bitwise-and 8 31)))) (Integer.jm_parseInt_1 (JR.substring _value (JR.i32 (+ _last 1)))))))))

(define GDRichText_Renderer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRichText_Renderer")
    (define/public (jm_paint_5 _style _graphics _layer _x _y)
    (let ()
      (let/ec jreturn
            (jreturn #f))))))
(define (GDRichText_Renderer.jclassValue) GDRichText_Renderer%)
(JR.registerType "GDRichText_Renderer" GDRichText_Renderer%)

(define (GDRichText_Renderer.jinit_0 this)
  (void))
(define (GDRichText_Renderer.jnew_0)
  (define this (new GDRichText_Renderer% [jclass "GDRichText_Renderer"]))
  (GDRichText_Renderer.jinit_0 this)
  this)




