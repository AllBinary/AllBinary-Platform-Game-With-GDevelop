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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/game/multiplayer/layer/RemoteInfo.rkt" (RemoteInfo.jstatic_REMOTE_INFO)])
(lazy-require ["../../../../org/allbinary/game/physics/velocity/VelocityProperties.rkt" (VelocityProperties.jnew_2)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/view/ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(lazy-require ["./GDGameLayer.rkt" (GDGameLayer.jnew_16)])
(provide (all-defined-out))

(define GDGameLayerFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayerFactory")
    (field [f_logUtil JR.null])
    (field [f_behaviorList JR.null])
    (field [f_groupInterface JR.null])
    (field [f_animationInterfaceFactoryInterfaceArray JR.null])
    (field [f_proceduralAnimationInterfaceFactoryInterfaceArray JR.null])
    (field [f_layerInfo JR.null])
    (field [f_rectangleArrayOfArrays JR.null])
    (field [f_animationBehaviorFactory JR.null])
    (field [f_gameLayerList JR.null])
    (field [f_gameLayerDestroyedList JR.null])
    (field [f_resetAnimationBehavior #f])
    (define/public (jm_create_6 _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior)
    (let ([_animationName JR.null][_rectangle JR.null][_gameLayer JR.null])
      (let/ec jreturn
        (when (not (JR.startsWith _name (JR.get-field f_name _gdObject)))
            (begin
            (set! _animationName (if (> (JR.length (JR.get-field f_animationInterfaceFactoryInterfaceArray this)) 0) (JR.toString (vector-ref (JR.get-field f_animationInterfaceFactoryInterfaceArray this) 0)) "empty"))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 _name) jm_append_1 " GDObject name: ") jm_append_1 (JR.get-field f_name _gdObject)) jm_append_1 " animationInterfaceFactoryInterfaceArray size: ") jm_appendint_1 (JR.length (JR.get-field f_animationInterfaceFactoryInterfaceArray this))) jm_append_1 " animationInterfaceFactoryInterfaceArray[0]: ") jm_append_1 _animationName) jm_toString_0) this "create" (JR.newException "Exception"))))
        (set! _rectangle (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send (JR.get-field f_layerInfo this) jm_getWidth_0)) _scaleX))) (JR.castIntegral 'INT (JR.f32 (* (JR.f32 (JR.send (JR.get-field f_layerInfo this) jm_getHeight_0)) _scaleY)))))
        (JR.send _gdObject jm_updateScale_2 _scaleX _scaleY)
        (set! _gameLayer (GDGameLayer.jnew_16 (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0) (JR.get-field f_gameLayerList this) (JR.get-field f_gameLayerDestroyedList this) (JR.get-field f_behaviorList this) (VelocityProperties.jnew_2 9600 9600) (RemoteInfo.jstatic_REMOTE_INFO) (JR.get-field f_groupInterface this) _name (JR.get-field f_animationInterfaceFactoryInterfaceArray this) (JR.get-field f_proceduralAnimationInterfaceFactoryInterfaceArray this) _rectangle (JR.get-field f_rectangleArrayOfArrays this) (ViewPosition.jm_getInstanceD_0) _gdObject (JR.send (JR.get-field f_animationBehaviorFactory this) jm_create_0) (JR.get-field f_resetAnimationBehavior this)))
        (jreturn _gameLayer))))))
(define (GDGameLayerFactory.jclassValue) GDGameLayerFactory%)
(JR.registerType "GDGameLayerFactory" GDGameLayerFactory%)

(define (GDGameLayerFactory.jinit_10 this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_groupInterface this _groupInterface)
        (JR.set-field! f_behaviorList this _behaviorList)
        (JR.set-field! f_animationInterfaceFactoryInterfaceArray this _animationInterfaceFactoryInterfaceArray)
        (JR.set-field! f_proceduralAnimationInterfaceFactoryInterfaceArray this _proceduralAnimationInterfaceFactoryInterfaceArray)
        (JR.set-field! f_layerInfo this _layerInfo)
        (JR.set-field! f_rectangleArrayOfArrays this _rectangleArrayOfArrays)
        (JR.set-field! f_animationBehaviorFactory this _animationBehaviorFactory)
        (JR.set-field! f_gameLayerList this _gameLayerList)
        (JR.set-field! f_gameLayerDestroyedList this _gameLayerDestroyedList)
        (JR.set-field! f_resetAnimationBehavior this _resetAnimationBehavior))))
(define (GDGameLayerFactory.jnew_10 _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior)
  (define this (new GDGameLayerFactory% [jclass "GDGameLayerFactory"]))
  (GDGameLayerFactory.jinit_10 this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior)
  this)



