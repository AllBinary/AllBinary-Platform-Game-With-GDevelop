;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSoftJoystickAnimationBehavior (GDAnimationBehaviorBase)
  ((f_touchMotionGestureFactory :initform nil)
   (f_initialX :initform 0)
   (f_initialY :initform 0)))

(defun GDSoftJoystickAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDSoftJoystickAnimationBehavior)))
    (GDSoftJoystickAnimationBehavior.jinit_0 this)
    this))

(defun GDSoftJoystickAnimationBehavior.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBase" 0 this)
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    
    
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GDSoftJoystickAnimationBehavior) _gdObject _animationInterfaceFactoryInterfaceArray)
  (declare (ignorable this _gdObject _animationInterfaceFactoryInterfaceArray))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_init_2 (call-next-method)))
  (let (_indexedAnimationArray _simultaneousCompoundIndexedAnimation _animation)
  (declare (ignorable _indexedAnimationArray _simultaneousCompoundIndexedAnimation _animation))
    (block jreturn
        (setf _indexedAnimationArray (JR.superCall (quote GDAnimationBehaviorBase) (function jm_init_2) this _gdObject _animationInterfaceFactoryInterfaceArray))
        (setf _simultaneousCompoundIndexedAnimation (aref _indexedAnimationArray 0))
        (setf _animation (aref (jm_getAnimationInterfaceArray_0 _simultaneousCompoundIndexedAnimation) 1))
        (if (jm_isFingerControls_0 (GDConfig.jm_getInstance_0))
            (progn
            (jm_setDx_1 _animation (ash (slot-value _gdObject 'f_width) (- (logand 2 31))))
            (jm_setDy_1 _animation (ash (slot-value _gdObject 'f_height) (- (logand 2 31))))))
        (setf (JR.lexicalField this 'f_initialX) (jm_getDx_0 _animation))
        (setf (JR.lexicalField this 'f_initialY) (jm_getDy_0 _animation))
        (return-from jreturn _indexedAnimationArray))))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this GDSoftJoystickAnimationBehavior) _gameLayer _gdObject)
  (declare (ignorable this _gameLayer _gdObject))
  (when (and _gameLayer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _gameLayer 'GDGameLayer))) (return-from jm_set_2 (call-next-method)))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_set_2 (call-next-method)))
  (let (_simultaneousCompoundIndexedAnimation _animation _softJoystickInterface _point)
  (declare (ignorable _simultaneousCompoundIndexedAnimation _animation _softJoystickInterface _point))
    (block jreturn
        (setf _simultaneousCompoundIndexedAnimation (aref (jm_getIndexedAnimationInterfaceArray_0 _gameLayer) 0))
        (setf _animation (aref (jm_getAnimationInterfaceArray_0 _simultaneousCompoundIndexedAnimation) 1))
        (setf _softJoystickInterface _gdObject)
        (setf _point (jm_getPoint_0 _softJoystickInterface))
        (if (eq _point (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
            (progn
            (jm_setDx_1 _animation (JR.lexicalField this 'f_initialX))
            (jm_setDy_1 _animation (JR.lexicalField this 'f_initialY)))
            (progn
            (jm_setDx_1 _animation (JR.i32 (- (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _gameLayer))) (ash (jm_getWidth_0 _gameLayer) (- (logand 2 31))))))
            (jm_setDy_1 _animation (JR.i32 (- (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _gameLayer))) (ash (jm_getHeight_0 _gameLayer) (- (logand 2 31)))))))))))
(JR.inheritStatics "GDSoftJoystickAnimationBehavior" "GDAnimationBehaviorBase")


(JR.classPackage "GDSoftJoystickAnimationBehavior" "org.allbinary.game.layer")

