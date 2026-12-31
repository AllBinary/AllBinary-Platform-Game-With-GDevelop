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

(defclass GDTileMapObject (GDObject)
  ((f_content :initform nil)))

    
(defun GDTileMapObject.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDTileMapObject)))
    (GDTileMapObject.jinit_2 this _type _jsonObject)
    this))

(defun GDTileMapObject.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_projectStrings _contentJSONObject)
  (declare (ignorable _projectStrings _contentJSONObject))
    (block jreturn
        (progn (JR.superInit "GDObject" 2 this _type _jsonObject)
     nil)
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))
        (setf _contentJSONObject (jm_getJSONObject_1 _jsonObject (slot-value _projectStrings 'f_CONTENT)))
        (setf (JR.lexicalField this 'f_content) (GDContent.jnew_1 _contentJSONObject))))
  this)
(JR.inheritStatics "GDTileMapObject" "GDObject")


(JR.classPackage "GDTileMapObject" "org.allbinary.gdevelop.extensions.builtin.sprite")

