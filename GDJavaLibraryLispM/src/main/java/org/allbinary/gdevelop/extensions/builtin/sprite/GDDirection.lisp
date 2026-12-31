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

(defclass GDDirection (JObject)
  ((f_logUtil :initform nil)
   (f_looping :initform nil)
   (f_timeBetweenFrames :initform 0)
   (f_spriteList :initform nil)))

    
(defun GDDirection.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDDirection)))
    (GDDirection.jinit_1 this _jsonObject)
    this))

(defun GDDirection.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_spriteList) (BasicArrayListD.jnew_0))
  (let (_projectStrings _jsonArray _size _index)
  (declare (ignorable _projectStrings _jsonArray _size _index))
    (block jreturn
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_looping) (jm_getBoolean_1 _jsonObject (slot-value _projectStrings 'f_LOOPING)))
        (setf (JR.lexicalField this 'f_timeBetweenFrames) (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_TIME_BETWEEN_FRAMES)))
        (setf _jsonArray (jm_getJSONArray_1 _jsonObject (slot-value _projectStrings 'f_SPRITES)))
        (setf _size (jm_length_0 _jsonArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_spriteList) (GDSprite.jnew_1 (jm_getJSONObject_1 _jsonArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDDirection" "org.allbinary.gdevelop.extensions.builtin.sprite")

