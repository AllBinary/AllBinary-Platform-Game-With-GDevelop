#lang racket/base
;; 
;; To change this template, choose Tools | Templates 
;; and open the template in the editor.  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/layer/LayerInterfaceFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/NullRotationAnimationFactory.rkt" (NullRotationAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layer/special/GDConditionWithGroupActions.rkt" (GDConditionWithGroupActions.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDObject.rkt" (GDObject.jnew_4)])
(lazy-require ["../../../../org/allbinary/graphics/RectangleFactory.rkt" (RectangleFactory.jstatic_SINGLETON RectangleFactory.jstatic_ARRAY_OF_ARRAYS)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./GDGameLayerFactory.rkt" (GDGameLayerFactory.jnew_10)])
(lazy-require ["./GDRotationBehaviorFactory.rkt" (GDRotationBehaviorFactory.jm_getInstance_0)])
(lazy-require ["./AllBinaryGameLayerManager.rkt" (AllBinaryGameLayerManager.jstatic_ID)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/layer/LayerInterfaceFactoryInterface.rkt"))

(define GDFlagLayerInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDFlagLayerInterfaceFactory")
    (field [f_logUtil JR.null])
    (field [f_index 0])
    (define/public (jm_getNextInstance_4 _hashtable _x _y _z)
    (let ([_gameLayerList JR.null][_gameLayerDestroyedList JR.null][_behaviorList JR.null][_groupInterface JR.null][_animationInterfaceFactoryInterfaceArray JR.null][_proceduralAnimationInterfaceFactoryInterfaceArray JR.null][_layerInfo JR.null][_rectangleArrayOfArrays JR.null][_gameLayerFactory JR.null][_gdObject JR.null][_layer JR.null])
      (let/ec jreturn
        (set! _gameLayerList (BasicArrayListD.jnew_0))
        (set! _gameLayerDestroyedList (BasicArrayListD.jnew_0))
        (set! _behaviorList (BasicArrayListD.jnew_0))
        (set! _groupInterface (vector))
        (set! _animationInterfaceFactoryInterfaceArray (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)))
        (set! _proceduralAnimationInterfaceFactoryInterfaceArray (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)))
        (set! _layerInfo (RectangleFactory.jstatic_SINGLETON))
        (set! _rectangleArrayOfArrays (RectangleFactory.jstatic_ARRAY_OF_ARRAYS))
        (set! _gameLayerFactory (GDGameLayerFactory.jnew_10 _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays (GDRotationBehaviorFactory.jm_getInstance_0) #f))
        (set! _gdObject (GDObject.jnew_4 0 0 (GDFlagLayerInterfaceFactory.jstatic_NAME) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (JR.send _gdObject jm_set_4 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) _x _y _z)
        (set! _layer (JR.send _gameLayerFactory jm_create_6 (JR.i32 (- 1)) (GDFlagLayerInterfaceFactory.jstatic_NAME) _gdObject (JR.f32 0.0) (JR.f32 0.0) (GDConditionWithGroupActions.jnew_0)))
        (JR.send _layer jm_setAllBinaryGameLayerManager_1 (JR.send _hashtable jm_get_1 (AllBinaryGameLayerManager.jstatic_ID)))
        (jreturn _layer))))))
(define (GDFlagLayerInterfaceFactory.jclassValue) GDFlagLayerInterfaceFactory%)
(JR.registerType "GDFlagLayerInterfaceFactory" GDFlagLayerInterfaceFactory%)

(define GDFlagLayerInterfaceFactory.jcell_instance 'jnone)
(define (GDFlagLayerInterfaceFactory.jstatic_instance)
  (when (eq? GDFlagLayerInterfaceFactory.jcell_instance 'jnone) (set! GDFlagLayerInterfaceFactory.jcell_instance (GDFlagLayerInterfaceFactory.jnew_0)))
  GDFlagLayerInterfaceFactory.jcell_instance)
(define (GDFlagLayerInterfaceFactory.jsetstatic_instance value) (set! GDFlagLayerInterfaceFactory.jcell_instance value))

(define GDFlagLayerInterfaceFactory.jcell_NAME 'jnone)
(define (GDFlagLayerInterfaceFactory.jstatic_NAME)
  (when (eq? GDFlagLayerInterfaceFactory.jcell_NAME 'jnone) (set! GDFlagLayerInterfaceFactory.jcell_NAME "GDFlagLayerInterfaceFactory"))
  GDFlagLayerInterfaceFactory.jcell_NAME)
(define (GDFlagLayerInterfaceFactory.jsetstatic_NAME value) (set! GDFlagLayerInterfaceFactory.jcell_NAME value))

(define (GDFlagLayerInterfaceFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_index this 0)
    (let ()
      (let/ec jreturn (void))))
(define (GDFlagLayerInterfaceFactory.jnew_0)
  (define this (new GDFlagLayerInterfaceFactory% [jclass "GDFlagLayerInterfaceFactory"]))
  (GDFlagLayerInterfaceFactory.jinit_0 this)
  this)

(define (GDFlagLayerInterfaceFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDFlagLayerInterfaceFactory.jstatic_instance)))))



