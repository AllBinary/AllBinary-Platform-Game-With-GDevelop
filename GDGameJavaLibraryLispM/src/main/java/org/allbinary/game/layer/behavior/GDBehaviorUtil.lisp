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

(defclass GDBehaviorUtil (JObject)
  ((f_PATHFINDING_BEHAVIOR_INDEX :initform 0)
   (f_DRAGGABLE_BEHAVIOR_INDEX :initform 0)
   (f_PHYSICS2_BEHAVIOR_INDEX :initform 0)
   (f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX :initform 0)
   (f_SPRITEPROJECTION_BEHAVIOR_INDEX :initform 0)
   (f_MAX :initform 0)))

(defvar GDBehaviorUtil.jcell_instance :jnone)
(defun GDBehaviorUtil.jstatic_instance ()
  (when (eq GDBehaviorUtil.jcell_instance :jnone) (setf GDBehaviorUtil.jcell_instance (GDBehaviorUtil.jnew_0)))
  GDBehaviorUtil.jcell_instance)
(defun (setf GDBehaviorUtil.jstatic_instance) (value) (setf GDBehaviorUtil.jcell_instance value))

(defun GDBehaviorUtil.jnew_0 ()
  (let ((this (make-instance 'GDBehaviorUtil)))
    (GDBehaviorUtil.jinit_0 this)
    this))

(defun GDBehaviorUtil.jinit_0 (this)
    (setf (slot-value this 'f_PATHFINDING_BEHAVIOR_INDEX) 0)
    (setf (slot-value this 'f_DRAGGABLE_BEHAVIOR_INDEX) 1)
    (setf (slot-value this 'f_PHYSICS2_BEHAVIOR_INDEX) 2)
    (setf (slot-value this 'f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX) (JR.i32 (+ (JR.lexicalField this 'f_PHYSICS2_BEHAVIOR_INDEX) 1)))
    (setf (slot-value this 'f_SPRITEPROJECTION_BEHAVIOR_INDEX) (JR.i32 (+ (JR.lexicalField this 'f_TOPDOWNMOVEMENT_BEHAVIOR_INDEX) 1)))
    (setf (slot-value this 'f_MAX) (JR.i32 (+ (JR.lexicalField this 'f_SPRITEPROJECTION_BEHAVIOR_INDEX) 1)))
  this)

    
(defun GDBehaviorUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDBehaviorUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this GDBehaviorUtil) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (if (= _index (JR.lexicalField this 'f_PATHFINDING_BEHAVIOR_INDEX))
            (progn
            (return-from jreturn (PathFindingBehavior.jm_getInstance_0)))
            (if (= _index (JR.lexicalField this 'f_DRAGGABLE_BEHAVIOR_INDEX))
            (progn
            (return-from jreturn (DraggableBehavior.jm_getInstance_0)))
            (progn
            (JR.throw (JR.newException "RuntimeException"))))))))


(JR.classPackage "GDBehaviorUtil" "org.allbinary.game.layer.behavior")

