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

(defclass GDGameInputMappingHelpPaintable (InputMappingHelpPaintable)
  ())

(JR.registerInterfaces (quote GDGameInputMappingHelpPaintable) (quote (AnimationInterface )))

(defvar GDGameInputMappingHelpPaintable.jcell_SINGLETON :jnone)
(defun GDGameInputMappingHelpPaintable.jstatic_SINGLETON ()
  (when (eq GDGameInputMappingHelpPaintable.jcell_SINGLETON :jnone) (setf GDGameInputMappingHelpPaintable.jcell_SINGLETON (GDGameInputMappingHelpPaintable.jnew_0)))
  GDGameInputMappingHelpPaintable.jcell_SINGLETON)
(defun (setf GDGameInputMappingHelpPaintable.jstatic_SINGLETON) (value) (setf GDGameInputMappingHelpPaintable.jcell_SINGLETON value))

    
(defun GDGameInputMappingHelpPaintable.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameInputMappingHelpPaintable.jstatic_SINGLETON)))))

    
(defun GDGameInputMappingHelpPaintable.jnew_0 ()
  (let ((this (make-instance 'GDGameInputMappingHelpPaintable)))
    (GDGameInputMappingHelpPaintable.jinit_0 this)
    this))

(defun GDGameInputMappingHelpPaintable.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "InputMappingHelpPaintable" 3 this (jm_get_0 (GDGameGameInputMappingFactory.jm_getInstance_0)) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW)) nil)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this GDGameInputMappingHelpPaintable) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this GDGameInputMappingHelpPaintable) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this GDGameInputMappingHelpPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDGameInputMappingHelpPaintable" "InputMappingHelpPaintable")
(JR.inheritStatics "GDGameInputMappingHelpPaintable" "AnimationInterface")


(JR.classPackage "GDGameInputMappingHelpPaintable" "org.allbinary.game.canvas")

