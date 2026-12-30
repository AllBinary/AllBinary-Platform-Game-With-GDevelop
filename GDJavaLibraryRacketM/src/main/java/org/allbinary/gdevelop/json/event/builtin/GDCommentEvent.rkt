#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt")
(lazy-require ["../../../../../../org/allbinary/gdevelop/json/GDProjectStrings.rkt" (GDProjectStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/gdevelop/json/event/GDEvent.rkt"))

(define GDCommentEvent%
  (class GDEvent%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent")
    (field [f_r 0])
    (field [f_g 0])
    (field [f_b 0])
    (field [f_textR 0])
    (field [f_textG 0])
    (field [f_textB 0])
    (field [f_comment1 JR.null])
    (field [f_comment2 JR.null])))
(define (GDCommentEvent.jclassValue) GDCommentEvent%)
(JR.registerType "GDCommentEvent" GDCommentEvent%)

(JR.registerClass! GDCommentEvent% GDEvent% #f)

(define (GDCommentEvent.jinit_2 this _type _jsonObject)
  (GDEvent.jinit_2 this _type _jsonObject)
    
    
    
    
    
    
    
    
    (let ([_gdProjectStrings JR.null][_colorJSONObject JR.null])
      (let/ec jreturn
        (void)
        (set! _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (set! _colorJSONObject (JR.send _jsonObject jm_getJSONObject_1 (JR.get-field f_COLOR _gdProjectStrings)))
        (JR.set-field! f_r this (JR.send _colorJSONObject jm_getInt_1 (JR.get-field f_R _gdProjectStrings)))
        (JR.set-field! f_g this (JR.send _colorJSONObject jm_getInt_1 (JR.get-field f_G _gdProjectStrings)))
        (JR.set-field! f_b this (JR.send _colorJSONObject jm_getInt_1 (JR.get-field f_B _gdProjectStrings)))
        (JR.set-field! f_textR this (JR.send _colorJSONObject jm_getInt_1 (JR.get-field f_TEXT_R _gdProjectStrings)))
        (JR.set-field! f_textG this (JR.send _colorJSONObject jm_getInt_1 (JR.get-field f_TEXT_G _gdProjectStrings)))
        (JR.set-field! f_textB this (JR.send _colorJSONObject jm_getInt_1 (JR.get-field f_TEXT_B _gdProjectStrings)))
        (JR.set-field! f_comment1 this (JR.send _jsonObject jm_getString_1 (JR.get-field f_COMMENT _gdProjectStrings)))
        (if (JR.send _jsonObject jm_has_1 (JR.get-field f_COMMENT2 _gdProjectStrings))
            (begin
            (JR.set-field! f_comment2 this (JR.send _jsonObject jm_getString_1 (JR.get-field f_COMMENT2 _gdProjectStrings))))
            (begin
            (JR.set-field! f_comment2 this (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0))))))))
(define (GDCommentEvent.jnew_2 _type _jsonObject)
  (JR.clinitChain GDEvent%)
  (define this (new GDCommentEvent% [jclass "GDCommentEvent"]))
  (GDCommentEvent.jinit_2 this _type _jsonObject)
  this)



