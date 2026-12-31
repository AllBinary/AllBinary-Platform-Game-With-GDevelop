;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDCamera (JObject)
  ((f_defaultSize :initform nil)
   (f_defaultViewport :initform nil)
   (f_x1 :initform 0.0d0)
   (f_y1 :initform 0.0d0)
   (f_x2 :initform 0.0d0)
   (f_y2 :initform 0.0d0)
   (f_width :initform 0.0d0)
   (f_height :initform 0.0d0)))

    
(defun GDCamera.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDCamera)))
    (GDCamera.jinit_1 this _jsonObject)
    this))

(defun GDCamera.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    
    
    
    
    
    
    
    
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_defaultSize) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_DEFAULT_SIZE)))
        (setf (JR.lexicalField this 'f_defaultViewport) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_DEFAULT_VIEWPORT)))
        (setf (JR.lexicalField this 'f_width) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_WIDTH)))
        (setf (JR.lexicalField this 'f_height) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_HEIGHT)))
        (setf (JR.lexicalField this 'f_x1) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_VIEWPORT_LEFT)))
        (setf (JR.lexicalField this 'f_y1) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_VIEWPORT_TOP)))
        (setf (JR.lexicalField this 'f_x2) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_VIEWPORT_RIGHT)))
        (setf (JR.lexicalField this 'f_y2) (jm_getDouble_1 _jsonObject (slot-value _gdProjectStrings 'f_VIEWPORT_BOTTOM)))))
  this)


(JR.classPackage "GDCamera" "org.allbinary.gdevelop.json")

