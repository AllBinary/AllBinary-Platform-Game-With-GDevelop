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

(defclass GDSprite (JObject)
  ((f_hasCustomCollisionMask :initform nil)
   (f_imageAsString :initform nil)
   (f_pointList :initform nil)
   (f_originPoint :initform nil)
   (f_centerPoint :initform nil)
   (f_polygon2dList :initform nil)))

    
(defun GDSprite.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDSprite)))
    (GDSprite.jinit_1 this _jsonObject)
    this))

(defun GDSprite.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    (setf (slot-value this 'f_pointList) (BasicArrayListD.jnew_0))
    
    
    (setf (slot-value this 'f_polygon2dList) (BasicArrayListD.jnew_0))
  (let (_projectStrings _jsonArray _size _index _polygon2dJSONArray _size2)
  (declare (ignorable _projectStrings _jsonArray _size _index _polygon2dJSONArray _size2))
    (block jreturn
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_hasCustomCollisionMask) (jm_getBoolean_1 _jsonObject (slot-value _projectStrings 'f_HAS_CUSTOM_COLLISION_MASK)))
        (setf (JR.lexicalField this 'f_imageAsString) (jm_getString_1 _jsonObject (slot-value _projectStrings 'f_IMAGE)))
        (setf _jsonArray (jm_getJSONArray_1 _jsonObject (slot-value _projectStrings 'f_POINTS)))
        (setf _size (jm_length_0 _jsonArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_pointList) (GDPoint.jnew_1 (jm_getJSONObject_1 _jsonArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (JR.lexicalField this 'f_originPoint) (GDPoint.jnew_1 (jm_getJSONObject_1 _jsonObject (slot-value _projectStrings 'f_ORIGIN_POINTS))))
        (setf (JR.lexicalField this 'f_centerPoint) (GDPoint.jnew_1 (jm_getJSONObject_1 _jsonObject (slot-value _projectStrings 'f_CENTER_POINTS))))
        (setf _polygon2dJSONArray (jm_getJSONArray_1 _jsonObject (slot-value _projectStrings 'f_CUSTOM_COLLISION_MASK)))
        (setf _size2 (jm_length_0 _polygon2dJSONArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size2) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_polygon2dList) (GDPolygon2d.jnew_1 (jm_getJSONArray_1 _polygon2dJSONArray _index))))
                (setf _index (JR.i32 (+ _index 1))))))))
  this)


(JR.classPackage "GDSprite" "org.allbinary.gdevelop.extensions.builtin.sprite")

