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
;;;; package org.allbinary.game.layer.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDFormInputProcessor (JObject)
  ())

(defvar GDFormInputProcessor.jcell_instance :jnone)
(defun GDFormInputProcessor.jstatic_instance ()
  (when (eq GDFormInputProcessor.jcell_instance :jnone) (setf GDFormInputProcessor.jcell_instance (GDFormInputProcessor.jnew_0)))
  GDFormInputProcessor.jcell_instance)
(defun (setf GDFormInputProcessor.jstatic_instance) (value) (setf GDFormInputProcessor.jcell_instance value))

(defvar GDFormInputProcessor.jcell_gdForm :jnone)
(defun GDFormInputProcessor.jstatic_gdForm ()
  (when (eq GDFormInputProcessor.jcell_gdForm :jnone) (setf GDFormInputProcessor.jcell_gdForm (GDForm.jnew_0)))
  GDFormInputProcessor.jcell_gdForm)
(defun (setf GDFormInputProcessor.jstatic_gdForm) (value) (setf GDFormInputProcessor.jcell_gdForm value))

(defun GDFormInputProcessor.jnew_0 ()
  (let ((this (make-instance 'GDFormInputProcessor)))
    (GDFormInputProcessor.jinit_0 this)
    this))

(defun GDFormInputProcessor.jinit_0 (this)
  this)

    
(defun GDFormInputProcessor.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDFormInputProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_append_1) (defgeneric jm_append_1 (this p1)))
(defmethod jm_append_1 ((this GDFormInputProcessor) _gdFormInput)
  (declare (ignorable this _gdFormInput))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GDFormInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GDFormInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDFormInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDFormInputProcessor" "org.allbinary.game.layer.form")

