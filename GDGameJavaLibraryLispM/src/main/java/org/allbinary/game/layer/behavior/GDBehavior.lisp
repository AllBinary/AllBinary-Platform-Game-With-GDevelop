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
;;;; package org.allbinary.game.layer.behavior

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDBehavior (JObject)
  ())

(defun GDBehavior.jnew_0 ()
  (let ((this (make-instance 'GDBehavior)))
    (GDBehavior.jinit_0 this)
    this))

(defun GDBehavior.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this GDBehavior) _gameLayerList _index _graphics)
  (declare (ignorable this _gameLayerList _index _graphics))
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "GDBehavior" "org.allbinary.game.layer.behavior")

