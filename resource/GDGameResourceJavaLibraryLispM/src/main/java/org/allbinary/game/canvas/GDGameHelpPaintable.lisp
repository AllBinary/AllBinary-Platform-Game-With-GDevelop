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
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameHelpPaintable (HelpPaintable)
  ())

(defvar GDGameHelpPaintable.jcell_SINGLETON :jnone)
(defun GDGameHelpPaintable.jstatic_SINGLETON ()
  (when (eq GDGameHelpPaintable.jcell_SINGLETON :jnone) (setf GDGameHelpPaintable.jcell_SINGLETON (GDGameHelpPaintable.jnew_0)))
  GDGameHelpPaintable.jcell_SINGLETON)
(defun (setf GDGameHelpPaintable.jstatic_SINGLETON) (value) (setf GDGameHelpPaintable.jcell_SINGLETON value))

    
(defun GDGameHelpPaintable.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameHelpPaintable.jstatic_SINGLETON)))))

    
(defun GDGameHelpPaintable.jnew_0 ()
  (let ((this (make-instance 'GDGameHelpPaintable)))
    (GDGameHelpPaintable.jinit_0 this)
    this))

(defun GDGameHelpPaintable.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "HelpPaintable" 3 this "Help Screen" (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)) nil)
        (jm_setInputInfoP_1 this (vector "Line 1" "Line 2"))))
  this)
(JR.inheritStatics "GDGameHelpPaintable" "HelpPaintable")


(JR.classPackage "GDGameHelpPaintable" "org.allbinary.game.canvas")

