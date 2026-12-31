;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions.builtin.sprite

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSpriteObject (GDObject)
  ((f_animationList :initform nil)))

    
(defun GDSpriteObject.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDSpriteObject)))
    (GDSpriteObject.jinit_2 this _type _jsonObject)
    this))

(defun GDSpriteObject.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_projectStrings _jsonArray _size _index)
  (declare (ignorable _projectStrings _jsonArray _size _index))
    (block jreturn
        (progn (JR.superInit "GDObject" 2 this _type _jsonObject)
    (setf (slot-value this 'f_animationList) (BasicArrayListD.jnew_0)) nil)
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _jsonArray (jm_getJSONArray_1 _jsonObject (slot-value _projectStrings 'f_ANIMATIONS)))
        (setf _size (jm_length_0 _jsonArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_animationList) (GDAnimation.jnew_1 (jm_getJSONObject_1 _jsonArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)
(JR.inheritStatics "GDSpriteObject" "GDObject")


(JR.classPackage "GDSpriteObject" "org.allbinary.gdevelop.extensions.builtin.sprite")

