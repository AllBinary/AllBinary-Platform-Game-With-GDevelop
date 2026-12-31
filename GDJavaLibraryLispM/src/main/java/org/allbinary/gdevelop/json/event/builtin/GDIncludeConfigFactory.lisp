;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.event.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDIncludeConfigFactory (JObject)
  ((f_INCLUDE_ALL :initform 0)
   (f_INCLUDE_EVENTS_GROUP :initform 0)))

(defvar GDIncludeConfigFactory.jcell_instance :jnone)
(defun GDIncludeConfigFactory.jstatic_instance ()
  (when (eq GDIncludeConfigFactory.jcell_instance :jnone) (setf GDIncludeConfigFactory.jcell_instance (GDIncludeConfigFactory.jnew_0)))
  GDIncludeConfigFactory.jcell_instance)
(defun (setf GDIncludeConfigFactory.jstatic_instance) (value) (setf GDIncludeConfigFactory.jcell_instance value))

(defun GDIncludeConfigFactory.jnew_0 ()
  (let ((this (make-instance 'GDIncludeConfigFactory)))
    (GDIncludeConfigFactory.jinit_0 this)
    this))

(defun GDIncludeConfigFactory.jinit_0 (this)
    (setf (slot-value this 'f_INCLUDE_ALL) 0)
    (setf (slot-value this 'f_INCLUDE_EVENTS_GROUP) 1)
  this)

    
(defun GDIncludeConfigFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDIncludeConfigFactory.jstatic_instance)))))


(JR.classPackage "GDIncludeConfigFactory" "org.allbinary.gdevelop.json.event.builtin")

