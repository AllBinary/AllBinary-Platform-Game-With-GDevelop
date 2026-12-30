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
;; package org.allbinary.input.motion.button

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BaseTouchInput.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["./TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(lazy-require ["./BasicTouchButtonCellPositionFactory.rkt" (BasicTouchButtonCellPositionFactory.jnew_0)])
(lazy-require ["./CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["./BasicTouchInputFactory.rkt" (BasicTouchInputFactory.jm_getInstance_0)])
(lazy-require ["./FullTouchButton.rkt" (FullTouchButton.jnew_7 FullTouchButton.jm_createButton_6)])
(lazy-require ["./TouchButtonTurnLeftResource.rkt" (TouchButtonTurnLeftResource.jm_getInstance_0)])
(lazy-require ["./TouchButton.rkt" (TouchButton.jm_createButton_6)])
(lazy-require ["./TouchButtonTurnRightResource.rkt" (TouchButtonTurnRightResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonGenericActionResource.rkt" (TouchButtonGenericActionResource.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseTouchInput.rkt"))

(define GDGameWithSensorTouchButtonsBuilder%
  (class BaseTouchInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.GDGameWithSensorTouchButtonsBuilder")
    (field [f_logUtil JR.null])
    (define/override (jm_getList_0)
    (let ([_list JR.null][_touchButtonLocationHelper JR.null][_basicTouchButtonCellPositionFactory JR.null][_commonButtons JR.null][_animationInterface JR.null][_hintAnimationInterface JR.null][_basicTouchInputFactory JR.null][_LEFT JR.null][_LEFT2 JR.null][_LEFT3 JR.null][_LEFT4 JR.null][_RIGHT JR.null][_RIGHT2 JR.null][_RIGHT3 JR.null][_RIGHT4 JR.null][_WEAPON JR.null][_SPECIAL3 JR.null][_SPECIAL4 JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_LIST (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _list (BasicArrayListD.jnew_0))
            (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (set! _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (set! _commonButtons (CommonButtons.jm_getInstance_0))
            (set! _animationInterface (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
            (set! _hintAnimationInterface _animationInterface)
            (set! _basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
            (set! _LEFT (FullTouchButton.jm_createButton_6 (JR.get-field f_LEFT _basicTouchInputFactory) (TouchButtonTurnLeftResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _LEFT2 (FullTouchButton.jnew_7 (JR.get-field f_LEFT _basicTouchInputFactory) _animationInterface _hintAnimationInterface (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_SECOND_FROM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _LEFT3 (FullTouchButton.jnew_7 (JR.get-field f_LEFT _basicTouchInputFactory) _animationInterface _hintAnimationInterface (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _LEFT4 (FullTouchButton.jnew_7 (JR.get-field f_LEFT _basicTouchInputFactory) _animationInterface _hintAnimationInterface (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT (FullTouchButton.jm_createButton_6 (JR.get-field f_RIGHT _basicTouchInputFactory) (TouchButtonTurnRightResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT2 (FullTouchButton.jnew_7 (JR.get-field f_RIGHT _basicTouchInputFactory) _animationInterface _hintAnimationInterface (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_SECOND_FROM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT3 (FullTouchButton.jnew_7 (JR.get-field f_RIGHT _basicTouchInputFactory) _animationInterface _hintAnimationInterface (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT4 (FullTouchButton.jnew_7 (JR.get-field f_RIGHT _basicTouchInputFactory) _animationInterface _hintAnimationInterface (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (JR.send _list jm_add_1 _LEFT)
            (JR.send _list jm_add_1 _LEFT2)
            (JR.send _list jm_add_1 _LEFT3)
            (JR.send _list jm_add_1 _LEFT4)
            (JR.send _list jm_add_1 _RIGHT)
            (JR.send _list jm_add_1 _RIGHT2)
            (JR.send _list jm_add_1 _RIGHT3)
            (JR.send _list jm_add_1 _RIGHT4)
            (when (not (eq? (JR.get-field f_THIRD_FROM_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.get-field f_NONE (CellPositionFactory.jm_getInstance_0))))
                (begin
                (set! _WEAPON (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_FIVE _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_THIRD_FROM_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
                (JR.send _list jm_add_1 _WEAPON)))
            (set! _SPECIAL3 (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_SIX _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _SPECIAL4 (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_SECOND_FROM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (JR.send _list jm_add_1 _SPECIAL3)
            (JR.send _list jm_add_1 _SPECIAL4)
            (jreturn _list)))))))
(define (GDGameWithSensorTouchButtonsBuilder.jclassValue) GDGameWithSensorTouchButtonsBuilder%)
(JR.registerType "GDGameWithSensorTouchButtonsBuilder" GDGameWithSensorTouchButtonsBuilder%)

(JR.registerClass! GDGameWithSensorTouchButtonsBuilder% BaseTouchInput% #f)

(define (GDGameWithSensorTouchButtonsBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (GDGameWithSensorTouchButtonsBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new GDGameWithSensorTouchButtonsBuilder% [jclass "GDGameWithSensorTouchButtonsBuilder"]))
  (GDGameWithSensorTouchButtonsBuilder.jinit_0 this)
  this)



