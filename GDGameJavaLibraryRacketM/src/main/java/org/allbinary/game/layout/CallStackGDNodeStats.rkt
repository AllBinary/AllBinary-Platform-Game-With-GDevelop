#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define CallStackGDNodeStats%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.CallStackGDNodeStats")
    (field [f_logUtil JR.null])
    (field [f_SIZE 0])
    (field [f_callStack JR.null])
    (field [f_total 0])
    (define/public (jm_reset_0)
    (let ([_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 (JR.get-field f_SIZE this))
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_total this))
                    (let/ec jcontinue
                (vector-set! (vector-ref (JR.get-field f_callStack this) _index2) _index 0))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (JR.set-field! f_total this 0))))
    (define/public (jm_push_2 _index _name)
    (let ()
      (let/ec jreturn
        (vector-set! (vector-ref (JR.get-field f_callStack this) _index) (JR.update-post! (JR.get-field f_total this) jold (JR.i32 (+ jold 1))) _name))))
    (define/public (jm_log_2 _stringBuilder _anyType)
    (let ([_commonStrings JR.null][_commonSeps JR.null][_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (JR.send _stringBuilder jm_delete_2 0 (JR.valueCall _stringBuilder 'jm_length_0))
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 (JR.get-field f_total this))
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_SIZE this))
                    (let/ec jcontinue
                (when (not (eq? (vector-ref (vector-ref (JR.get-field f_callStack this) _index) _index2) 0))
                    (begin
                    (JR.send _stringBuilder jm_appendint_1 _index2)
                    (JR.send _stringBuilder jm_append_1 (JR.get-field f_COLON _commonSeps))
                    (JR.send _stringBuilder jm_appendint_1 _index)
                    (JR.send _stringBuilder jm_append_1 (JR.get-field f_COLON _commonSeps))
                    (JR.send _stringBuilder jm_appendint_1 (vector-ref (vector-ref (JR.get-field f_callStack this) _index) _index2))
                    (JR.send _stringBuilder jm_append_1 (JR.get-field f_SEMICOLON _commonSeps))
                    (when (> (JR.valueCall _stringBuilder 'jm_length_0) 256)
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuilder jm_toString_0) _anyType (JR.get-field f_PROCESS _commonStrings))
                        (JR.send _stringBuilder jm_delete_2 0 (JR.valueCall _stringBuilder 'jm_length_0)))))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop)))))
        (when (> (JR.valueCall _stringBuilder 'jm_length_0) 0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuilder jm_toString_0) _anyType (JR.get-field f_PROCESS _commonStrings)))))))))
(define (CallStackGDNodeStats.jclassValue) CallStackGDNodeStats%)
(JR.registerType "CallStackGDNodeStats" CallStackGDNodeStats%)

(define (CallStackGDNodeStats.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_SIZE this 16)
    (set-field! f_callStack this (JR.newTypedArray #\I 0 (JR.get-field f_SIZE this) 6000))
    (set-field! f_total this 0)
  (void))
(define (CallStackGDNodeStats.jnew_0)
  (define this (new CallStackGDNodeStats% [jclass "CallStackGDNodeStats"]))
  (CallStackGDNodeStats.jinit_0 this)
  this)



