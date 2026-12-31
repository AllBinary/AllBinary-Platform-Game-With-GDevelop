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

(defclass GDGameJ2MEAnimationInterfaceFactoryResourceInitialization (ResourceInitialization)
  ())

    
(defun GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jnew_0 ()
  (let ((this (make-instance 'GDGameJ2MEAnimationInterfaceFactoryResourceInitialization)))
    (GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jinit_0 this)
    this))

(defun GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "ResourceInitialization" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameJ2MEAnimationInterfaceFactoryResourceInitialization))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_add_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jm_createFactory_0))
        (jm_add_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS)))
        (jm_add_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.jnew_0))
        (jm_add_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0)))))
(JR.inheritStatics "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" "ResourceInitialization")


(JR.classPackage "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" "org.allbinary.game.init")

