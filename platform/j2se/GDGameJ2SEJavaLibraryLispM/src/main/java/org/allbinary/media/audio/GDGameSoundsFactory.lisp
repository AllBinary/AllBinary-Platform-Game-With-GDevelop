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
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameSoundsFactory (JObject)
  ())

(defvar GDGameSoundsFactory.jcell_STATIC :jnone)
(defun GDGameSoundsFactory.jstatic_STATIC ()
  (when (eq GDGameSoundsFactory.jcell_STATIC :jnone) (setf GDGameSoundsFactory.jcell_STATIC (GDGameSounds.jnew_0)))
  GDGameSoundsFactory.jcell_STATIC)
(defun (setf GDGameSoundsFactory.jstatic_STATIC) (value) (setf GDGameSoundsFactory.jcell_STATIC value))

(defun GDGameSoundsFactory.jnew_0 ()
  (let ((this (make-instance 'GDGameSoundsFactory)))
    (GDGameSoundsFactory.jinit_0 this)
    this))

(defun GDGameSoundsFactory.jinit_0 (this)
  this)

    
(defun GDGameSoundsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameSoundsFactory.jstatic_STATIC)))))


(JR.classPackage "GDGameSoundsFactory" "org.allbinary.media.audio")

