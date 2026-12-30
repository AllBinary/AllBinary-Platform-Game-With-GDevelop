#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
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
;; package org.allbinary.game.layer.special

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define GDConditionWithGroupActions%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.special.GDConditionWithGroupActions")
    (field [f_groupWithActionsList JR.null])
    (field [f_actionForGroupsList JR.null])
    (define/public (jm_append_1 _stringBuilder)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send _stringBuilder jm_append_1 "GDConditionWithGroupActions: ")
        (set! _size (JR.send (JR.get-field f_groupWithActionsList this) jm_size_0))
        (JR.send _stringBuilder jm_appendint_1 _size)
        (JR.send _stringBuilder jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _stringBuilder jm_append_1 (JR.toString (JR.send (JR.get-field f_groupWithActionsList this) jm_get_1 _index))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (GDConditionWithGroupActions.jclassValue) GDConditionWithGroupActions%)
(JR.registerType "GDConditionWithGroupActions" GDConditionWithGroupActions%)

(define GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS 'jnone)
(define (GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
  (when (eq? GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS 'jnone) (set! GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (GDConditionWithGroupActions.jnew_0)))
  GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
(define (GDConditionWithGroupActions.jsetstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS value) (set! GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS value))

(define (GDConditionWithGroupActions.jinit_0 this)
    (set-field! f_groupWithActionsList this (BasicArrayListD.jnew_0))
    (set-field! f_actionForGroupsList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (GDConditionWithGroupActions.jnew_0)
  (define this (new GDConditionWithGroupActions% [jclass "GDConditionWithGroupActions"]))
  (GDConditionWithGroupActions.jinit_0 this)
  this)



