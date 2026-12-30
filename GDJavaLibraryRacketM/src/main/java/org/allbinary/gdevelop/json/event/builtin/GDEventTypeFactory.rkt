#lang racket/base
;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.json.event.builtin

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define GDEventTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory")
    (field [f_COMMENT JR.null])
    (field [f_FOR_EACH JR.null])
    (field [f_FOR_EACH_CHILD JR.null])
    (field [f_GROUP JR.null])
    (field [f_LINK JR.null])
    (field [f_REPEAT JR.null])
    (field [f_STANDARD JR.null])
    (field [f_WHILE JR.null])
    (define/public (jm_get_1 _type)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.compareTo _type (JR.get-field f_COMMENT this)) 0)
            (begin
            (jreturn (JR.get-field f_COMMENT this)))
            (if (eq? (JR.compareTo _type (JR.get-field f_FOR_EACH this)) 0)
            (begin
            (jreturn (JR.get-field f_FOR_EACH this)))
            (if (or (equal? (JR.get-field f_FOR_EACH_CHILD this) _type) (equal? "BuiltinCommonInstructions::ForEachChildVariable" _type))
            (begin
            (jreturn (JR.get-field f_FOR_EACH_CHILD this)))
            (if (eq? (JR.compareTo _type (JR.get-field f_GROUP this)) 0)
            (begin
            (jreturn (JR.get-field f_GROUP this)))
            (if (eq? (JR.compareTo _type (JR.get-field f_LINK this)) 0)
            (begin
            (jreturn (JR.get-field f_LINK this)))
            (if (eq? (JR.compareTo _type (JR.get-field f_REPEAT this)) 0)
            (begin
            (jreturn (JR.get-field f_REPEAT this)))
            (if (eq? (JR.compareTo _type (JR.get-field f_STANDARD this)) 0)
            (begin
            (jreturn (JR.get-field f_STANDARD this)))
            (when (eq? (JR.compareTo _type (JR.get-field f_WHILE this)) 0)
            (begin
            (jreturn (JR.get-field f_WHILE this)))))))))))
        (jreturn (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0))))))))
(define (GDEventTypeFactory.jclassValue) GDEventTypeFactory%)
(JR.registerType "GDEventTypeFactory" GDEventTypeFactory%)

(define GDEventTypeFactory.jcell_instance 'jnone)
(define (GDEventTypeFactory.jstatic_instance)
  (when (eq? GDEventTypeFactory.jcell_instance 'jnone) (set! GDEventTypeFactory.jcell_instance (GDEventTypeFactory.jnew_0)))
  GDEventTypeFactory.jcell_instance)
(define (GDEventTypeFactory.jsetstatic_instance value) (set! GDEventTypeFactory.jcell_instance value))

(define (GDEventTypeFactory.jinit_0 this)
    (set-field! f_COMMENT this "BuiltinCommonInstructions::Comment")
    (set-field! f_FOR_EACH this "BuiltinCommonInstructions::ForEach")
    (set-field! f_FOR_EACH_CHILD this "BuiltinCommonInstructions::ForEachChild")
    (set-field! f_GROUP this "BuiltinCommonInstructions::Group")
    (set-field! f_LINK this "BuiltinCommonInstructions::Link")
    (set-field! f_REPEAT this "BuiltinCommonInstructions::Repeat")
    (set-field! f_STANDARD this "BuiltinCommonInstructions::Standard")
    (set-field! f_WHILE this "BuiltinCommonInstructions::While")
  (void))
(define (GDEventTypeFactory.jnew_0)
  (define this (new GDEventTypeFactory% [jclass "GDEventTypeFactory"]))
  (GDEventTypeFactory.jinit_0 this)
  this)

(define (GDEventTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDEventTypeFactory.jstatic_instance)))))



