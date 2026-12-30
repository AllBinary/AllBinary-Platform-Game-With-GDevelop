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
  "../../../../../allbinary_java.rkt"
  "./GDBehavior.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GDBehavior.rkt"))

(define PathFindingBehavior%
  (class GDBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.behavior.PathFindingBehavior")
    (define/override (jm_process_3 _gameLayerList _index _graphics)
    (let ([_gameLayer JR.null][_gdObject JR.null])
      (let/ec jreturn
        (set! _gameLayer (JR.send _gameLayerList jm_get_1 _index))
        (set! _gdObject (JR.get-field f_gdObject _gameLayer))
        (when (JR.null? _gdObject)
            (begin
            (jreturn #f)))
        (jreturn #f))))
    (define/public (jm_setTarget_4 _sourceGameLayer _targetGameLayer _x _y)
    (let ([_pathFindingLayerInterface JR.null])
      (let/ec jreturn
        (JR.send _targetGameLayer jm_setAllBinaryGameLayerManager_1 (JR.get-field f_allBinaryGameLayerManagerP _sourceGameLayer))
        (set! _pathFindingLayerInterface _sourceGameLayer)
        (JR.send _pathFindingLayerInterface jm_setTarget_1 _targetGameLayer))))))
(define (PathFindingBehavior.jclassValue) PathFindingBehavior%)
(JR.registerType "PathFindingBehavior" PathFindingBehavior%)

(JR.registerClass! PathFindingBehavior% GDBehavior% #f)

(define PathFindingBehavior.jcell_instance 'jnone)
(define (PathFindingBehavior.jstatic_instance)
  (JR.clinitChain GDBehavior%)
  (when (eq? PathFindingBehavior.jcell_instance 'jnone) (set! PathFindingBehavior.jcell_instance (PathFindingBehavior.jnew_0)))
  PathFindingBehavior.jcell_instance)
(define (PathFindingBehavior.jsetstatic_instance value)
  (JR.clinitChain GDBehavior%) (set! PathFindingBehavior.jcell_instance value))

(define (PathFindingBehavior.jinit_0 this)
  (GDBehavior.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (PathFindingBehavior.jnew_0)
  (JR.clinitChain GDBehavior%)
  (define this (new PathFindingBehavior% [jclass "PathFindingBehavior"]))
  (PathFindingBehavior.jinit_0 this)
  this)

(define (PathFindingBehavior.jm_getInstance_0)
  (JR.clinitChain GDBehavior%)
    (let ()
      (let/ec jreturn
        (jreturn (PathFindingBehavior.jstatic_instance)))))



