;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.project

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDProjectBehavior (JObject)
  ((f_type :initform nil)))

(defvar GDProjectBehavior.jcell_NULL_GDBEHAVIOR :jnone)
(defun GDProjectBehavior.jstatic_NULL_GDBEHAVIOR ()
  (when (eq GDProjectBehavior.jcell_NULL_GDBEHAVIOR :jnone) (setf GDProjectBehavior.jcell_NULL_GDBEHAVIOR (GDProjectBehavior.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
  GDProjectBehavior.jcell_NULL_GDBEHAVIOR)
(defun (setf GDProjectBehavior.jstatic_NULL_GDBEHAVIOR) (value) (setf GDProjectBehavior.jcell_NULL_GDBEHAVIOR value))

    
(defun GDProjectBehavior.jnew_1 (_type)
  (declare (ignorable _type))
  (let ((this (make-instance 'GDProjectBehavior)))
    (GDProjectBehavior.jinit_1 this _type)
    this))

(defun GDProjectBehavior.jinit_1 (this _type)
  (declare (ignorable this _type))
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_type) _type)))
  this)


(JR.classPackage "GDProjectBehavior" "org.allbinary.gdevelop.project")

