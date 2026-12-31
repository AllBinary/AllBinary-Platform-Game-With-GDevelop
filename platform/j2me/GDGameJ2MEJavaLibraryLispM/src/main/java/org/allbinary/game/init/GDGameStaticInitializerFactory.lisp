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

(defclass GDGameStaticInitializerFactory (BasicBuildGameInitializerFactory)
  ())

(defvar GDGameStaticInitializerFactory.jcell_STATIC :jnone)
(defun GDGameStaticInitializerFactory.jstatic_STATIC ()
  (when (eq GDGameStaticInitializerFactory.jcell_STATIC :jnone) (setf GDGameStaticInitializerFactory.jcell_STATIC (J2MEGDGameStaticInitializer.jnew_2 (vector (GDGameJ2MEEarlyResourceInitialization.jnew_0) (GDGameResourceInitialization.jnew_0) (GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.jnew_0) (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jnew_0)) 15)))
  GDGameStaticInitializerFactory.jcell_STATIC)
(defun (setf GDGameStaticInitializerFactory.jstatic_STATIC) (value) (setf GDGameStaticInitializerFactory.jcell_STATIC value))

(defun GDGameStaticInitializerFactory.jnew_0 ()
  (let ((this (make-instance 'GDGameStaticInitializerFactory)))
    (GDGameStaticInitializerFactory.jinit_0 this)
    this))

(defun GDGameStaticInitializerFactory.jinit_0 (this)
  (JR.superInit "BasicBuildGameInitializerFactory" 0 this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (defgeneric jm_getInstance_0 (this)))
(defmethod jm_getInstance_0 ((this GDGameStaticInitializerFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameStaticInitializerFactory.jstatic_STATIC)))))
(JR.inheritStatics "GDGameStaticInitializerFactory" "BasicBuildGameInitializerFactory")


(JR.classPackage "GDGameStaticInitializerFactory" "org.allbinary.game.init")

