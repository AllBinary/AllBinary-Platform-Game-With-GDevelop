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

(defclass GDRectOnlyPrimitiveDrawing (Animation)
  ((f_logUtil :initform nil)
   (f_rectangleFilledAnimation :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)))

(defun GDRectOnlyPrimitiveDrawing.jnew_0 ()
  (let ((this (make-instance 'GDRectOnlyPrimitiveDrawing)))
    (GDRectOnlyPrimitiveDrawing.jinit_0 this)
    this))

(defun GDRectOnlyPrimitiveDrawing.jinit_0 (this)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleFilledAnimation) (ARectangleFilledAnimation.jnew_0))
    
    
  this)

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this GDRectOnlyPrimitiveDrawing))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addFillColor_1) (defgeneric jm_addFillColor_1 (this p1)))
(defmethod jm_addFillColor_1 ((this GDRectOnlyPrimitiveDrawing) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_rectangleFilledAnimation) _basicColor))))

    
(unless (fboundp 'jm_addFillRectangle_4) (defgeneric jm_addFillRectangle_4 (this p1 p2 p3 p4)))
(defmethod jm_addFillRectangle_4 ((this GDRectOnlyPrimitiveDrawing) _x _y _x2 _y2)
  (declare (ignorable this _x _y _x2 _y2))
  (let ()
    (block jreturn
        (setf (slot-value (JR.lexicalField this 'f_rectangleFilledAnimation) 'f_x) _x)
        (setf (slot-value (JR.lexicalField this 'f_rectangleFilledAnimation) 'f_y) _y)
        (jm_setWidth_1 (JR.lexicalField this 'f_rectangleFilledAnimation) (JR.i32 (- _x2 _x)))
        (jm_setHeight_1 (JR.lexicalField this 'f_rectangleFilledAnimation) (JR.i32 (- _y2 _y))))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this GDRectOnlyPrimitiveDrawing) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintXY_3 (call-next-method)))
  (let ()
    (block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_rectangleFilledAnimation) _graphics (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this GDRectOnlyPrimitiveDrawing) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintThreedXYZ_4 (call-next-method)))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDRectOnlyPrimitiveDrawing" "Animation")


(JR.classPackage "GDRectOnlyPrimitiveDrawing" "org.allbinary.game.layer")

