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

(defclass GDGameStaticInitializer (CommonGameInitialization)
  ())

    
(defun GDGameStaticInitializer.jnew_2 (_resourceInitializationArray _portion)
  (declare (ignorable _resourceInitializationArray _portion))
  (let ((this (make-instance 'GDGameStaticInitializer)))
    (GDGameStaticInitializer.jinit_2 this _resourceInitializationArray _portion)
    this))

(defun GDGameStaticInitializer.jinit_2 (this _resourceInitializationArray _portion)
  (declare (ignorable this _resourceInitializationArray _portion))
  (let ()
    (block jreturn
        (progn (JR.superInit "CommonGameInitialization" 2 this _resourceInitializationArray _portion) nil)))
  this)

    
(unless (fboundp 'jm_initGame_0) (defgeneric jm_initGame_0 (this)))
(defmethod jm_initGame_0 ((this GDGameStaticInitializer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDGameStaticInitializer" "CommonGameInitialization")


(JR.classPackage "GDGameStaticInitializer" "org.allbinary.game.init")

