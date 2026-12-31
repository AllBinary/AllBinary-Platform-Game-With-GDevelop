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
;;;; package org.allbinary.animation.compound

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ScrollBarAnimationInterfaceFactory (CompoundAnimationInterfaceFactory)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_scaleProperties :initform nil)))

    
(defun ScrollBarAnimationInterfaceFactory.jnew_4 (_basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory)
  (declare (ignorable _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory))
  (let ((this (make-instance 'ScrollBarAnimationInterfaceFactory)))
    (ScrollBarAnimationInterfaceFactory.jinit_4 this _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory)
    this))

(defun ScrollBarAnimationInterfaceFactory.jinit_4 (this _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory)
  (declare (ignorable this _basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompoundAnimationInterfaceFactory" 2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    
    
    (setf (slot-value this 'f_scaleProperties) (ScaleProperties.jstatic_instance)) nil)
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)))
  this)

    
(unless (fboundp 'jm_createArray_1) (defgeneric jm_createArray_1 (this p1)))
(defmethod jm_createArray_1 ((this ScrollBarAnimationInterfaceFactory) _size)
  (declare (ignorable this _size))
  (let ()
    (block jreturn
        (return-from jreturn (JR.newArray nil _size)))))

    
(unless (fboundp 'jm_createAnimation_1) (defgeneric jm_createAnimation_1 (this p1)))
(defmethod jm_createAnimation_1 ((this ScrollBarAnimationInterfaceFactory) _animationInterfaceArray)
  (declare (ignorable this _animationInterfaceArray))
  (let ()
    (block jreturn
        (return-from jreturn (ScrollBarAnimation.jnew_4 _animationInterfaceArray (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_setInitialScale_1) (defgeneric jm_setInitialScale_1 (this p1)))
(defmethod jm_setInitialScale_1 ((this ScrollBarAnimationInterfaceFactory) _scaleProperties)
  (declare (ignorable this _scaleProperties))
  (when (and _scaleProperties (next-method-p) (find-class 'ScaleProperties nil) (not (typep _scaleProperties 'ScaleProperties))) (return-from jm_setInitialScale_1 (call-next-method)))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_scaleProperties) _scaleProperties))))
(JR.inheritStatics "ScrollBarAnimationInterfaceFactory" "CompoundAnimationInterfaceFactory")


(JR.classPackage "ScrollBarAnimationInterfaceFactory" "org.allbinary.animation.compound")

