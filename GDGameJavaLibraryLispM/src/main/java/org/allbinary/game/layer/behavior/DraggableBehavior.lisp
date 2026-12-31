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

(defclass DraggableBehavior (GDBehavior)
  ())

(defvar DraggableBehavior.jcell_instance :jnone)
(defun DraggableBehavior.jstatic_instance ()
  (when (eq DraggableBehavior.jcell_instance :jnone) (setf DraggableBehavior.jcell_instance (DraggableBehavior.jnew_0)))
  DraggableBehavior.jcell_instance)
(defun (setf DraggableBehavior.jstatic_instance) (value) (setf DraggableBehavior.jcell_instance value))

    
(defun DraggableBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (DraggableBehavior.jstatic_instance)))))

    
(defun DraggableBehavior.jnew_0 ()
  (let ((this (make-instance 'DraggableBehavior)))
    (DraggableBehavior.jinit_0 this)
    this))

(defun DraggableBehavior.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDBehavior" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this DraggableBehavior) _gameLayerList _index _graphics)
  (declare (ignorable this _gameLayerList _index _graphics))
  (when (and _gameLayerList (next-method-p) (find-class 'BasicArrayList nil) (not (typep _gameLayerList 'BasicArrayList))) (return-from jm_process_3 (call-next-method)))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_process_3 (call-next-method)))
  (let ()
    (block jreturn
        (return-from jreturn nil))))
(JR.inheritStatics "DraggableBehavior" "GDBehavior")


(JR.classPackage "DraggableBehavior" "org.allbinary.game.layer.behavior")

