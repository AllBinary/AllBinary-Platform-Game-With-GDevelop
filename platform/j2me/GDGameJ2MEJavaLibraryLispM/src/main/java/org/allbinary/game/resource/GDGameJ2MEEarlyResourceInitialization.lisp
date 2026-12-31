;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.game.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameJ2MEEarlyResourceInitialization (ResourceInitialization)
  ())

(defun GDGameJ2MEEarlyResourceInitialization.jnew_0 ()
  (let ((this (make-instance 'GDGameJ2MEEarlyResourceInitialization)))
    (GDGameJ2MEEarlyResourceInitialization.jinit_0 this)
    this))

(defun GDGameJ2MEEarlyResourceInitialization.jinit_0 (this)
  (JR.superInit "ResourceInitialization" 0 this)
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameJ2MEEarlyResourceInitialization))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote ResourceInitialization) (function jm_init_0) this))))
(JR.inheritStatics "GDGameJ2MEEarlyResourceInitialization" "ResourceInitialization")


(JR.classPackage "GDGameJ2MEEarlyResourceInitialization" "org.allbinary.game.resource")

