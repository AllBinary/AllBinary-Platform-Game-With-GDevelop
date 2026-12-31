;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDPlatformExtension (GDBehaviorMetadata)
  ((f_NAMESPACE_SEP :initform nil)))

(defvar GDPlatformExtension.jcell_instance :jnone)
(defun GDPlatformExtension.jstatic_instance ()
  (when (eq GDPlatformExtension.jcell_instance :jnone) (setf GDPlatformExtension.jcell_instance (GDPlatformExtension.jnew_0)))
  GDPlatformExtension.jcell_instance)
(defun (setf GDPlatformExtension.jstatic_instance) (value) (setf GDPlatformExtension.jcell_instance value))

    
(defun GDPlatformExtension.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDPlatformExtension.jstatic_instance)))))

    
(defun GDPlatformExtension.jnew_0 ()
  (let ((this (make-instance 'GDPlatformExtension)))
    (GDPlatformExtension.jinit_0 this)
    this))

(defun GDPlatformExtension.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDBehaviorMetadata" 10 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (GDProjectBehavior.jstatic_NULL_GDBEHAVIOR) (GDProjectBehaviorsSharedData.jstatic_NULL_GDBEHAVIORSHAREDDATA))
    (setf (slot-value this 'f_NAMESPACE_SEP) "::") nil)))
  this)
(JR.inheritStatics "GDPlatformExtension" "GDBehaviorMetadata")


(JR.classPackage "GDPlatformExtension" "org.allbinary.gdevelop.extensions")

