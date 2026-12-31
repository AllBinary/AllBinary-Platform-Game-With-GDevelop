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

(defclass GDPrimitiveDrawingAnimationFactory (JObject)
  ((f_clearBetweenFrames :initform nil)
   (f_absolute :initform nil)
   (f_filled :initform nil)
   (f_outlineSize :initform 0)
   (f_outlineColor :initform 0)
   (f_fillColor :initform 0)))

(JR.registerInterfaces (quote GDPrimitiveDrawingAnimationFactory) (quote (AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface )))

    
(defun GDPrimitiveDrawingAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'GDPrimitiveDrawingAnimationFactory)))
    (GDPrimitiveDrawingAnimationFactory.jinit_0 this)
    this))

(defun GDPrimitiveDrawingAnimationFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (GDPrimitiveDrawingAnimationFactory.jinit_5 this nil t 1 0 #xffffff)))
  this)

    
(defun GDPrimitiveDrawingAnimationFactory.jnew_5 (_absolute _filled _outlineSize _outlineColor _fillColor)
  (declare (ignorable _absolute _filled _outlineSize _outlineColor _fillColor))
  (let ((this (make-instance 'GDPrimitiveDrawingAnimationFactory)))
    (GDPrimitiveDrawingAnimationFactory.jinit_5 this _absolute _filled _outlineSize _outlineColor _fillColor)
    this))

(defun GDPrimitiveDrawingAnimationFactory.jinit_5 (this _absolute _filled _outlineSize _outlineColor _fillColor)
  (declare (ignorable this _absolute _filled _outlineSize _outlineColor _fillColor))
  (let ()
    (block jreturn
        (GDPrimitiveDrawingAnimationFactory.jinit_6 this _absolute _filled _outlineSize _outlineColor _fillColor t)))
  this)

    
(defun GDPrimitiveDrawingAnimationFactory.jnew_6 (_absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames)
  (declare (ignorable _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames))
  (let ((this (make-instance 'GDPrimitiveDrawingAnimationFactory)))
    (GDPrimitiveDrawingAnimationFactory.jinit_6 this _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames)
    this))

(defun GDPrimitiveDrawingAnimationFactory.jinit_6 (this _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames)
  (declare (ignorable this _absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames))
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_clearBetweenFrames) _clearBetweenFrames)
        (setf (JR.lexicalField this 'f_absolute) _absolute)
        (setf (JR.lexicalField this 'f_filled) _filled)
        (setf (JR.lexicalField this 'f_outlineSize) (max 0 _outlineSize))
        (setf (JR.lexicalField this 'f_outlineColor) _outlineColor)
        (setf (JR.lexicalField this 'f_fillColor) _fillColor)))
  this)

    
(unless (fboundp 'jm_drawing_0) (defgeneric jm_drawing_0 (this)))
(defmethod jm_drawing_0 ((this GDPrimitiveDrawingAnimationFactory))
  (declare (ignorable this))
  (let (_drawing)
  (declare (ignorable _drawing))
    (block jreturn
        (setf _drawing (GDPrimitiveDrawing.jnew_0))
        (setf (slot-value _drawing 'f_clearBetweenFrames) (JR.lexicalField this 'f_clearBetweenFrames))
        (setf (slot-value _drawing 'f_absolute) (JR.lexicalField this 'f_absolute))
        (setf (slot-value _drawing 'f_filled) (JR.lexicalField this 'f_filled))
        (setf (slot-value _drawing 'f_outlineSize) (JR.lexicalField this 'f_outlineSize))
        (jm_color_2 _drawing nil (JR.lexicalField this 'f_outlineColor))
        (jm_color_2 _drawing t (JR.lexicalField this 'f_fillColor))
        (return-from jreturn _drawing))))

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this GDPrimitiveDrawingAnimationFactory) _instanceId)
  (declare (ignorable this _instanceId))
  (let ()
    (block jreturn
        (return-from jreturn (jm_drawing_0 this)))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (defgeneric jm_getInstanceAnimation_1 (this p1)))
(defmethod jm_getInstanceAnimation_1 ((this GDPrimitiveDrawingAnimationFactory) _animationInterface)
  (declare (ignorable this _animationInterface))
  (let ()
    (block jreturn
        (return-from jreturn (jm_drawing_0 this)))))

    
(unless (fboundp 'jm_setInitialScale_1) (defgeneric jm_setInitialScale_1 (this p1)))
(defmethod jm_setInitialScale_1 ((this GDPrimitiveDrawingAnimationFactory) _scaleProperties)
  (declare (ignorable this _scaleProperties))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDPrimitiveDrawingAnimationFactory" "AnimationInterfaceFactoryInterface")
(JR.inheritStatics "GDPrimitiveDrawingAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "GDPrimitiveDrawingAnimationFactory" "org.allbinary.game.layer")

