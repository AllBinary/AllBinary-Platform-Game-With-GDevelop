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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameLayerStrings (JObject)
  ((f_ADD_FORCE_AL :initform nil)
   (f_LENGTH :initform nil)
   (f_MULTIPLE_TIMES :initform nil)))

(defvar GDGameLayerStrings.jcell_instance :jnone)
(defun GDGameLayerStrings.jstatic_instance ()
  (when (eq GDGameLayerStrings.jcell_instance :jnone) (setf GDGameLayerStrings.jcell_instance (GDGameLayerStrings.jnew_0)))
  GDGameLayerStrings.jcell_instance)
(defun (setf GDGameLayerStrings.jstatic_instance) (value) (setf GDGameLayerStrings.jcell_instance value))

(defun GDGameLayerStrings.jnew_0 ()
  (let ((this (make-instance 'GDGameLayerStrings)))
    (GDGameLayerStrings.jinit_0 this)
    this))

(defun GDGameLayerStrings.jinit_0 (this)
    (setf (slot-value this 'f_ADD_FORCE_AL) "AddForceUsingPolarCoordinates")
    (setf (slot-value this 'f_LENGTH) "length: ")
    (setf (slot-value this 'f_MULTIPLE_TIMES) "Attempting to add to cache more than 1 time: ")
  this)

    
(defun GDGameLayerStrings.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameLayerStrings.jstatic_instance)))))


(JR.classPackage "GDGameLayerStrings" "org.allbinary.game.layer")

