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

(defclass GDSpriteExtension (JObject)
  ())

(defun GDSpriteExtension.jnew_0 ()
  (let ((this (make-instance 'GDSpriteExtension)))
    (GDSpriteExtension.jinit_0 this)
    this))

(defun GDSpriteExtension.jinit_0 (this)
  this)


(JR.classPackage "GDSpriteExtension" "org.allbinary.gdevelop.extensions.builtin.sprite")

