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

;Similar to Slider
(defclass ScrollBarAnimation (IndexedAnimation)
  ((f_animationInterfaceArray :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_dy :initform 0)
   (f_value :initform 0)
   (f_hasFocus :initform nil)))

    
(defun ScrollBarAnimation.jnew_4 (_animationInterfaceArray _width _height _animationBehavior)
  (declare (ignorable _animationInterfaceArray _width _height _animationBehavior))
  (let ((this (make-instance 'ScrollBarAnimation)))
    (ScrollBarAnimation.jinit_4 this _animationInterfaceArray _width _height _animationBehavior)
    this))

(defun ScrollBarAnimation.jinit_4 (this _animationInterfaceArray _width _height _animationBehavior)
  (declare (ignorable this _animationInterfaceArray _width _height _animationBehavior))
  (let ()
    (block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this _animationBehavior)
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_animationInterfaceArray) _animationInterfaceArray)
        (setf (JR.lexicalField this 'f_dy) (jm_getDy_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 3)))
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)))
  this)

    
(unless (fboundp 'jm_dxhack_0) (defgeneric jm_dxhack_0 (this)))
(defmethod jm_dxhack_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            (return-from jreturn (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_height) 2)) 3)))
            (progn
            (return-from jreturn (JR.lexicalField this 'f_height)))))))

    
(unless (fboundp 'jm_setFrame_1) (defgeneric jm_setFrame_1 (this p1)))
(defmethod jm_setFrame_1 ((this ScrollBarAnimation) _frameIndex)
  (declare (ignorable this _frameIndex))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) _index) _frameIndex))))))))

    
(unless (fboundp 'jm_getFrame_0) (defgeneric jm_getFrame_0 (this)))
(defmethod jm_getFrame_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getSize_0) (defgeneric jm_getSize_0 (this)))
(defmethod jm_getSize_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_previousFrame_0) (defgeneric jm_previousFrame_0 (this)))
(defmethod jm_previousFrame_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_previousFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) _index)))))))))

    
(unless (fboundp 'jm_setSequence_1) (defgeneric jm_setSequence_1 (this p1)))
(defmethod jm_setSequence_1 ((this ScrollBarAnimation) _sequence)
  (declare (ignorable this _sequence))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (defgeneric jm_getSequence_0 (this)))
(defmethod jm_getSequence_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_nextFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) _index)))))))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this ScrollBarAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (JR.lexicalField this 'f_animationInterfaceArray)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_paintXY_3 (aref (JR.lexicalField this 'f_animationInterfaceArray) _index) _graphics _x _y))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this ScrollBarAnimation) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (JR.lexicalField this 'f_animationInterfaceArray)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_paintThreedXYZ_4 (aref (JR.lexicalField this 'f_animationInterfaceArray) _index) _graphics _x _y _z))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_getAnimationInterfaceArray_0) (defgeneric jm_getAnimationInterfaceArray_0 (this)))
(defmethod jm_getAnimationInterfaceArray_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_animationInterfaceArray)))))

    
(unless (fboundp 'jm_setAnimationInterfaceArray_1) (defgeneric jm_setAnimationInterfaceArray_1 (this p1)))
(defmethod jm_setAnimationInterfaceArray_1 ((this ScrollBarAnimation) _animationInterfaceArray)
  (declare (ignorable this _animationInterfaceArray))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_animationInterfaceArray) _animationInterfaceArray))))

    
(unless (fboundp 'jm_setValue_1) (defgeneric jm_setValue_1 (this p1)))
(defmethod jm_setValue_1 ((this ScrollBarAnimation) _value)
  (declare (ignorable this _value))
  (let (_newDy)
  (declare (ignorable _newDy))
    (block jreturn
        (if (and (>= _value 0) (< _value 101))
            (progn
            (setf (JR.lexicalField this 'f_value) _value)
            (setf _newDy (JR.i32 (+ (JR.lexicalField this 'f_dy) (JR.idiv (JR.i32 (* _value (JR.lexicalField this 'f_height))) 100))))
            (jm_setDy_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) 3) _newDy))))))

    
(unless (fboundp 'jm_setValue2_1) (defgeneric jm_setValue2_1 (this p1)))
(defmethod jm_setValue2_1 ((this ScrollBarAnimation) _thumbY)
  (declare (ignorable this _thumbY))
  (let (_usedThumbX _maxY _value)
  (declare (ignorable _usedThumbX _maxY _value))
    (block jreturn
        (setf _usedThumbX _thumbY)
        (setf _maxY (JR.lexicalField this 'f_height))
        (if (and (>= _thumbY (JR.lexicalField this 'f_dy)) (< _thumbY (JR.i32 (+ (JR.lexicalField this 'f_dy) (JR.lexicalField this 'f_height)))))
            (progn
            nil)
            (if (< _thumbY 0)
            (progn
            (setf _usedThumbX 0))
            (if (> _thumbY _maxY)
            (progn
            (setf _usedThumbX _maxY)))))
        (setf _value (JR.idiv (JR.i32 (* 100 _usedThumbX)) (JR.lexicalField this 'f_height)))
        (if (> _value 100)
            (progn
            (setf _value 100)))
        (jm_setValue_1 this _value))))

    
(unless (fboundp 'jm_getThumbDy_0) (defgeneric jm_getThumbDy_0 (this)))
(defmethod jm_getThumbDy_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getDy_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 3))))))

    
(unless (fboundp 'jm_getThumbHeight_0) (defgeneric jm_getThumbHeight_0 (this)))
(defmethod jm_getThumbHeight_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getHeight_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 3))))))

    
(unless (fboundp 'jm_getValue_0) (defgeneric jm_getValue_0 (this)))
(defmethod jm_getValue_0 ((this ScrollBarAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_setFocus_1) (defgeneric jm_setFocus_1 (this p1)))
(defmethod jm_setFocus_1 ((this ScrollBarAnimation) _hasFocus)
  (declare (ignorable this _hasFocus))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_hasFocus) _hasFocus))))
(JR.inheritStatics "ScrollBarAnimation" "IndexedAnimation")


(JR.classPackage "ScrollBarAnimation" "org.allbinary.animation.compound")

