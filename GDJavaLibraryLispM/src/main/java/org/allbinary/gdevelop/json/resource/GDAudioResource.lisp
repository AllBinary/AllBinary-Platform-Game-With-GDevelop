;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDAudioResource (GDResource)
  ((f_preloadAsSound :initform nil)
   (f_preloadAsMusic :initform nil)))

    
(defun GDAudioResource.jnew_2 (_kind _jsonObject)
  (declare (ignorable _kind _jsonObject))
  (let ((this (make-instance 'GDAudioResource)))
    (GDAudioResource.jinit_2 this _kind _jsonObject)
    this))

(defun GDAudioResource.jinit_2 (this _kind _jsonObject)
  (declare (ignorable this _kind _jsonObject))
  (let (_gdProjectStrings)
  (declare (ignorable _gdProjectStrings))
    (block jreturn
        (progn (JR.superInit "GDResource" 2 this _kind _jsonObject)
    
     nil)
        (setf _gdProjectStrings (GDProjectStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_preloadAsSound) (and (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_PRELOAD_AS_SOUND)) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_PRELOAD_AS_SOUND))))
        (setf (JR.lexicalField this 'f_preloadAsMusic) (and (jm_has_1 _jsonObject (slot-value _gdProjectStrings 'f_PRELOAD_AS_MUSIC)) (jm_getBoolean_1 _jsonObject (slot-value _gdProjectStrings 'f_PRELOAD_AS_MUSIC))))))
  this)
(JR.inheritStatics "GDAudioResource" "GDResource")


(JR.classPackage "GDAudioResource" "org.allbinary.gdevelop.json.resource")

