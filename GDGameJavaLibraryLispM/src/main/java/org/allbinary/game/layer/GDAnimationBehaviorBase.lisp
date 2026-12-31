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

(defclass GDAnimationBehaviorBase (JObject)
  ((f_logUtil :initform nil)))

(defvar GDAnimationBehaviorBase.jcell_instance :jnone)
(defun GDAnimationBehaviorBase.jstatic_instance ()
  (when (eq GDAnimationBehaviorBase.jcell_instance :jnone) (setf GDAnimationBehaviorBase.jcell_instance (GDAnimationBehaviorBase.jnew_0)))
  GDAnimationBehaviorBase.jcell_instance)
(defun (setf GDAnimationBehaviorBase.jstatic_instance) (value) (setf GDAnimationBehaviorBase.jcell_instance value))

(defun GDAnimationBehaviorBase.jnew_0 ()
  (let ((this (make-instance 'GDAnimationBehaviorBase)))
    (GDAnimationBehaviorBase.jinit_0 this)
    this))

(defun GDAnimationBehaviorBase.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun GDAnimationBehaviorBase.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDAnimationBehaviorBase.jstatic_instance)))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GDAnimationBehaviorBase) _gdObject _animationInterfaceFactoryInterfaceArray)
  (declare (ignorable this _gdObject _animationInterfaceFactoryInterfaceArray))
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
                (setf (aref _initIndexedAnimationInterfaceArray _index) (jm_getInstance_1 (aref _animationInterfaceFactoryInterfaceArray _index) (jm_hashCode_0 _gdObject)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.toString (aref _animationInterfaceFactoryInterfaceArray _index))) " index: ") _index)) this (slot-value _commonStrings 'f_CONSTRUCTOR) _e)
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 _gdObject) this (slot-value _commonStrings 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _initIndexedAnimationInterfaceArray))))

    
(unless (fboundp 'jm_setAnimationArray_1) (defgeneric jm_setAnimationArray_1 (this p1)))
(defmethod jm_setAnimationArray_1 ((this GDAnimationBehaviorBase) _rotationAnimationInterfaceArray)
  (declare (ignorable this _rotationAnimationInterfaceArray))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_hasFocus_0) (defgeneric jm_hasFocus_0 (this)))
(defmethod jm_hasFocus_0 ((this GDAnimationBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_setFocus_1) (defgeneric jm_setFocus_1 (this p1)))
(defmethod jm_setFocus_1 ((this GDAnimationBehaviorBase) _focused)
  (declare (ignorable this _focused))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this GDAnimationBehaviorBase) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this GDAnimationBehaviorBase) _gameLayer _gdObject)
  (declare (ignorable this _gameLayer _gdObject))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setRotation_2) (defgeneric jm_setRotation_2 (this p1 p2)))
(defmethod jm_setRotation_2 ((this GDAnimationBehaviorBase) _gameLayer _angleAdjustment)
  (declare (ignorable this _gameLayer _angleAdjustment))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_animate_3) (defgeneric jm_animate_3 (this p1 p2 p3)))
(defmethod jm_animate_3 ((this GDAnimationBehaviorBase) _gdObject _initIndexedAnimationInterfaceArray _timeDelta)
  (declare (ignorable this _gdObject _initIndexedAnimationInterfaceArray _timeDelta))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_toString_2) (defgeneric jm_toString_2 (this p1 p2)))
(defmethod jm_toString_2 ((this GDAnimationBehaviorBase) _gdObject _stringBuffer)
  (declare (ignorable this _gdObject _stringBuffer))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDAnimationBehaviorBase" "org.allbinary.game.layer")

