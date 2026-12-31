;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDInitialVariables (JObject)
  ())

(defvar GDInitialVariables.jcell_instance :jnone)
(defun GDInitialVariables.jstatic_instance ()
  (when (eq GDInitialVariables.jcell_instance :jnone) (setf GDInitialVariables.jcell_instance (GDInitialVariables.jnew_0)))
  GDInitialVariables.jcell_instance)
(defun (setf GDInitialVariables.jstatic_instance) (value) (setf GDInitialVariables.jcell_instance value))

(defun GDInitialVariables.jnew_0 ()
  (let ((this (make-instance 'GDInitialVariables)))
    (GDInitialVariables.jinit_0 this)
    this))

(defun GDInitialVariables.jinit_0 (this)
  this)

    
(defun GDInitialVariables.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDInitialVariables.jstatic_instance)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDInitialVariables))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDInitialVariables" "org.allbinary.game.layout")

