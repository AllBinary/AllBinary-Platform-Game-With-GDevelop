;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass GDThreedBehavior (GDTwodBehavior)
  ((f_rotationAnimationInterfaceArray :initform nil)
   (f_rotationRemainderZ :initform 0.0f0)))

    
(defun GDThreedBehavior.jnew_2 (_animationBehavior _rotationAnimationInterfaceArray)
  (declare (ignorable _animationBehavior _rotationAnimationInterfaceArray))
  (let ((this (make-instance 'GDThreedBehavior)))
    (GDThreedBehavior.jinit_2 this _animationBehavior _rotationAnimationInterfaceArray)
    this))

(defun GDThreedBehavior.jinit_2 (this _animationBehavior _rotationAnimationInterfaceArray)
  (declare (ignorable this _animationBehavior _rotationAnimationInterfaceArray))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDTwodBehavior" 1 this _animationBehavior)
    
     nil)
        (setf (JR.lexicalField this 'f_rotationAnimationInterfaceArray) _rotationAnimationInterfaceArray)))
  this)

    
(unless (fboundp 'jm_reset_2) (defgeneric jm_reset_2 (this p1 p2)))
(defmethod jm_reset_2 ((this GDThreedBehavior) _gameLayer _gdObject)
  (declare (ignorable this _gameLayer _gdObject))
  (when (and _gameLayer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _gameLayer 'GDGameLayer))) (return-from jm_reset_2 (call-next-method)))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_reset_2 (call-next-method)))
  (let ()
    (block jreturn
        (JR.superCall (quote GDTwodBehavior) (function jm_reset_2) this _gameLayer _gdObject)
        (setf (JR.lexicalField this 'f_rotationRemainderZ) 0.0f0))))

    
(unless (fboundp 'jm_updateRotation_2) (defgeneric jm_updateRotation_2 (this p1 p2)))
(defmethod jm_updateRotation_2 ((this GDThreedBehavior) _gameLayer _timeDelta)
  (declare (ignorable this _gameLayer _timeDelta))
  (when (and _gameLayer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _gameLayer 'GDGameLayer))) (return-from jm_updateRotation_2 (call-next-method)))
  (let (_gdObject _newPortion _angleAdjustment)
  (declare (ignorable _gdObject _newPortion _angleAdjustment))
    (block jreturn
        (JR.superCall (quote GDTwodBehavior) (function jm_updateRotation_2) this _gameLayer _timeDelta)
        (setf _gdObject (slot-value _gameLayer 'f_gdObject))
        (setf _newPortion (/ (* (slot-value _gdObject 'f_rotationZP) (coerce _timeDelta 'single-float)) 1000f0))
        (setf (JR.lexicalField this 'f_rotationRemainderZ) (+ (JR.lexicalField this 'f_rotationRemainderZ) _newPortion))
        (setf _angleAdjustment (JR.i16 (JR.d2i (JR.lexicalField this 'f_rotationRemainderZ))))
        (if (/= (JR.i32 _angleAdjustment) 0)
            (progn
            (setf (slot-value _gdObject 'f_angleP) (JR.i16 (JR.i32 (+ (slot-value _gdObject 'f_angleP) _angleAdjustment))))
            (jm_setRotationZ_2 this _gdObject _angleAdjustment)
            (setf (JR.lexicalField this 'f_rotationRemainderZ) (- (JR.lexicalField this 'f_rotationRemainderZ) (coerce _angleAdjustment 'single-float))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_setRotationZ_2) (defgeneric jm_setRotationZ_2 (this p1 p2)))
(defmethod jm_setRotationZ_2 ((this GDThreedBehavior) _gdObject _angleAdjustment)
  (declare (ignorable this _gdObject _angleAdjustment))
  (let (_rotationAnimation _value)
  (declare (ignorable _rotationAnimation _value))
    (block jreturn
        (setf _rotationAnimation (aref (JR.lexicalField this 'f_rotationAnimationInterfaceArray) (slot-value _gdObject 'f_animation)))
        (if (> (JR.i32 _angleAdjustment) 0)
            (progn
            (setf _value _angleAdjustment)
            (block jbreak (loop while (> (JR.i32 _value) 0) do
                    (block jcontinue
                (jm_nextRotationZ_0 _rotationAnimation)
                (setf _value (JR.i32 (- _value 1)))))))
            (progn
            (setf _value _angleAdjustment)
            (block jbreak (loop while (< (JR.i32 _value) 0) do
                    (block jcontinue
                (jm_previousRotationZ_0 _rotationAnimation)
                (setf _value (JR.i32 (+ _value 1)))))))))))
(JR.inheritStatics "GDThreedBehavior" "GDTwodBehavior")


(JR.classPackage "GDThreedBehavior" "org.allbinary.game.layer")

