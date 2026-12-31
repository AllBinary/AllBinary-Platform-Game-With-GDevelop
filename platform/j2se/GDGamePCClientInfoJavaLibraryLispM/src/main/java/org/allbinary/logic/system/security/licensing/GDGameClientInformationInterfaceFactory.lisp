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

(defclass GDGameClientInformationInterfaceFactory (ClientInformationFactory)
  ())

(defvar GDGameClientInformationInterfaceFactory.jcell_instance :jnone)
(defun GDGameClientInformationInterfaceFactory.jstatic_instance ()
  (when (eq GDGameClientInformationInterfaceFactory.jcell_instance :jnone) (setf GDGameClientInformationInterfaceFactory.jcell_instance (GDGameClientInformationInterfaceFactory.jnew_0)))
  GDGameClientInformationInterfaceFactory.jcell_instance)
(defun (setf GDGameClientInformationInterfaceFactory.jstatic_instance) (value) (setf GDGameClientInformationInterfaceFactory.jcell_instance value))

(defun GDGameClientInformationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'GDGameClientInformationInterfaceFactory)))
    (GDGameClientInformationInterfaceFactory.jinit_0 this)
    this))

(defun GDGameClientInformationInterfaceFactory.jinit_0 (this)
  (JR.superInit "ClientInformationFactory" 0 this)
  this)

    
(defun GDGameClientInformationInterfaceFactory.jm_getFactoryInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameClientInformationInterfaceFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstance_0) (defgeneric jm_getInstance_0 (this)))
(defmethod jm_getInstance_0 ((this GDGameClientInformationInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDGamePCClientInformation.jstatic_instance)))))
(JR.inheritStatics "GDGameClientInformationInterfaceFactory" "ClientInformationFactory")


(JR.classPackage "GDGameClientInformationInterfaceFactory" "org.allbinary.logic.system.security.licensing")

