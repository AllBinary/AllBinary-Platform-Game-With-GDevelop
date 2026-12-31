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

(defclass GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ())

(defvar GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS :jnone)
(defun GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS ()
  (when (eq GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS :jnone) (setf GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS "Early Image Animations"))
  GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS)
(defun (setf GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_EARLY_IMAGE_ANIMATIONS) (value) (setf GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_EARLY_IMAGE_ANIMATIONS value))

    
(defun GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
    this))

(defun GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 (this _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this _name (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0))) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (jm_initImageCache_2 this (ImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_initImageCache_2) (defgeneric jm_initImageCache_2 (this p1 p2)))
(defmethod jm_initImageCache_2 ((this GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache _level)
  (declare (ignorable this _imageCache _level))
  (when (and _imageCache (next-method-p) (find-class 'ImageCache nil) (not (typep _imageCache 'ImageCache))) (return-from jm_initImageCache_2 (call-next-method)))
  (let ()
    (block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (return-from jreturn)))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this _level))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let (_features)
  (declare (ignorable _features))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (if (and (and (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_GRAPHICS)) (jm_isFeature_1 _features (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_IMAGE_TO_ARRAY_GRAPHICS))) (not (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (defgeneric jm_isLoadingLevel_1 (this p1)))
(defmethod jm_isLoadingLevel_1 ((this GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (= _level (jm_getLevel_0 (slot-value (ResourceLoadingLevelFactory.jm_getInstance_0) 'f_LOAD_EARLY)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_isLoadingLevel_1) this _level)))))))

    
(unless (fboundp 'jm_addRectangles_0) (defgeneric jm_addRectangles_0 (this)))
(defmethod jm_addRectangles_0 ((this GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

