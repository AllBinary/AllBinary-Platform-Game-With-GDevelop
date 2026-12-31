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

(defclass ScalableProcessor (ScalableBaseProcessor)
  ())

(defvar ScalableProcessor.jcell_instance :jnone)
(defun ScalableProcessor.jstatic_instance ()
  (when (eq ScalableProcessor.jcell_instance :jnone) (setf ScalableProcessor.jcell_instance (ScalableProcessor.jnew_0)))
  ScalableProcessor.jcell_instance)
(defun (setf ScalableProcessor.jstatic_instance) (value) (setf ScalableProcessor.jcell_instance value))

(defun ScalableProcessor.jnew_0 ()
  (let ((this (make-instance 'ScalableProcessor)))
    (ScalableProcessor.jinit_0 this)
    this))

(defun ScalableProcessor.jinit_0 (this)
  (JR.superInit "ScalableBaseProcessor" 0 this)
  this)

    
(defun ScalableProcessor.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ScalableProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this ScalableProcessor) _gameLayer _initIndexedAnimationInterface)
  (declare (ignorable this _gameLayer _initIndexedAnimationInterface))
  (when (and _gameLayer (next-method-p) (find-class 'GDGameLayer nil) (not (typep _gameLayer 'GDGameLayer))) (return-from jm_process_2 (call-next-method)))
  (when (and _initIndexedAnimationInterface (next-method-p) (find-class 'IndexedAnimation nil) (not (typep _initIndexedAnimationInterface 'IndexedAnimation))) (return-from jm_process_2 (call-next-method)))
  (let (_gdObject)
  (declare (ignorable _gdObject))
    (block jreturn
        (setf _gdObject (slot-value _gameLayer 'f_gdObject))
        (jm_setScale_2 _initIndexedAnimationInterface (slot-value _gdObject 'f_scaleX) (slot-value _gdObject 'f_scaleY)))))
(JR.inheritStatics "ScalableProcessor" "ScalableBaseProcessor")


(JR.classPackage "ScalableProcessor" "org.allbinary.game.layer")

