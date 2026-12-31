;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.motion.gesture.observer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameMotionGestureListener (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_gameLayerDraggedList :initform nil)))

(JR.registerInterfaces (quote GDGameMotionGestureListener) (quote (MotionGestureEventListener )))

    
(defun GDGameMotionGestureListener.jnew_0 ()
  (let ((this (make-instance 'GDGameMotionGestureListener)))
    (GDGameMotionGestureListener.jinit_0 this)
    this))

(defun GDGameMotionGestureListener.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameLayerDraggedList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this GDGameMotionGestureListener) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this))))

    
(unless (fboundp 'jm_onUpMotionGestureEvent_1) (defgeneric jm_onUpMotionGestureEvent_1 (this p1)))
(defmethod jm_onUpMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onDownMotionGestureEvent_1) (defgeneric jm_onDownMotionGestureEvent_1 (this p1)))
(defmethod jm_onDownMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onLeftMotionGestureEvent_1) (defgeneric jm_onLeftMotionGestureEvent_1 (this p1)))
(defmethod jm_onLeftMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onRightMotionGestureEvent_1) (defgeneric jm_onRightMotionGestureEvent_1 (this p1)))
(defmethod jm_onRightMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onDiagonalDownRightMotionGestureEvent_1) (defgeneric jm_onDiagonalDownRightMotionGestureEvent_1 (this p1)))
(defmethod jm_onDiagonalDownRightMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onDiagonalDownLeftMotionGestureEvent_1) (defgeneric jm_onDiagonalDownLeftMotionGestureEvent_1 (this p1)))
(defmethod jm_onDiagonalDownLeftMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onDiagonalUpRightMotionGestureEvent_1) (defgeneric jm_onDiagonalUpRightMotionGestureEvent_1 (this p1)))
(defmethod jm_onDiagonalUpRightMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onDiagonalUpLeftMotionGestureEvent_1) (defgeneric jm_onDiagonalUpLeftMotionGestureEvent_1 (this p1)))
(defmethod jm_onDiagonalUpLeftMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let ()
    (block jreturn
        (jm_onMotionGestureEvent_1 this _ev))))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(defmethod jm_onScrolledMotionGestureEvent_1 ((this GDGameMotionGestureListener) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onPressedMotionGestureEvent_1) (defgeneric jm_onPressedMotionGestureEvent_1 (this p1)))
(defmethod jm_onPressedMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let (_abToGBUtil _allBinaryGameLayerManager _point _size _draggableGameLayer _index)
  (declare (ignorable _abToGBUtil _allBinaryGameLayerManager _point _size _draggableGameLayer _index))
    (block jreturn
        (setf _abToGBUtil (ABToGBUtil.jm_getInstance_0))
        (setf _allBinaryGameLayerManager (slot-value _abToGBUtil 'f_allBinaryGameLayerManager))
        (setf _point (jm_getCurrentPoint_0 _ev))
        (setf _size (jm_getSize_0 _allBinaryGameLayerManager))
        (setf _draggableGameLayer nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (if (not (typep (jm_getLayerAt_1 _allBinaryGameLayerManager _index) 'CollidableDestroyableDamageableLayer))
                (progn
                (return-from jcontinue)))
            (setf _draggableGameLayer (jm_getLayerAt_1 _allBinaryGameLayerManager _index))
            (if (= (jm_size_0 (JR.lexicalField this 'f_gameLayerDraggedList)) 0)
                (progn
                (if (slot-value _draggableGameLayer 'f_isDraggable)
                    (progn
                    (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getXP_0 _draggableGameLayer) (jm_getYP_0 _draggableGameLayer) (jm_getX2_0 _draggableGameLayer) (jm_getY2_0 _draggableGameLayer) (jm_getX_0 _point) (jm_getY_0 _point))
                        (progn
                        (setf (slot-value _draggableGameLayer 'f_isDropped) nil)
                        (setf (slot-value _draggableGameLayer 'f_isDragged) t)
                        (jm_add_1 (JR.lexicalField this 'f_gameLayerDraggedList) _draggableGameLayer))))))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_released_1) (defgeneric jm_released_1 (this p1)))
(defmethod jm_released_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let (_size _draggableGameLayer _index _stringBuffer)
  (declare (ignorable _size _draggableGameLayer _index _stringBuffer))
    (block jreturn
        (handler-case (progn
            (setf _size (jm_size_0 (JR.lexicalField this 'f_gameLayerDraggedList)))
            (setf _draggableGameLayer nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _draggableGameLayer (jm_get_1 (JR.lexicalField this 'f_gameLayerDraggedList) _index))
                (setf (slot-value _draggableGameLayer 'f_isDragged) nil)
                (setf (slot-value _draggableGameLayer 'f_isDropped) t))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_clear_0 (JR.lexicalField this 'f_gameLayerDraggedList))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL))
            (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getMotionGesture_0 _ev)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _stringBuffer) this "release" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GDGameMotionGestureListener) _ev)
  (declare (ignorable this _ev))
  (let (_motionGestureInput _stringBuffer)
  (declare (ignorable _motionGestureInput _stringBuffer))
    (block jreturn
        (handler-case (progn
            (setf _motionGestureInput (jm_getMotionGesture_0 _ev))
            (if (eq _motionGestureInput (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_PRESSED))
                (progn
                (jm_onPressedMotionGestureEvent_1 this _ev))
                (if (eq _motionGestureInput (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_RELEASED))
                (progn
                (jm_released_1 this _ev))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL))
            (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getMotionGesture_0 _ev)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _stringBuffer) this "onMotionGestureEvent" _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameMotionGestureListener" "MotionGestureEventListener")


(JR.classPackage "GDGameMotionGestureListener" "org.allbinary.input.motion.gesture.observer")

