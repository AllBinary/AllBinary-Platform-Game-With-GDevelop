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

(defclass GDPoint (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_automatic :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)))

    
(defun GDPoint.jnew_1 (_jsonObject)
  (declare (ignorable _jsonObject))
  (let ((this (make-instance 'GDPoint)))
    (GDPoint.jinit_1 this _jsonObject)
    this))

(defun GDPoint.jinit_1 (this _jsonObject)
  (declare (ignorable this _jsonObject))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let (_projectStrings _automatic)
  (declare (ignorable _projectStrings _automatic))
    (block jreturn
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_getString_1 _jsonObject (slot-value _projectStrings 'f_NAME)))
        (setf _automatic nil)
        (if (jm_has_1 _jsonObject (slot-value _projectStrings 'f_AUTOMATIC))
            (progn
            (setf _automatic (jm_getBoolean_1 _jsonObject (slot-value _projectStrings 'f_AUTOMATIC)))))
        (setf (JR.lexicalField this 'f_automatic) _automatic)
        (setf (JR.lexicalField this 'f_x) (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_X)))
        (setf (JR.lexicalField this 'f_y) (jm_getInt_1 _jsonObject (slot-value _projectStrings 'f_Y)))))
  this)


(JR.classPackage "GDPoint" "org.allbinary.gdevelop.extensions.builtin.sprite")

