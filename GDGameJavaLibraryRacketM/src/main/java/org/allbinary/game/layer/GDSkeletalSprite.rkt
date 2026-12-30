#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Image.rkt" (Image.jm_createRGBImage_4)])
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jnew_1 GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; A single optional animation binding per live layer. 
(define GDSkeletalSprite%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSkeletalSprite")
    (field [f_fractionalMillis 0.0])
    (field [f_horizontalAnchor 0.0])
    (field [f_verticalAnchor 0.0])
    (define/public (jm_offsetX_1 _width)
    (let ()
      (let/ec jreturn
        (jreturn (JR.round JR.d2i (JR.f32 (* (JR.f32 _width) (JR.get-field f_horizontalAnchor this))))))))
    (define/public (jm_offsetY_1 _height)
    (let ()
      (let/ec jreturn
        (jreturn (JR.round JR.d2i (JR.f32 (* (JR.f32 _height) (JR.get-field f_verticalAnchor this))))))))
    (define/public (jm_scaledMillis_2 _elapsed _speed)
    (let ([_scaled JR.null][_whole JR.null])
      (let/ec jreturn
        (when (or (<= _elapsed 0) (= _speed 0.0))
            (begin
            (jreturn 0)))
        (set! _scaled (+ (JR.get-field f_fractionalMillis this) (JR.i64 (* _elapsed (abs (JR.toDouble _speed))))))
        (set! _whole (JR.castIntegral 'LONG _scaled))
        (JR.set-field! f_fractionalMillis this (- _scaled (JR.toDouble _whole)))
        (jreturn _whole))))
    (define/public (jm_setMixDuration_1 _seconds)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_advance_2 _clip _millis)
    (let ()
      (let/ec jreturn
        (jreturn (JR.newTypedArray #\I 0 0)))))))
(define (GDSkeletalSprite.jclassValue) GDSkeletalSprite%)
(JR.registerType "GDSkeletalSprite" GDSkeletalSprite%)

(define GDSkeletalSprite.jcell_EMPTY 'jnone)
(define (GDSkeletalSprite.jstatic_EMPTY)
  (when (eq? GDSkeletalSprite.jcell_EMPTY 'jnone) (set! GDSkeletalSprite.jcell_EMPTY (GDSkeletalSprite.jnew_0)))
  GDSkeletalSprite.jcell_EMPTY)
(define (GDSkeletalSprite.jsetstatic_EMPTY value) (set! GDSkeletalSprite.jcell_EMPTY value))

(define GDSkeletalSprite.jcell_FACTORIES 'jnone)
(define (GDSkeletalSprite.jstatic_FACTORIES)
  (when (eq? GDSkeletalSprite.jcell_FACTORIES 'jnone) (set! GDSkeletalSprite.jcell_FACTORIES (HashMap.jnew_0)))
  GDSkeletalSprite.jcell_FACTORIES)
(define (GDSkeletalSprite.jsetstatic_FACTORIES value) (set! GDSkeletalSprite.jcell_FACTORIES value))

(define (GDSkeletalSprite.jinit_0 this)
    
    
    
  (void))
(define (GDSkeletalSprite.jnew_0)
  (define this (new GDSkeletalSprite% [jclass "GDSkeletalSprite"]))
  (GDSkeletalSprite.jinit_0 this)
  this)

(define (GDSkeletalSprite.jm_register_2 _key _factory)
    (let ()
      (let/ec jreturn
        (JR.send (GDSkeletalSprite.jstatic_FACTORIES) jm_put_2 _key _factory))))

(define (GDSkeletalSprite.jm_update_3 _layer _key _millis)
    (let ([_factory JR.null][_width JR.null][_height JR.null][_clip JR.null][_pixels JR.null][_first JR.null])
      (let/ec jreturn
        (when (eq? (JR.get-field f_skeleton _layer) (GDSkeletalSprite.jstatic_EMPTY))
            (begin
            (set! _factory (JR.send (GDSkeletalSprite.jstatic_FACTORIES) jm_get_1 _key))
            (when (JR.null? _factory)
                (begin
                (raise (JR.newException "IllegalStateException" (JR.concat "Missing skeletal sprite factory " _key)))))
            (set! _width (JR.get-field f_width (JR.get-field f_gdObject _layer)))
            (set! _height (JR.get-field f_height (JR.get-field f_gdObject _layer)))
            (when (or (<= _width 0) (<= _height 0))
                (begin
                (jreturn (void))))
            (JR.set-field! f_skeleton _layer (JR.send _factory jm_create_2 _width _height))))
        (set! _clip (JR.send (JR.get-field f_gdObject _layer) jm_getAnimationFromIndex_1 (JR.get-field f_animation (JR.get-field f_gdObject _layer))))
        (JR.send (JR.get-field f_skeleton _layer) jm_setMixDuration_1 (JR.get-field f_animationMixingDuration (JR.get-field f_gdObject _layer)))
        (set! _pixels (JR.send (JR.get-field f_skeleton _layer) jm_advance_2 _clip (if (JR.get-field f_animationPaused _layer) 0 (JR.send (JR.get-field f_skeleton _layer) jm_scaledMillis_2 _millis (JR.get-field f_timeScale (JR.get-field f_gdObject _layer))))))
        (when (not (= (JR.length _pixels) 0))
            (begin
            (when (= (JR.length (JR.get-field f_worldImage _layer)) 0)
                (begin
                (set! _first (Image.jm_createRGBImage_4 _pixels (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer)) #t))
                (JR.set-field! f_worldImage _layer (vector (GDWorldImage.jnew_1 _first)))))
            (JR.send (vector-ref (JR.get-field f_worldImage _layer) 0) jm_setFrame_1 _pixels))))))

(define GDSkeletalSprite_Factory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSkeletalSprite_Factory")
    (define/public (jm_create_2 _width _height)
    (let ()
      (let/ec jreturn
            (jreturn (GDSkeletalSprite.jstatic_EMPTY)))))))
(define (GDSkeletalSprite_Factory.jclassValue) GDSkeletalSprite_Factory%)
(JR.registerType "GDSkeletalSprite_Factory" GDSkeletalSprite_Factory%)

(define (GDSkeletalSprite_Factory.jinit_0 this)
  (void))
(define (GDSkeletalSprite_Factory.jnew_0)
  (define this (new GDSkeletalSprite_Factory% [jclass "GDSkeletalSprite_Factory"]))
  (GDSkeletalSprite_Factory.jinit_0 this)
  this)


(define GDSkeletalSprite_Texture%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDSkeletalSprite_Texture")
    (field [f_width 0])
    (field [f_height 0])
    (field [f_pixels JR.null])))
(define (GDSkeletalSprite_Texture.jclassValue) GDSkeletalSprite_Texture%)
(JR.registerType "GDSkeletalSprite_Texture" GDSkeletalSprite_Texture%)

(define (GDSkeletalSprite_Texture.jinit_1 this _asset)
        
        
        
    (let ([_source JR.null])
      (let/ec jreturn
            (set! _source (GDWorldImage.jm_load_1 _asset))
            (JR.set-field! f_width this (JR.send _source jm_getWidth_0))
            (JR.set-field! f_height this (JR.send _source jm_getHeight_0))
            (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
            (JR.send _source jm_getRGB_7 (JR.get-field f_pixels this) 0 (JR.get-field f_width this) 0 0 (JR.get-field f_width this) (JR.get-field f_height this)))))
(define (GDSkeletalSprite_Texture.jnew_1 _asset)
  (define this (new GDSkeletalSprite_Texture% [jclass "GDSkeletalSprite_Texture"]))
  (GDSkeletalSprite_Texture.jinit_1 this _asset)
  this)




