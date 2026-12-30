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
;; package org.allbinary.input.motion.gesture.observer

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./MotionGestureEventListener.rkt")
(lazy-require ["../../../../../../org/allbinary/game/canvas/ABToGBUtil.rkt" (ABToGBUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.rkt" (CollidableDestroyableDamageableLayer.jclassValue)])
(lazy-require ["../../../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/math/RectangleCollisionUtil.rkt" (RectangleCollisionUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./MotionGestureEventListener.rkt"))

(define GDGameMotionGestureListener%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_rectangleCollisionUtil JR.null])
    (field [f_gameLayerDraggedList JR.null])
    (define/public (jm_onEvent_1 _eventObject)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (JR.get-field f_NOT_IMPLEMENTED (JR.get-field f_commonStrings this)) this))))
    (define/public (jm_onUpMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onDownMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onLeftMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onRightMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onDiagonalDownRightMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onDiagonalDownLeftMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onDiagonalUpRightMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onDiagonalUpLeftMotionGestureEvent_1 _ev)
    (let ()
      (let/ec jreturn
        (JR.send this jm_onMotionGestureEvent_1 _ev))))
    (define/public (jm_onScrolledMotionGestureEvent_1 _motionGestureEvent)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_onPressedMotionGestureEvent_1 _ev)
    (let ([_abToGBUtil JR.null][_allBinaryGameLayerManager JR.null][_point JR.null][_size JR.null][_draggableGameLayer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (set! _allBinaryGameLayerManager (JR.get-field f_allBinaryGameLayerManager _abToGBUtil))
        (set! _point (JR.send _ev jm_getCurrentPoint_0))
        (set! _size (JR.send _allBinaryGameLayerManager jm_getSize_0))
        (set! _draggableGameLayer JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (when (not (is-a? (JR.send _allBinaryGameLayerManager jm_getLayerAt_1 _index) (CollidableDestroyableDamageableLayer.jclassValue)))
                (begin
                (jcontinue (void))))
            (set! _draggableGameLayer (JR.send _allBinaryGameLayerManager jm_getLayerAt_1 _index))
            (when (= (JR.send (JR.get-field f_gameLayerDraggedList this) jm_size_0) 0)
                (begin
                (when (JR.get-field f_isDraggable _draggableGameLayer)
                    (begin
                    (when (JR.send (JR.get-field f_rectangleCollisionUtil this) jm_isInside_6 (JR.send _draggableGameLayer jm_getXP_0) (JR.send _draggableGameLayer jm_getYP_0) (JR.send _draggableGameLayer jm_getX2_0) (JR.send _draggableGameLayer jm_getY2_0) (JR.send _point jm_getX_0) (JR.send _point jm_getY_0))
                        (begin
                        (JR.set-field! f_isDropped _draggableGameLayer #f)
                        (JR.set-field! f_isDragged _draggableGameLayer #t)
                        (JR.send (JR.get-field f_gameLayerDraggedList this) jm_add_1 _draggableGameLayer))))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_released_1 _ev)
    (let ([_size JR.null][_draggableGameLayer JR.null][_index JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)))
            (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send _ev jm_getMotionGesture_0)))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this "release" _e)))])
            (set! _size (JR.send (JR.get-field f_gameLayerDraggedList this) jm_size_0))
            (set! _draggableGameLayer JR.null)
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (set! _draggableGameLayer (JR.send (JR.get-field f_gameLayerDraggedList this) jm_get_1 _index))
                (JR.set-field! f_isDragged _draggableGameLayer #f)
                (JR.set-field! f_isDropped _draggableGameLayer #t))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))
            (JR.send (JR.get-field f_gameLayerDraggedList this) jm_clear_0)))))
    (define/public (jm_onMotionGestureEvent_1 _ev)
    (let ([_motionGestureInput JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXCEPTION_LABEL (JR.get-field f_commonStrings this)))
            (JR.send _stringBuffer jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.send _ev jm_getMotionGesture_0)))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this "onMotionGestureEvent" _e)))])
            (set! _motionGestureInput (JR.send _ev jm_getMotionGesture_0))
            (if (eq? _motionGestureInput (JR.get-field f_PRESSED (TouchMotionGestureFactory.jm_getInstance_0)))
                (begin
                (JR.send this jm_onPressedMotionGestureEvent_1 _ev))
                (when (eq? _motionGestureInput (JR.get-field f_RELEASED (TouchMotionGestureFactory.jm_getInstance_0)))
                (begin
                (JR.send this jm_released_1 _ev))))))))))
(define (GDGameMotionGestureListener.jclassValue) GDGameMotionGestureListener%)
(JR.registerType "GDGameMotionGestureListener" GDGameMotionGestureListener%)

(define (GDGameMotionGestureListener.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_rectangleCollisionUtil this (RectangleCollisionUtil.jm_getInstance_0))
    (set-field! f_gameLayerDraggedList this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (GDGameMotionGestureListener.jnew_0)
  (define this (new GDGameMotionGestureListener% [jclass "GDGameMotionGestureListener"]))
  (GDGameMotionGestureListener.jinit_0 this)
  this)



