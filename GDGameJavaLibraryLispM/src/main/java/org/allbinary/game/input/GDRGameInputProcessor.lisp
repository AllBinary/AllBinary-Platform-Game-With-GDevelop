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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDRGameInputProcessor (GameInputProcessor)
  ((f_releasedGameInputProcessor :initform nil)))

(defun GDRGameInputProcessor.jnew_0 ()
  (let ((this (make-instance 'GDRGameInputProcessor)))
    (GDRGameInputProcessor.jinit_0 this)
    this))

(defun GDRGameInputProcessor.jinit_0 (this)
  (JR.superInit "GameInputProcessor" 0 this)
    (setf (slot-value this 'f_releasedGameInputProcessor) (GameInputProcessor.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_processReleasedEvent_2) (defgeneric jm_processReleasedEvent_2 (this p1 p2)))
(defmethod jm_processReleasedEvent_2 ((this GDRGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
  (declare (ignorable this _allbinaryLayerManager _gameKeyEvent))
  (when (and _allbinaryLayerManager (next-method-p) (find-class 'AllBinaryLayerManager nil) (not (typep _allbinaryLayerManager 'AllBinaryLayerManager))) (return-from jm_processReleasedEvent_2 (call-next-method)))
  (when (and _gameKeyEvent (next-method-p) (find-class 'GameKeyEvent nil) (not (typep _gameKeyEvent 'GameKeyEvent))) (return-from jm_processReleasedEvent_2 (call-next-method)))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDRGameInputProcessor" "GameInputProcessor")


(JR.classPackage "GDRGameInputProcessor" "org.allbinary.game.input")

