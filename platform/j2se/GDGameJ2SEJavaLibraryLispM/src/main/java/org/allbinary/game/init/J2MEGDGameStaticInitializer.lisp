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

(defclass J2MEGDGameStaticInitializer (GDGameStaticInitializer)
  ())

    
(defun J2MEGDGameStaticInitializer.jnew_2 (_resourceInitializationArray _portion)
  (declare (ignorable _resourceInitializationArray _portion))
  (let ((this (make-instance 'J2MEGDGameStaticInitializer)))
    (J2MEGDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
    this))

(defun J2MEGDGameStaticInitializer.jinit_2 (this _resourceInitializationArray _portion)
  (declare (ignorable this _resourceInitializationArray _portion))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDGameStaticInitializer" 2 this _resourceInitializationArray _portion) nil)))
  this)

    
(unless (fboundp 'jm_initFeatureResources_0) (defgeneric jm_initFeatureResources_0 (this)))
(defmethod jm_initFeatureResources_0 ((this J2MEGDGameStaticInitializer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_add_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS))))))
(JR.inheritStatics "J2MEGDGameStaticInitializer" "GDGameStaticInitializer")


(JR.classPackage "J2MEGDGameStaticInitializer" "org.allbinary.game.init")

