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
;;;; package org.allbinary.game.layer.behavior

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFindingBehavior (GDBehavior)
  ())

(defvar PathFindingBehavior.jcell_instance :jnone)
(defun PathFindingBehavior.jstatic_instance ()
  (when (eq PathFindingBehavior.jcell_instance :jnone) (setf PathFindingBehavior.jcell_instance (PathFindingBehavior.jnew_0)))
  PathFindingBehavior.jcell_instance)
(defun (setf PathFindingBehavior.jstatic_instance) (value) (setf PathFindingBehavior.jcell_instance value))

    
(defun PathFindingBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathFindingBehavior.jstatic_instance)))))

    
(defun PathFindingBehavior.jnew_0 ()
  (let ((this (make-instance 'PathFindingBehavior)))
    (PathFindingBehavior.jinit_0 this)
    this))

(defun PathFindingBehavior.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDBehavior" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_3) (defgeneric jm_process_3 (this p1 p2 p3)))
(defmethod jm_process_3 ((this PathFindingBehavior) _gameLayerList _index _graphics)
  (declare (ignorable this _gameLayerList _index _graphics))
  (when (and _gameLayerList (next-method-p) (find-class 'BasicArrayList nil) (not (typep _gameLayerList 'BasicArrayList))) (return-from jm_process_3 (call-next-method)))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_process_3 (call-next-method)))
  (let (_gameLayer _gdObject)
  (declare (ignorable _gameLayer _gdObject))
    (block jreturn
        (setf _gameLayer (jm_get_1 _gameLayerList _index))
        (setf _gdObject (slot-value _gameLayer 'f_gdObject))
        (if (null _gdObject)
            (progn
            (return-from jreturn nil)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_setTarget_4) (defgeneric jm_setTarget_4 (this p1 p2 p3 p4)))
(defmethod jm_setTarget_4 ((this PathFindingBehavior) _sourceGameLayer _targetGameLayer _x _y)
  (declare (ignorable this _sourceGameLayer _targetGameLayer _x _y))
  (let (_pathFindingLayerInterface)
  (declare (ignorable _pathFindingLayerInterface))
    (block jreturn
        (jm_setAllBinaryGameLayerManager_1 _targetGameLayer (slot-value _sourceGameLayer 'f_allBinaryGameLayerManagerP))
        (setf _pathFindingLayerInterface _sourceGameLayer)
        (jm_setTarget_1 _pathFindingLayerInterface _targetGameLayer))))
(JR.inheritStatics "PathFindingBehavior" "GDBehavior")


(JR.classPackage "PathFindingBehavior" "org.allbinary.game.layer.behavior")

