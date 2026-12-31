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

(defclass GDRotationBehavior (GDAnimationBehaviorBase)
  ((f_frameUtil :initform nil)
   (f_rotationAnimationInterfaceArrayP :initform nil)))

(defun GDRotationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDRotationBehavior)))
    (GDRotationBehavior.jinit_0 this)
    this))

(defun GDRotationBehavior.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBase" 0 this)
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
    (setf (slot-value this 'f_rotationAnimationInterfaceArrayP) (slot-value (NullRotationAnimationFactory.jm_getFactoryInstance_0) 'f_NULL_ROTATION_ANIMATION_ARRAY))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GDRotationBehavior) _gdObject _animationInterfaceFactoryInterfaceArray)
  (declare (ignorable this _gdObject _animationInterfaceFactoryInterfaceArray))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_init_2 (call-next-method)))
  (let (_size _initIndexedAnimationInterfaceArray _commonStrings _index)
  (declare (ignorable _size _initIndexedAnimationInterfaceArray _commonStrings _index))
    (block jreturn
        (setf _size (length _animationInterfaceFactoryInterfaceArray))
        (setf _initIndexedAnimationInterfaceArray (JR.newArray nil _size))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (handler-case (progn
                (setf (aref _initIndexedAnimationInterfaceArray _index) (jm_getInstance_1 (aref _animationInterfaceFactoryInterfaceArray _index) 0))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.toString (aref _animationInterfaceFactoryInterfaceArray _index))) " index: ") _index)) this (slot-value _commonStrings 'f_CONSTRUCTOR) _e)
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _gdObject) this (slot-value _commonStrings 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP) _initIndexedAnimationInterfaceArray)
        (return-from jreturn _initIndexedAnimationInterfaceArray))))

    
(unless (fboundp 'jm_setAnimationArray_1) (defgeneric jm_setAnimationArray_1 (this p1)))
(defmethod jm_setAnimationArray_1 ((this GDRotationBehavior) _rotationAnimationInterfaceArray)
  (declare (ignorable this _rotationAnimationInterfaceArray))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP) _rotationAnimationInterfaceArray))))

    
(unless (fboundp 'jm_getRotationAnimationInterfaceArray_0) (defgeneric jm_getRotationAnimationInterfaceArray_0 (this)))
(defmethod jm_getRotationAnimationInterfaceArray_0 ((this GDRotationBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP)))))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this GDRotationBehavior) _gameLayer _gdObject)
  (declare (ignorable this _gameLayer _gdObject))
  (when (and _gameLayer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _gameLayer 'GDGameLayer))) (return-from jm_set_2 (call-next-method)))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_set_2 (call-next-method)))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP) _index) (jm_getFrameForAngle_2 (JR.lexicalField this 'f_frameUtil) (JR.i16 0) 1)))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_setRotation_2) (defgeneric jm_setRotation_2 (this p1 p2)))
(defmethod jm_setRotation_2 ((this GDRotationBehavior) _gameLayer _angleAdjustment)
  (declare (ignorable this _gameLayer _angleAdjustment))
  (when (and _gameLayer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _gameLayer 'GDGameLayer))) (return-from jm_setRotation_2 (call-next-method)))
  (let (_gdObject _rotationAnimation _value)
  (declare (ignorable _gdObject _rotationAnimation _value))
    (block jreturn
        (setf _gdObject (slot-value _gameLayer 'f_gdObject))
        (setf _rotationAnimation nil)
        (setf _rotationAnimation (aref (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP) (slot-value _gdObject 'f_animation)))
        (if (> (JR.i32 _angleAdjustment) 0)
            (progn
            (setf _value _angleAdjustment)
            (block jbreak (loop while (> (JR.i32 _value) 0) do
                    (block jcontinue
                (jm_nextRotation_0 _rotationAnimation)
                (setf _value (JR.i32 (- _value 1)))))))
            (progn
            (setf _value _angleAdjustment)
            (block jbreak (loop while (< (JR.i32 _value) 0) do
                    (block jcontinue
                (jm_previousRotation_0 _rotationAnimation)
                (setf _value (JR.i32 (+ _value 1)))))))))))

    
(unless (fboundp 'jm_toString_2) (defgeneric jm_toString_2 (this p1 p2)))
(defmethod jm_toString_2 ((this GDRotationBehavior) _gdObject _stringBuffer)
  (declare (ignorable this _gdObject _stringBuffer))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_toString_2 (call-next-method)))
  (when (and _stringBuffer (next-method-p) (find-class 'StringMaker nil) (not (typep _stringBuffer 'StringMaker))) (return-from jm_toString_2 (call-next-method)))
  (let (_rotationAnimation)
  (declare (ignorable _rotationAnimation))
    (block jreturn
        (setf _rotationAnimation (aref (JR.lexicalField this 'f_rotationAnimationInterfaceArrayP) (slot-value _gdObject 'f_animation)))
        (jm_appendint_1 (jm_append_1 _stringBuffer (slot-value (GraphicsStrings.jm_getInstance_0) 'f_ANGLE)) (JR.i32 (jm_getAngle_0 (jm_getAngleInfoP_0 _rotationAnimation)))))))
(JR.inheritStatics "GDRotationBehavior" "GDAnimationBehaviorBase")


(JR.classPackage "GDRotationBehavior" "org.allbinary.game.layer")

