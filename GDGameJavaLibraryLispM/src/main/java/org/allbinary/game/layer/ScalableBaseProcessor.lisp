;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ScalableBaseProcessor (JObject)
  ())

(defvar ScalableBaseProcessor.jcell_instance :jnone)
(defun ScalableBaseProcessor.jstatic_instance ()
  (when (eq ScalableBaseProcessor.jcell_instance :jnone) (setf ScalableBaseProcessor.jcell_instance (ScalableBaseProcessor.jnew_0)))
  ScalableBaseProcessor.jcell_instance)
(defun (setf ScalableBaseProcessor.jstatic_instance) (value) (setf ScalableBaseProcessor.jcell_instance value))

(defun ScalableBaseProcessor.jnew_0 ()
  (let ((this (make-instance 'ScalableBaseProcessor)))
    (ScalableBaseProcessor.jinit_0 this)
    this))

(defun ScalableBaseProcessor.jinit_0 (this)
  this)

    
(defun ScalableBaseProcessor.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ScalableBaseProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this ScalableBaseProcessor) _gameLayer _initIndexedAnimationInterface)
  (declare (ignorable this _gameLayer _initIndexedAnimationInterface))
  (let ()
    (block jreturn nil)))


(JR.classPackage "ScalableBaseProcessor" "org.allbinary.game.layer")

