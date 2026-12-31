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

(defclass GDPolygon2d (JObject)
  ((f_pointList :initform nil)))

    
(defun GDPolygon2d.jnew_1 (_jsonArray)
  (declare (ignorable _jsonArray))
  (let ((this (make-instance 'GDPolygon2d)))
    (GDPolygon2d.jinit_1 this _jsonArray)
    this))

(defun GDPolygon2d.jinit_1 (this _jsonArray)
  (declare (ignorable this _jsonArray))
    (setf (slot-value this 'f_pointList) (BasicArrayListD.jnew_0))
  (let (_pointFactory _projectStrings _size _jsonObject _index)
  (declare (ignorable _pointFactory _projectStrings _size _jsonObject _index))
    (block jreturn
        (setf _pointFactory (PointFactory.jm_getInstance_0))
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _size (jm_length_0 _jsonArray))
        (setf _jsonObject nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _jsonObject (jm_getJSONObject_1 _jsonArray _index))
            (jm_add_1 (JR.lexicalField this 'f_pointList) (jm_createXY_2 _pointFactory (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_X)) (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_Y)))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDPolygon2d" "org.allbinary.gdevelop.extensions.builtin.sprite")

