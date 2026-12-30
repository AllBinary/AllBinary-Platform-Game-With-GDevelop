#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["./GDEditorSettings.rkt" (GDEditorSettings.jnew_1)])
(lazy-require ["./GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define GDIdeLayout%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.GDIdeLayout")
    (field [f_editorSettings JR.null])
    (field [f_objectsGroups JR.null])))
(define (GDIdeLayout.jclassValue) GDIdeLayout%)
(JR.registerType "GDIdeLayout" GDIdeLayout%)

(define (GDIdeLayout.jinit_1 this _jsonObject)
    
    
    (let ([_gdProjectStrings JR.null])
      (let/ec jreturn
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (JR.set-field! f_editorSettings this (GDEditorSettings.jnew_1 (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_EDITOR_SETTINGS _gdProjectStrings))))
        (JR.set-field! f_objectsGroups this (JR.send _jsonObject jm_getJSONArray_1 (JR.get-field f_OBJECT_GROUPS _gdProjectStrings))))))
(define (GDIdeLayout.jnew_1 _jsonObject)
  (define this (new GDIdeLayout% [jclass "GDIdeLayout"]))
  (GDIdeLayout.jinit_1 this _jsonObject)
  this)



