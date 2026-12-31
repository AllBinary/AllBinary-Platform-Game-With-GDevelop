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
;;;; package org.allbinary.animation.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)
  ())

    
(defun GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 this)
    this))

(defun GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" 1 this "Early OpenGL Image Animations") nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (JR.superCall (quote GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) (function jm_initImageCache_2) this (OpenGLImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let (_features)
  (declare (ignorable _features))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (if (and (and (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_GRAPHICS)) (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_TO_ARRAY_GRAPHICS))) (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))
(JR.inheritStatics "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

