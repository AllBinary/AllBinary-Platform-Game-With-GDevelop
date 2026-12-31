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

(defclass GDTwodBehavior (JObject)
  ((f_animationBehavior :initform nil)
   (f_rotationRemainder :initform 0.0f0)))

    
(defun GDTwodBehavior.jnew_1 (_animationBehavior)
  (declare (ignorable _animationBehavior))
  (let ((this (make-instance 'GDTwodBehavior)))
    (GDTwodBehavior.jinit_1 this _animationBehavior)
    this))

(defun GDTwodBehavior.jinit_1 (this _animationBehavior)
  (declare (ignorable this _animationBehavior))
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_animationBehavior) _animationBehavior)))
  this)

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this GDTwodBehavior) _gdObject _rotationAnimation)
  (declare (ignorable this _gdObject _rotationAnimation))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_2) (defgeneric jm_reset_2 (this p1 p2)))
(defmethod jm_reset_2 ((this GDTwodBehavior) _gameLayer _gdObject)
  (declare (ignorable this _gameLayer _gdObject))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_rotationRemainder) 0.0f0)
        (jm_set_2 (JR.lexicalField this 'f_animationBehavior) _gameLayer _gdObject))))

    
(unless (fboundp 'jm_updateRotation_2) (defgeneric jm_updateRotation_2 (this p1 p2)))
(defmethod jm_updateRotation_2 ((this GDTwodBehavior) _gameLayer _timeDelta)
  (declare (ignorable this _gameLayer _timeDelta))
  (let (_gdObject _newPortion _angleAdjustment _adjustedAngle2)
  (declare (ignorable _gdObject _newPortion _angleAdjustment _adjustedAngle2))
    (block jreturn
        (setf _gdObject (slot-value _gameLayer 'f_gdObject))
        (setf _newPortion (/ (* (slot-value _gdObject 'f_rotationP) (coerce _timeDelta 'single-float)) 1000f0))
        (setf (JR.lexicalField this 'f_rotationRemainder) (+ (JR.lexicalField this 'f_rotationRemainder) _newPortion))
        (setf _angleAdjustment (JR.i16 (JR.d2i (JR.lexicalField this 'f_rotationRemainder))))
        (if (/= (JR.i32 _angleAdjustment) 0)
            (progn
            (setf _adjustedAngle2 (JR.i32 (+ (slot-value _gdObject 'f_angleP) _angleAdjustment)))
            (block jbreak (loop while (> _adjustedAngle2 359) do
                    (block jcontinue
                (setf _adjustedAngle2 (JR.i32 (- _adjustedAngle2 360))))))
            (block jbreak (loop while (< _adjustedAngle2 0) do
                    (block jcontinue
                (setf _adjustedAngle2 (JR.i32 (+ _adjustedAngle2 360))))))
            (jm_setAngle_1 _gdObject (JR.i16 _adjustedAngle2))
            (setf (slot-value _gdObject 'f_angleP) (JR.i16 _adjustedAngle2))
            (jm_setRotation_2 (jm_getAnimationBehavior_0 this) _gameLayer _angleAdjustment)
            (setf (JR.lexicalField this 'f_rotationRemainder) (- (JR.lexicalField this 'f_rotationRemainder) (coerce _angleAdjustment 'single-float))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_getAnimationBehavior_0) (defgeneric jm_getAnimationBehavior_0 (this)))
(defmethod jm_getAnimationBehavior_0 ((this GDTwodBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_animationBehavior)))))


(JR.classPackage "GDTwodBehavior" "org.allbinary.game.layer")

