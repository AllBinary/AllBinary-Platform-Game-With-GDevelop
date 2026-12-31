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
;;;; package org.allbinary.android.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TouchButtonAndroidResources (Init)
  ())

(defun TouchButtonAndroidResources.jnew_0 ()
  (let ((this (make-instance 'TouchButtonAndroidResources)))
    (TouchButtonAndroidResources.jinit_0 this)
    this))

(defun TouchButtonAndroidResources.jinit_0 (this)
  (JR.superInit "Init" 0 this)
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this TouchButtonAndroidResources))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "TouchButtonAndroidResources" "Init")


(JR.classPackage "TouchButtonAndroidResources" "org.allbinary.android.input.motion.button")

