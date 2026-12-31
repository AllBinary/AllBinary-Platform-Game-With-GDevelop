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

(defclass GDProjectBehaviorsSharedData (JObject)
  ((f_type :initform nil)))

(defvar GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA :jnone)
(defun GDProjectBehaviorsSharedData.jstatic_NULL_GDBEHAVIORSHAREDDATA ()
  (when (eq GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA :jnone) (setf GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA (GDProjectBehaviorsSharedData.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
  GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA)
(defun (setf GDProjectBehaviorsSharedData.jstatic_NULL_GDBEHAVIORSHAREDDATA) (value) (setf GDProjectBehaviorsSharedData.jcell_NULL_GDBEHAVIORSHAREDDATA value))

    
(defun GDProjectBehaviorsSharedData.jnew_1 (_type)
  (declare (ignorable _type))
  (let ((this (make-instance 'GDProjectBehaviorsSharedData)))
    (GDProjectBehaviorsSharedData.jinit_1 this _type)
    this))

(defun GDProjectBehaviorsSharedData.jinit_1 (this _type)
  (declare (ignorable this _type))
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_type) _type)))
  this)


(JR.classPackage "GDProjectBehaviorsSharedData" "org.allbinary.gdevelop.project")

