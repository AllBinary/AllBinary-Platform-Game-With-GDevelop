#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./GDResource.rkt" (GDResource.jnew_2)])
(lazy-require ["./GDBitmapFontResource.rkt" (GDBitmapFontResource.jnew_2)])
(lazy-require ["./GDJsonResource.rkt" (GDJsonResource.jnew_2)])
(lazy-require ["./GDVideoResource.rkt" (GDVideoResource.jnew_2)])
(lazy-require ["./GDFontResource.rkt" (GDFontResource.jnew_2)])
(lazy-require ["./GDAudioResource.rkt" (GDAudioResource.jnew_2)])
(lazy-require ["./GDImageResource.rkt" (GDImageResource.jnew_2)])
(provide (all-defined-out))

(define GDResourceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.resource.GDResourceFactory")
    (field [f_logUtil JR.null])
    (field [f_KIND JR.null])
    (field [f_IMAGE JR.null])
    (field [f_AUDIO JR.null])
    (field [f_ATLAS JR.null])
    (field [f_SPINE JR.null])
    (field [f_MODEL_3D JR.null])
    (field [f_FONT JR.null])
    (field [f_VIDEO JR.null])
    (field [f_JSON JR.null])
    (field [f_BITMAP_FONT JR.null])
    (field [f_TILE_MAP JR.null])
    (field [f_TILE_SET JR.null])
    (define/public (jm_get_1 _kind)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (equal? (JR.get-field f_ATLAS this) _kind)
            (begin
            (jreturn (JR.get-field f_ATLAS this))))
        (when (equal? (JR.get-field f_SPINE this) _kind)
            (begin
            (jreturn (JR.get-field f_SPINE this))))
        (when (equal? (JR.get-field f_MODEL_3D this) _kind)
            (begin
            (jreturn (JR.get-field f_MODEL_3D this))))
        (if (eq? (JR.compareTo _kind (JR.get-field f_IMAGE this)) 0)
            (begin
            (jreturn (JR.get-field f_IMAGE this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_AUDIO this)) 0)
            (begin
            (jreturn (JR.get-field f_AUDIO this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_FONT this)) 0)
            (begin
            (jreturn (JR.get-field f_FONT this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_VIDEO this)) 0)
            (begin
            (jreturn (JR.get-field f_VIDEO this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_JSON this)) 0)
            (begin
            (jreturn (JR.get-field f_JSON this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_TILE_MAP this)) 0)
            (begin
            (jreturn (JR.get-field f_TILE_MAP this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_TILE_SET this)) 0)
            (begin
            (jreturn (JR.get-field f_TILE_SET this)))
            (if (eq? (JR.compareTo _kind (JR.get-field f_BITMAP_FONT this)) 0)
            (begin
            (jreturn (JR.get-field f_BITMAP_FONT this)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _kind this (JR.get-field f_CONSTRUCTOR _commonStrings))
            (raise (JR.newException "RuntimeException" _kind))))))))))))))
    (define/public (jm_create_1 _jsonObject)
    (let ([_kind JR.null])
      (let/ec jreturn
        (set! _kind (JR.send this jm_get_1 (JR.send _jsonObject jm_getString_1 (JR.get-field f_KIND this))))
        (when (or (or (eq? _kind (JR.get-field f_ATLAS this)) (eq? _kind (JR.get-field f_SPINE this))) (eq? _kind (JR.get-field f_MODEL_3D this)))
            (begin
            (jreturn (GDResource.jnew_2 _kind _jsonObject))))
        (if (eq? _kind (JR.get-field f_IMAGE this))
            (begin
            (jreturn (GDImageResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_AUDIO this))
            (begin
            (jreturn (GDAudioResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_FONT this))
            (begin
            (jreturn (GDFontResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_VIDEO this))
            (begin
            (jreturn (GDVideoResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_JSON this))
            (begin
            (jreturn (GDJsonResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_TILE_MAP this))
            (begin
            (jreturn (GDJsonResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_TILE_SET this))
            (begin
            (jreturn (GDJsonResource.jnew_2 _kind _jsonObject)))
            (if (eq? _kind (JR.get-field f_BITMAP_FONT this))
            (begin
            (jreturn (GDBitmapFontResource.jnew_2 _kind _jsonObject)))
            (begin
            (raise (JR.newException "RuntimeException" _kind))))))))))))))))
(define (GDResourceFactory.jclassValue) GDResourceFactory%)
(JR.registerType "GDResourceFactory" GDResourceFactory%)

(define GDResourceFactory.jcell_instance 'jnone)
(define (GDResourceFactory.jstatic_instance)
  (when (eq? GDResourceFactory.jcell_instance 'jnone) (set! GDResourceFactory.jcell_instance (GDResourceFactory.jnew_0)))
  GDResourceFactory.jcell_instance)
(define (GDResourceFactory.jsetstatic_instance value) (set! GDResourceFactory.jcell_instance value))

(define (GDResourceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_KIND this "kind")
    (set-field! f_IMAGE this "image")
    (set-field! f_AUDIO this "audio")
    (set-field! f_ATLAS this "atlas")
    (set-field! f_SPINE this "spine")
    (set-field! f_MODEL_3D this "model3D")
    (set-field! f_FONT this "font")
    (set-field! f_VIDEO this "video")
    (set-field! f_JSON this "json")
    (set-field! f_BITMAP_FONT this "bitmapFont")
    (set-field! f_TILE_MAP this "tilemap")
    (set-field! f_TILE_SET this "tileset")
  (void))
(define (GDResourceFactory.jnew_0)
  (define this (new GDResourceFactory% [jclass "GDResourceFactory"]))
  (GDResourceFactory.jinit_0 this)
  this)

(define (GDResourceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDResourceFactory.jstatic_instance)))))



