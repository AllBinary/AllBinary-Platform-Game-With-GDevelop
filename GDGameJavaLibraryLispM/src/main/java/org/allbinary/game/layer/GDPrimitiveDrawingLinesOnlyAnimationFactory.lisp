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

(defclass GDPrimitiveDrawingLinesOnlyAnimationFactory (JObject)
  ())

(JR.registerInterfaces (quote GDPrimitiveDrawingLinesOnlyAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

(defun GDPrimitiveDrawingLinesOnlyAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'GDPrimitiveDrawingLinesOnlyAnimationFactory)))
    (GDPrimitiveDrawingLinesOnlyAnimationFactory.jinit_0 this)
    this))

(defun GDPrimitiveDrawingLinesOnlyAnimationFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this GDPrimitiveDrawingLinesOnlyAnimationFactory) _instanceId)
  (declare (ignorable this _instanceId))
  (let ()
    (block jreturn
        (return-from jreturn (GDPrimitiveDrawingLinesOnly.jnew_0)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (defgeneric jm_getInstanceAnimation_1 (this p1)))
(defmethod jm_getInstanceAnimation_1 ((this GDPrimitiveDrawingLinesOnlyAnimationFactory) _animationInterface)
  (declare (ignorable this _animationInterface))
  (let ()
    (block jreturn
        (return-from jreturn (GDPrimitiveDrawingLinesOnly.jnew_0)))))

    
(unless (fboundp 'jm_setInitialScale_1) (defgeneric jm_setInitialScale_1 (this p1)))
(defmethod jm_setInitialScale_1 ((this GDPrimitiveDrawingLinesOnlyAnimationFactory) _scaleProperties)
  (declare (ignorable this _scaleProperties))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDPrimitiveDrawingLinesOnlyAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "GDPrimitiveDrawingLinesOnlyAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "GDPrimitiveDrawingLinesOnlyAnimationFactory" "org.allbinary.game.layer")

