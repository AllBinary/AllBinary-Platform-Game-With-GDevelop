;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.threed.min3d

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PlatformAppShaderResources (JObject)
  ())

(defvar PlatformAppShaderResources.jcell_instance :jnone)
(defun PlatformAppShaderResources.jstatic_instance ()
  (when (eq PlatformAppShaderResources.jcell_instance :jnone) (setf PlatformAppShaderResources.jcell_instance (PlatformAppShaderResources.jnew_0)))
  PlatformAppShaderResources.jcell_instance)
(defun (setf PlatformAppShaderResources.jstatic_instance) (value) (setf PlatformAppShaderResources.jcell_instance value))

(defun PlatformAppShaderResources.jnew_0 ()
  (let ((this (make-instance 'PlatformAppShaderResources)))
    (PlatformAppShaderResources.jinit_0 this)
    this))

(defun PlatformAppShaderResources.jinit_0 (this)
  this)

    
(defun PlatformAppShaderResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PlatformAppShaderResources.jstatic_instance)))))

    
(unless (fboundp 'jm_add_0) (defgeneric jm_add_0 (this)))
(defmethod jm_add_0 ((this PlatformAppShaderResources))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "PlatformAppShaderResources" "org.allbinary.graphics.threed.min3d")

