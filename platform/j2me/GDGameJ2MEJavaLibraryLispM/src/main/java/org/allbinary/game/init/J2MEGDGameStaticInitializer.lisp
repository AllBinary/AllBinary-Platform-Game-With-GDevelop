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
  ((f_platformGameInitialized :initform nil)))

    
(defun J2MEGDGameStaticInitializer.jnew_2 (_resourceInitializationArray _portion)
  (declare (ignorable _resourceInitializationArray _portion))
  (let ((this (make-instance 'J2MEGDGameStaticInitializer)))
    (J2MEGDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
    this))

(defun J2MEGDGameStaticInitializer.jinit_2 (this _resourceInitializationArray _portion)
  (declare (ignorable this _resourceInitializationArray _portion))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDGameStaticInitializer" 2 this _resourceInitializationArray _portion)
     nil)))
  this)

    
(unless (fboundp 'jm_initKey_1) (defgeneric jm_initKey_1 (this p1)))
(defmethod jm_initKey_1 ((this J2MEGDGameStaticInitializer) _portion)
  (declare (ignorable this _portion))
  (let ()
    (block jreturn
        (JR.superCall (quote GDGameStaticInitializer) (function jm_initKey_1) this _portion))))

    
(unless (fboundp 'jm_init_3) (defgeneric jm_init_3 (this p1 p2 p3)))
(defmethod jm_init_3 ((this J2MEGDGameStaticInitializer) _abeClientInformation _commandListener _level)
  (declare (ignorable this _abeClientInformation _commandListener _level))
  (let ()
    (block jreturn
        (JR.superCall (quote GDGameStaticInitializer) (function jm_init_3) this _abeClientInformation _commandListener _level)
        (if (jm_isPlatformGameInitialized_0 this)
            (progn
            (return-from jreturn)))
        (jm_setPlatformGameInitialized_1 this t)
        (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) 50 "Game Options")
        (jm_init_0 (GDGameGameFeatures.jnew_0)))))

    
(unless (fboundp 'jm_setPlatformGameInitialized_1) (defgeneric jm_setPlatformGameInitialized_1 (this p1)))
(defmethod jm_setPlatformGameInitialized_1 ((this J2MEGDGameStaticInitializer) _platformGameInitialized)
  (declare (ignorable this _platformGameInitialized))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_platformGameInitialized) _platformGameInitialized))))

    
(unless (fboundp 'jm_isPlatformGameInitialized_0) (defgeneric jm_isPlatformGameInitialized_0 (this)))
(defmethod jm_isPlatformGameInitialized_0 ((this J2MEGDGameStaticInitializer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_platformGameInitialized)))))
(JR.inheritStatics "J2MEGDGameStaticInitializer" "GDGameStaticInitializer")


(JR.classPackage "J2MEGDGameStaticInitializer" "org.allbinary.game.init")

