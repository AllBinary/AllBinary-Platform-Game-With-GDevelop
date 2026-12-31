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

(defclass GDRectOnlyPrimitiveDrawingAnimationFactory (JObject)
  ())

(JR.registerInterfaces (quote GDRectOnlyPrimitiveDrawingAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

(defun GDRectOnlyPrimitiveDrawingAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'GDRectOnlyPrimitiveDrawingAnimationFactory)))
    (GDRectOnlyPrimitiveDrawingAnimationFactory.jinit_0 this)
    this))

(defun GDRectOnlyPrimitiveDrawingAnimationFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this GDRectOnlyPrimitiveDrawingAnimationFactory) _instanceId)
  (declare (ignorable this _instanceId))
  (let ()
    (block jreturn
        (return-from jreturn (GDRectOnlyPrimitiveDrawing.jnew_0)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (defgeneric jm_getInstanceAnimation_1 (this p1)))
(defmethod jm_getInstanceAnimation_1 ((this GDRectOnlyPrimitiveDrawingAnimationFactory) _animationInterface)
  (declare (ignorable this _animationInterface))
  (let ()
    (block jreturn
        (return-from jreturn (GDRectOnlyPrimitiveDrawing.jnew_0)))))

    
(unless (fboundp 'jm_setInitialScale_1) (defgeneric jm_setInitialScale_1 (this p1)))
(defmethod jm_setInitialScale_1 ((this GDRectOnlyPrimitiveDrawingAnimationFactory) _scaleProperties)
  (declare (ignorable this _scaleProperties))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDRectOnlyPrimitiveDrawingAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "GDRectOnlyPrimitiveDrawingAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "GDRectOnlyPrimitiveDrawingAnimationFactory" "org.allbinary.game.layer")

