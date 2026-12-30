#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/gdevelop/json/resource/GDResourceFactory.rkt" (GDResourceFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/json/JSONObject.rkt" (JSONObject.jstatic_NULL_JSONOBJECT)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDResourcesManager%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDResourcesManager")
    (field [f_logUtil JR.null])
    (field [f_RESOURCES JR.null])
    (field [f_resourceList JR.null])))
(define (GDResourcesManager.jclassValue) GDResourcesManager%)
(JR.registerType "GDResourcesManager" GDResourcesManager%)

(define GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER 'jnone)
(define (GDResourcesManager.jstatic_NULL_GDRESOURCEMANAGER)
  (when (eq? GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER 'jnone) (set! GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER (GDResourcesManager.jnew_1 (JSONObject.jstatic_NULL_JSONOBJECT))))
  GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER)
(define (GDResourcesManager.jsetstatic_NULL_GDRESOURCEMANAGER value) (set! GDResourcesManager.jcell_NULL_GDRESOURCEMANAGER value))

(define (GDResourcesManager.jinit_1 this _jsonObject)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_RESOURCES this "GDResources: ")
    (set-field! f_resourceList this (BasicArrayListD.jnew_0))
    (let ([_commonStrings JR.null][_gdProjectStrings JR.null][_resourceFactory JR.null][_conditionJSONArray JR.null][_size JR.null][_nextJSONObject JR.null][_index JR.null])
      (let/ec jreturn
        (if (eq? _jsonObject (JSONObject.jstatic_NULL_JSONOBJECT))
            (begin
            (void))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
            (set! _resourceFactory (GDResourceFactory.jm_getInstance_0))
            (set! _conditionJSONArray (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_RESOURCES _gdProjectStrings)))
            (set! _size (JR.valueCall _conditionJSONArray 'jm_length_0))
            (set! _nextJSONObject JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _nextJSONObject (JR.send _conditionJSONArray jm_getJSONObject_1 _index))
                (JR.send (JR.get-field f_resourceList this) jm_add_1 (JR.send _resourceFactory jm_create_1 _nextJSONObject)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.get-field f_RESOURCES this) (JR.str (JR.send (JR.get-field f_resourceList this) jm_size_0))) this (JR.get-field f_CONSTRUCTOR _commonStrings)))))))
(define (GDResourcesManager.jnew_1 _jsonObject)
  (define this (new GDResourcesManager% [jclass "GDResourcesManager"]))
  (GDResourcesManager.jinit_1 this _jsonObject)
  this)



