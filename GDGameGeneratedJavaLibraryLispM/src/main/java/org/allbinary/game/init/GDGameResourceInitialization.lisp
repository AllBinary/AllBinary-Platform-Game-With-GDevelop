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
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameResourceInitialization (ResourceInitialization)
  ())

    
(defun GDGameResourceInitialization.jnew_0 ()
  (let ((this (make-instance 'GDGameResourceInitialization)))
    (GDGameResourceInitialization.jinit_0 this)
    this))

(defun GDGameResourceInitialization.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "ResourceInitialization" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameResourceInitialization))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote ResourceInitialization) (function jm_init_0) this))))
(JR.inheritStatics "GDGameResourceInitialization" "ResourceInitialization")


(JR.classPackage "GDGameResourceInitialization" "org.allbinary.game.init")

