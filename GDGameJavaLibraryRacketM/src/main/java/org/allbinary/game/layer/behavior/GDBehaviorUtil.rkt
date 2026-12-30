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
;; package org.allbinary.game.layer.behavior

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./DraggableBehavior.rkt" (DraggableBehavior.jm_getInstance_0)])
(lazy-require ["./PathFindingBehavior.rkt" (PathFindingBehavior.jm_getInstance_0)])
(provide (all-defined-out))

(define GDBehaviorUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.behavior.GDBehaviorUtil")
    (field [f_PATHFINDING_BEHAVIOR_INDEX 0])
    (field [f_DRAGGABLE_BEHAVIOR_INDEX 0])
    (field [f_PHYSICS2_BEHAVIOR_INDEX 0])
    (field [f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX 0])
    (field [f_SPRITEPROJECTION_BEHAVIOR_INDEX 0])
    (field [f_MAX 0])
    (define/public (jm_getInstance_1 _index)
    (let ()
      (let/ec jreturn
        (if (= _index (JR.get-field f_PATHFINDING_BEHAVIOR_INDEX this))
            (begin
            (jreturn (PathFindingBehavior.jm_getInstance_0)))
            (if (= _index (JR.get-field f_DRAGGABLE_BEHAVIOR_INDEX this))
            (begin
            (jreturn (DraggableBehavior.jm_getInstance_0)))
            (begin
            (raise (JR.newException "RuntimeException"))))))))))
(define (GDBehaviorUtil.jclassValue) GDBehaviorUtil%)
(JR.registerType "GDBehaviorUtil" GDBehaviorUtil%)

(define GDBehaviorUtil.jcell_instance 'jnone)
(define (GDBehaviorUtil.jstatic_instance)
  (when (eq? GDBehaviorUtil.jcell_instance 'jnone) (set! GDBehaviorUtil.jcell_instance (GDBehaviorUtil.jnew_0)))
  GDBehaviorUtil.jcell_instance)
(define (GDBehaviorUtil.jsetstatic_instance value) (set! GDBehaviorUtil.jcell_instance value))

(define (GDBehaviorUtil.jinit_0 this)
    (set-field! f_PATHFINDING_BEHAVIOR_INDEX this 0)
    (set-field! f_DRAGGABLE_BEHAVIOR_INDEX this 1)
    (set-field! f_PHYSICS2_BEHAVIOR_INDEX this 2)
    (set-field! f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX this (JR.i32 (+ (JR.get-field f_PHYSICS2_BEHAVIOR_INDEX this) 1)))
    (set-field! f_SPRITEPROJECTION_BEHAVIOR_INDEX this (JR.i32 (+ (JR.get-field f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX this) 1)))
    (set-field! f_MAX this (JR.i32 (+ (JR.get-field f_SPRITEPROJECTION_BEHAVIOR_INDEX this) 1)))
  (void))
(define (GDBehaviorUtil.jnew_0)
  (define this (new GDBehaviorUtil% [jclass "GDBehaviorUtil"]))
  (GDBehaviorUtil.jinit_0 this)
  this)

(define (GDBehaviorUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDBehaviorUtil.jstatic_instance)))))



