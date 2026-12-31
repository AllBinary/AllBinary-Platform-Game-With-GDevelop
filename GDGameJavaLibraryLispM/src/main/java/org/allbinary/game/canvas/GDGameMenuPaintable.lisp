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

(defclass GDGameMenuPaintable (GameScrollMenuPaintable)
  ())

    
(defun GDGameMenuPaintable.jnew_1 (_paintable)
  (declare (ignorable _paintable))
  (let ((this (make-instance 'GDGameMenuPaintable)))
    (GDGameMenuPaintable.jinit_1 this _paintable)
    this))

(defun GDGameMenuPaintable.jinit_1 (this _paintable)
  (declare (ignorable this _paintable))
  (let ()
    (block jreturn
        (progn (JR.superInit "GameScrollMenuPaintable" 4 this (MainGameDemoStatePaintable.jnew_2 (OwnershipPaintable.jm_getInstance_0) _paintable) (OwnershipPaintable.jm_getInstance_0) (GDGameHelpPaintable.jm_getInstance_0) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW)) nil)))
  this)
(JR.inheritStatics "GDGameMenuPaintable" "GameScrollMenuPaintable")


(JR.classPackage "GDGameMenuPaintable" "org.allbinary.game.canvas")

