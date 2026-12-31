;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDConfig (JObject)
  ((f_fingerControls :initform nil)
   (f_exactText :initform nil)))

(defvar GDConfig.jcell_instance :jnone)
(defun GDConfig.jstatic_instance ()
  (when (eq GDConfig.jcell_instance :jnone) (setf GDConfig.jcell_instance (GDConfig.jnew_0)))
  GDConfig.jcell_instance)
(defun (setf GDConfig.jstatic_instance) (value) (setf GDConfig.jcell_instance value))

(defun GDConfig.jnew_0 ()
  (let ((this (make-instance 'GDConfig)))
    (GDConfig.jinit_0 this)
    this))

(defun GDConfig.jinit_0 (this)
    
    
  this)

    
(defun GDConfig.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDConfig.jstatic_instance)))))

    
(unless (fboundp 'jm_getScale_0) (defgeneric jm_getScale_0 (this)))
(defmethod jm_getScale_0 ((this GDConfig))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn 0.75f0))
            (progn
            (return-from jreturn 1.0f0))))))

    
(unless (fboundp 'jm_getScale2_0) (defgeneric jm_getScale2_0 (this)))
(defmethod jm_getScale2_0 ((this GDConfig))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn 0.75f0))
            (progn
            (return-from jreturn 2.0f0))))))

    
(unless (fboundp 'jm_getInverseScale_0) (defgeneric jm_getInverseScale_0 (this)))
(defmethod jm_getInverseScale_0 ((this GDConfig))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn 1.0f0))
            (progn
            (return-from jreturn 0.75f0))))))

    
(unless (fboundp 'jm_getScaleHack_0) (defgeneric jm_getScaleHack_0 (this)))
(defmethod jm_getScaleHack_0 ((this GDConfig))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (or (SWTUtil.jstatic_isSWT) (AndroidUtil.jm_isAndroid_0))
            (progn
            (return-from jreturn 2))
            (progn
            (return-from jreturn 3))))))

    
(unless (fboundp 'jm_getFontScale_1) (defgeneric jm_getFontScale_1 (this p1)))
(defmethod jm_getFontScale_1 ((this GDConfig) _fontSize)
  (declare (ignorable this _fontSize))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn _fontSize))
            (progn
            (return-from jreturn (/ _fontSize 2.0f0)))))))

    
(unless (fboundp 'jm_getGameScale_3) (defgeneric jm_getGameScale_3 (this p1 p2 p3)))
(defmethod jm_getGameScale_3 ((this GDConfig) _androidScale _htmlScale _j2seScale)
  (declare (ignorable this _androidScale _htmlScale _j2seScale))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn _androidScale))
            (progn
            (if (J2MEUtil.jm_isHTML_0)
                (progn
                (return-from jreturn _htmlScale))
                (progn
                (return-from jreturn _j2seScale))))))))

    
(unless (fboundp 'jm_setFingerControls_1) (defgeneric jm_setFingerControls_1 (this p1)))
(defmethod jm_setFingerControls_1 ((this GDConfig) _fingerControls)
  (declare (ignorable this _fingerControls))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_fingerControls) _fingerControls))))

    
(unless (fboundp 'jm_isFingerControls_0) (defgeneric jm_isFingerControls_0 (this)))
(defmethod jm_isFingerControls_0 ((this GDConfig))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_fingerControls)))))

    
(unless (fboundp 'jm_setExactText_1) (defgeneric jm_setExactText_1 (this p1)))
(defmethod jm_setExactText_1 ((this GDConfig) _exactText)
  (declare (ignorable this _exactText))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_exactText) _exactText))))

    
(unless (fboundp 'jm_getTextScale_1) (defgeneric jm_getTextScale_1 (this p1)))
(defmethod jm_getTextScale_1 ((this GDConfig) _layoutScale)
  (declare (ignorable this _layoutScale))
  (let ()
    (block jreturn
        (return-from jreturn (if (JR.lexicalField this 'f_exactText) 1.0f0 (jm_getScaleThreed_1 this _layoutScale))))))

    
(unless (fboundp 'jm_getScaleThreed_1) (defgeneric jm_getScaleThreed_1 (this p1)))
(defmethod jm_getScaleThreed_1 ((this GDConfig) _layoutScale)
  (declare (ignorable this _layoutScale))
  (let (_features _openGLFeatureFactory _isThreed)
  (declare (ignorable _features _openGLFeatureFactory _isThreed))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf _isThreed nil)
        (if (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D)))
            (progn
            (setf _isThreed t)))
        (if (and (AndroidUtil.jm_isAndroid_0) _isThreed)
            (progn
            (return-from jreturn _layoutScale))
            (progn
            (return-from jreturn 1.0f0))))))


(JR.classPackage "GDConfig" "org.allbinary.game.layout")

