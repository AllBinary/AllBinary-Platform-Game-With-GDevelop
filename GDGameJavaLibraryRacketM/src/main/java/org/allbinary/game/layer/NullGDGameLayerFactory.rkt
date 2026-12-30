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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GDGameLayerFactory.rkt")
(lazy-require ["../../../../org/allbinary/animation/NullRotationAnimationFactory.rkt" (NullRotationAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/game/identification/GroupFactory.rkt" (GroupFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON RectangleFactory.jstatic_ARRAY_OF_ARRAYS)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["./GDRotationBehaviorFactory.rkt" (GDRotationBehaviorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./GDGameLayerFactory.rkt"))

(define NullGDGameLayerFactory%
  (class GDGameLayerFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.NullGDGameLayerFactory")
    (define/public (jm_create_1 _gdObject)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (NullGDGameLayerFactory.jclassValue) NullGDGameLayerFactory%)
(JR.registerType "NullGDGameLayerFactory" NullGDGameLayerFactory%)

(JR.registerClass! NullGDGameLayerFactory% GDGameLayerFactory% #f)

(define NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY 'jnone)
(define (NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY)
  (JR.clinitChain GDGameLayerFactory%)
  (when (eq? NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY 'jnone) (set! NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY (NullGDGameLayerFactory.jnew_0)))
  NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY)
(define (NullGDGameLayerFactory.jsetstatic_NULL_GD_GAME_LAYER_FACTORY value)
  (JR.clinitChain GDGameLayerFactory%) (set! NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY value))

(define (NullGDGameLayerFactory.jinit_0 this)
  (GDGameLayerFactory.jinit_10 this (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0) (JR.get-field f_NULL_GROUP_ARRAY (GroupFactory.jm_getInstance_0)) (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0) (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)) (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)) (RectangleFactory.jstatic_SINGLETON) (RectangleFactory.jstatic_ARRAY_OF_ARRAYS) (GDRotationBehaviorFactory.jm_getInstance_0) #f)
    (let ()
      (let/ec jreturn
        (void))))
(define (NullGDGameLayerFactory.jnew_0)
  (JR.clinitChain GDGameLayerFactory%)
  (define this (new NullGDGameLayerFactory% [jclass "NullGDGameLayerFactory"]))
  (NullGDGameLayerFactory.jinit_0 this)
  this)



