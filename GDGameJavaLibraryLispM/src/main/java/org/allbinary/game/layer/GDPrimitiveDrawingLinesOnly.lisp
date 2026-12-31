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

(defclass GDPrimitiveDrawingLinesOnly (Animation)
  ((f_logUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_NULL_ALLBINARY_LAYER :initform nil)
   (f_colorAnimation :initform nil)
   (f_linePathAnimation :initform nil)
   (f_pointList :initform nil)))

(defun GDPrimitiveDrawingLinesOnly.jnew_0 ()
  (let ((this (make-instance 'GDPrimitiveDrawingLinesOnly)))
    (GDPrimitiveDrawingLinesOnly.jinit_0 this)
    this))

(defun GDPrimitiveDrawingLinesOnly.jinit_0 (this)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_NULL_ALLBINARY_LAYER) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
    (setf (slot-value this 'f_colorAnimation) (Animation.jnew_0))
    (setf (slot-value this 'f_linePathAnimation) (LinePathAnimation.jnew_0))
    (setf (slot-value this 'f_pointList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this GDPrimitiveDrawingLinesOnly))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDPrimitiveDrawingLinesOnly))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_pointList)))))

    
(unless (fboundp 'jm_addFillColor_1) (defgeneric jm_addFillColor_1 (this p1)))
(defmethod jm_addFillColor_1 ((this GDPrimitiveDrawingLinesOnly) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_colorAnimation) _basicColor))))

    
(unless (fboundp 'jm_addLineV2_5) (defgeneric jm_addLineV2_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_addLineV2_5 ((this GDPrimitiveDrawingLinesOnly) _x _y _x2 _y2 _thickness)
  (declare (ignorable this _x _y _x2 _y2 _thickness))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_pointList) (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _x _y))
        (jm_add_1 (JR.lexicalField this 'f_pointList) (jm_createXY_2 (JR.lexicalField this 'f_pointFactory) _x2 _y2)))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this GDPrimitiveDrawingLinesOnly) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintXY_3 (call-next-method)))
  (let (_size _point _nextPoint _index)
  (declare (ignorable _size _point _nextPoint _index))
    (block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_colorAnimation) _graphics _x _y)
        (setf _size (jm_size_0 (JR.lexicalField this 'f_pointList)))
        (setf _point nil)
        (setf _nextPoint nil)
        (progn
            (setf _index 1)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _point (jm_get_1 (JR.lexicalField this 'f_pointList) (JR.i32 (- _index 1))))
            (setf _nextPoint (jm_get_1 (JR.lexicalField this 'f_pointList) _index))
            (jm_paint_4 (JR.lexicalField this 'f_linePathAnimation) _graphics _point _nextPoint (JR.lexicalField this 'f_NULL_ALLBINARY_LAYER)))
                (setf _index (JR.i32 (+ _index 2)))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this GDPrimitiveDrawingLinesOnly) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintThreedXYZ_4 (call-next-method)))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDPrimitiveDrawingLinesOnly" "Animation")


(JR.classPackage "GDPrimitiveDrawingLinesOnly" "org.allbinary.game.layer")

