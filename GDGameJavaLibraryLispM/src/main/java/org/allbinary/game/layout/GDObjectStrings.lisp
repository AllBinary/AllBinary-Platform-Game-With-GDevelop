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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDObjectStrings (JObject)
  ((f_GDOBJECT :initform nil)
   (f_NAME :initform nil)
   (f_GD_GAME_LAYER_WAS_NULL :initform nil)
   (f_CALLING_GDNODE :initform nil)))

(defvar GDObjectStrings.jcell_instance :jnone)
(defun GDObjectStrings.jstatic_instance ()
  (when (eq GDObjectStrings.jcell_instance :jnone) (setf GDObjectStrings.jcell_instance (GDObjectStrings.jnew_0)))
  GDObjectStrings.jcell_instance)
(defun (setf GDObjectStrings.jstatic_instance) (value) (setf GDObjectStrings.jcell_instance value))

(defun GDObjectStrings.jnew_0 ()
  (let ((this (make-instance 'GDObjectStrings)))
    (GDObjectStrings.jinit_0 this)
    this))

(defun GDObjectStrings.jinit_0 (this)
    (setf (slot-value this 'f_GDOBJECT) "GDObject")
    (setf (slot-value this 'f_NAME) "name")
    (setf (slot-value this 'f_GD_GAME_LAYER_WAS_NULL) "GDGameLayer was null")
    (setf (slot-value this 'f_CALLING_GDNODE) " calling GDNode: ")
  this)

    
(defun GDObjectStrings.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDObjectStrings.jstatic_instance)))))


(JR.classPackage "GDObjectStrings" "org.allbinary.game.layout")

