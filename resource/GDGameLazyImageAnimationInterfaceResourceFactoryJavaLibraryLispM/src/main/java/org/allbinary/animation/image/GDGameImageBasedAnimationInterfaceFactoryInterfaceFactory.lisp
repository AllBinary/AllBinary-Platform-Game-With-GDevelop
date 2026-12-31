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

(defclass GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
  ())

(defvar GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS :jnone)
(defun GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS ()
  (when (eq GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS :jnone) (setf GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS "Image Animations"))
  GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS)
(defun (setf GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jstatic_DEFAULT_IMAGE_ANIMATIONS) (value) (setf GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jcell_DEFAULT_IMAGE_ANIMATIONS value))

    
(defun GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory)))
    (GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 this _name)
    this))

(defun GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jinit_1 (this _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseResourceAnimationInterfaceFactoryInterfaceFactory" 4 this _name (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)) (jm_createHashtable_0 (StdUtil.jm_getInstance_0))) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (jm_initImageCache_2 this (ImageCacheFactory.jm_getInstance_0) _level))))

    
(unless (fboundp 'jm_initImageCache_2) (defgeneric jm_initImageCache_2 (this p1 p2)))
(defmethod jm_initImageCache_2 ((this GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) _imageCache _level)
  (declare (ignorable this _imageCache _level))
  (when (and _imageCache (next-method-p) (find-class 'ImageCache nil) (not (typep _imageCache 'ImageCache))) (return-from jm_initImageCache_2 (call-next-method)))
  (let (_portion _loadingString _index _progressCanvas)
  (declare (ignorable _portion _loadingString _index _progressCanvas))
    (block jreturn
        (if (jm_isInitialized_0 this)
            (progn
            (return-from jreturn)))
        (setf _portion 120)
        (setf _loadingString (JR.concat (jm_toString_0 this) " Loading: "))
        (setf _index 0)
        (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_addNormalPortion_2 _progressCanvas _portion (JR.concat _loadingString (JR.str (prog1 _index (setf _index (JR.i32 (+ _index 1)))))))
        (jm_addRectangles_0 this)
        (jm_addNormalPortion_2 _progressCanvas _portion (JR.concat _loadingString (JR.str (prog1 _index (setf _index (JR.i32 (+ _index 1)))))))
        (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_init_1) this _level))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (defgeneric jm_isLoadingLevel_1 (this p1)))
(defmethod jm_isLoadingLevel_1 ((this GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (and (> _level 0) (< _level (JR.i32 (- (Integer.jstatic_MAX_VALUE) 100))))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn (JR.superCall (quote BaseResourceAnimationInterfaceFactoryInterfaceFactory) (function jm_isLoadingLevel_1) this _level)))))))

    
(unless (fboundp 'jm_isFeature_0) (defgeneric jm_isFeature_0 (this)))
(defmethod jm_isFeature_0 ((this GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory))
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

    
(unless (fboundp 'jm_addRectangles_0) (defgeneric jm_addRectangles_0 (this)))
(defmethod jm_addRectangles_0 ((this GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "BaseResourceAnimationInterfaceFactoryInterfaceFactory")


(JR.classPackage "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "org.allbinary.animation.image")

