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

(define CallCountGDNodeStats%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layout.CallCountGDNodeStats")
    (field [f_logUtil JR.null])
    (field [f_TOTAL_CALLS JR.null])
    (field [f_SIZE 0])
    (field [f_totalCalls JR.null])
    (define/public (jm_reset_0)
    (let ([_index JR.null][_index2 JR.null])
      (let/ec jreturn
        (begin
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 (JR.get-field f_SIZE this))
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index 15000)
                    (let/ec jcontinue
                (vector-set! (vector-ref (JR.get-field f_totalCalls this) _index2) _index 0))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))))
    (define/public (jm_push_2 _index _name)
    (let ()
      (let/ec jreturn
        (JR.update! (vector-ref (vector-ref (JR.get-field f_totalCalls this) _index) _name) jold (JR.i32 (+ jold 1))))))
    (define/public (jm_log_1 _stringBuilder)
    (let ([_commonStrings JR.null][_commonSeps JR.null][_index2 JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (JR.send _stringBuilder jm_delete_2 0 (JR.valueCall _stringBuilder 'jm_length_0))
        (JR.send _stringBuilder jm_append_1 (JR.get-field f_TOTAL_CALLS this))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_SIZE this))
                (let/ec jcontinue
            (begin
                (set! _index2 0)
                (let/ec jbreak (let jloop () (when (< _index2 15000)
                    (let/ec jcontinue
                (when (> (vector-ref (vector-ref (JR.get-field f_totalCalls this) _index) _index2) 20)
                    (begin
                    (JR.send _stringBuilder jm_appendint_1 _index)
                    (JR.send _stringBuilder jm_append_1 (JR.get-field f_COLON _commonSeps))
                    (JR.send _stringBuilder jm_appendint_1 _index2)
                    (JR.send _stringBuilder jm_append_1 (JR.get-field f_COLON _commonSeps))
                    (JR.send _stringBuilder jm_appendlong_1 (vector-ref (vector-ref (JR.get-field f_totalCalls this) _index) _index2)))))
                    (set! _index2 (JR.i32 (+ _index2 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _stringBuilder jm_append_1 (JR.get-field f_NEW_LINE _commonSeps))
        (when (> (JR.valueCall _stringBuilder 'jm_length_0) (JR.i32 (+ (string-length (JR.get-field f_TOTAL_CALLS this)) 1)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuilder jm_toString_0) this (JR.get-field f_PROCESS _commonStrings)))))))))
(define (CallCountGDNodeStats.jclassValue) CallCountGDNodeStats%)
(JR.registerType "CallCountGDNodeStats" CallCountGDNodeStats%)

(define (CallCountGDNodeStats.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_TOTAL_CALLS this "total calls: ")
    (set-field! f_SIZE this 16)
    (set-field! f_totalCalls this (JR.newTypedArray #\J 0 (JR.get-field f_SIZE this) 15000))
  (void))
(define (CallCountGDNodeStats.jnew_0)
  (define this (new CallCountGDNodeStats% [jclass "CallCountGDNodeStats"]))
  (CallCountGDNodeStats.jinit_0 this)
  this)



