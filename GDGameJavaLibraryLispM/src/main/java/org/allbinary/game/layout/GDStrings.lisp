;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass GDStrings (JObject)
  ((f_CANVAS_NEW :initform nil)
   (f_SCENE_NEW :initform nil)
   (f_LONG_RUNNING_WHILE_LOOP :initform nil)))

(defvar GDStrings.jcell_instance :jnone)
(defun GDStrings.jstatic_instance ()
  (when (eq GDStrings.jcell_instance :jnone) (setf GDStrings.jcell_instance (GDStrings.jnew_0)))
  GDStrings.jcell_instance)
(defun (setf GDStrings.jstatic_instance) (value) (setf GDStrings.jcell_instance value))

(defun GDStrings.jnew_0 ()
  (let ((this (make-instance 'GDStrings)))
    (GDStrings.jinit_0 this)
    this))

(defun GDStrings.jinit_0 (this)
    (setf (slot-value this 'f_CANVAS_NEW) "Canvas is to new to process this action: ")
    (setf (slot-value this 'f_SCENE_NEW) "Scene is to new to process this action: ")
    (setf (slot-value this 'f_LONG_RUNNING_WHILE_LOOP) " Long Running While Loop: ")
  this)

    
(defun GDStrings.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDStrings.jstatic_instance)))))


(JR.classPackage "GDStrings" "org.allbinary.game.layout")

