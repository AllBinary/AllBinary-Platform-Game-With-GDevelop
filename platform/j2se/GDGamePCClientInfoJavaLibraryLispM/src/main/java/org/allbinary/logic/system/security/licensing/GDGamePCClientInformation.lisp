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
;;;; package org.allbinary.logic.system.security.licensing

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGamePCClientInformation (AbeClientInformation)
  ())

(defvar GDGamePCClientInformation.jcell_instance :jnone)
(defun GDGamePCClientInformation.jstatic_instance ()
  (when (eq GDGamePCClientInformation.jcell_instance :jnone) (setf GDGamePCClientInformation.jcell_instance (GDGamePCClientInformation.jnew_0)))
  GDGamePCClientInformation.jcell_instance)
(defun (setf GDGamePCClientInformation.jstatic_instance) (value) (setf GDGamePCClientInformation.jcell_instance value))

(defvar GDGamePCClientInformation.jcell_PC_DESC :jnone)
(defun GDGamePCClientInformation.jstatic_PC_DESC ()
  (when (eq GDGamePCClientInformation.jcell_PC_DESC :jnone) (setf GDGamePCClientInformation.jcell_PC_DESC "PC"))
  GDGamePCClientInformation.jcell_PC_DESC)
(defun (setf GDGamePCClientInformation.jstatic_PC_DESC) (value) (setf GDGamePCClientInformation.jcell_PC_DESC value))

    
(defun GDGamePCClientInformation.jnew_0 ()
  (let ((this (make-instance 'GDGamePCClientInformation)))
    (GDGamePCClientInformation.jinit_0 this)
    this))

(defun GDGamePCClientInformation.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "AbeClientInformation" 4 this (JR.concat (jm_getName_0 (GDGameSoftwareInfo.jm_getInstance_0)) (GDGamePCClientInformation.jstatic_PC_DESC)) (jm_getVersion_0 (GDGameSoftwareInfo.jm_getInstance_0)) (JR.concat (JR.concat (JR.concat (jm_getName_0 (GDGameSoftwareInfo.jm_getInstance_0)) (GDGamePCClientInformation.jstatic_PC_DESC)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_getVersion_0 (GDGameSoftwareInfo.jm_getInstance_0))) (jm_toShortString_0 (GDGameSoftwareInfo.jm_getInstance_0))) nil)))
  this)
(JR.inheritStatics "GDGamePCClientInformation" "AbeClientInformation")


(JR.classPackage "GDGamePCClientInformation" "org.allbinary.logic.system.security.licensing")

