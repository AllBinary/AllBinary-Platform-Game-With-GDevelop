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
(lazy-require ["../../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory.rkt" (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/CellPositionFactory.rkt" (CellPositionFactory.jm_getInstance_0)])
(lazy-require ["./TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(lazy-require ["./BasicTouchButtonCellPositionFactory.rkt" (BasicTouchButtonCellPositionFactory.jnew_0)])
(lazy-require ["./CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["./BasicTouchInputFactory.rkt" (BasicTouchInputFactory.jm_getInstance_0)])
(lazy-require ["./TouchButton.rkt" (TouchButton.jm_createButton_6)])
(lazy-require ["./TouchButtonUpResource.rkt" (TouchButtonUpResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonDownResource.rkt" (TouchButtonDownResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonTurnLeftResource.rkt" (TouchButtonTurnLeftResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonTurnRightResource.rkt" (TouchButtonTurnRightResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStrafeLeftResource.rkt" (TouchButtonStrafeLeftResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonStrafeRightResource.rkt" (TouchButtonStrafeRightResource.jm_getInstance_0)])
(lazy-require ["./TouchButtonGenericActionResource.rkt" (TouchButtonGenericActionResource.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BaseTouchInput.rkt"))

(define GDGameMultiTouchButtonsBuilder%
  (class BaseTouchInput%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.button.GDGameMultiTouchButtonsBuilder")
    (field [f_logUtil JR.null])
    (define/override (jm_getList_0)
    (let ([_list JR.null][_touchButtonLocationHelper JR.null][_basicTouchButtonCellPositionFactory JR.null][_featuredAnimationInterfaceFactoryInterfaceFactory JR.null][_commonButtons JR.null][_basicTouchInputFactory JR.null][_UP JR.null][_DOWN JR.null][_LEFT JR.null][_RIGHT JR.null][_LEFT_STRAFE JR.null][_RIGHT_STRAFE JR.null][_WEAPON JR.null][_ZOOM_IN JR.null][_ZOOM_OUT JR.null][_SPECIAL3 JR.null][_SPECIAL4 JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_LIST (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send (BasicArrayListUtil.jm_getInstance_0) jm_getImmutableInstance_0))))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
            (set! _list (BasicArrayListD.jnew_0))
            (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (set! _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (set! _featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))
            (set! _commonButtons (CommonButtons.jm_getInstance_0))
            (set! _basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
            (set! _UP (TouchButton.jm_createButton_6 (JR.get-field f_UP _basicTouchInputFactory) (TouchButtonUpResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _DOWN (TouchButton.jm_createButton_6 (JR.get-field f_DOWN _basicTouchInputFactory) (TouchButtonDownResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _LEFT (TouchButton.jm_createButton_6 (JR.get-field f_LEFT _basicTouchInputFactory) (TouchButtonTurnLeftResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_SECOND_FROM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT (TouchButton.jm_createButton_6 (JR.get-field f_RIGHT _basicTouchInputFactory) (TouchButtonTurnRightResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _LEFT_STRAFE (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_FOUR _basicTouchInputFactory) (TouchButtonStrafeLeftResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _RIGHT_STRAFE (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_THREE _basicTouchInputFactory) (TouchButtonStrafeRightResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_SECOND_FROM_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (JR.send _list jm_add_1 _UP)
            (JR.send _list jm_add_1 _DOWN)
            (JR.send _list jm_add_1 _LEFT)
            (JR.send _list jm_add_1 _RIGHT)
            (JR.send _list jm_add_1 _LEFT_STRAFE)
            (JR.send _list jm_add_1 _RIGHT_STRAFE)
            (when (not (eq? (JR.get-field f_THIRD_FROM_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.get-field f_NONE (CellPositionFactory.jm_getInstance_0))))
                (begin
                (set! _WEAPON (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_TWO _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_THIRD_FROM_BOTTOM_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
                (JR.send _list jm_add_1 _WEAPON)))
            (set! _ZOOM_IN (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_ONE _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_RIGHT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _ZOOM_OUT (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_FIVE _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _SPECIAL3 (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_SIX _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (set! _SPECIAL4 (TouchButton.jm_createButton_6 (JR.get-field f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY _basicTouchInputFactory) (TouchButtonGenericActionResource.jm_getInstance_0) (JR.get-field f_NORMAL_BUTTON _commonButtons) (JR.get-field f_TOP_SECOND_FROM_LEFT _basicTouchButtonCellPositionFactory) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0) (JR.send _touchButtonLocationHelper jm_getRowsRemainderHalf_0)))
            (JR.send _list jm_add_1 _ZOOM_IN)
            (JR.send _list jm_add_1 _ZOOM_OUT)
            (JR.send _list jm_add_1 _SPECIAL3)
            (JR.send _list jm_add_1 _SPECIAL4)
            (jreturn _list)))))))
(define (GDGameMultiTouchButtonsBuilder.jclassValue) GDGameMultiTouchButtonsBuilder%)
(JR.registerType "GDGameMultiTouchButtonsBuilder" GDGameMultiTouchButtonsBuilder%)

(JR.registerClass! GDGameMultiTouchButtonsBuilder% BaseTouchInput% #f)

(define (GDGameMultiTouchButtonsBuilder.jinit_0 this)
  (BaseTouchInput.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (GDGameMultiTouchButtonsBuilder.jnew_0)
  (JR.clinitChain BaseTouchInput%)
  (define this (new GDGameMultiTouchButtonsBuilder% [jclass "GDGameMultiTouchButtonsBuilder"]))
  (GDGameMultiTouchButtonsBuilder.jinit_0 this)
  this)



