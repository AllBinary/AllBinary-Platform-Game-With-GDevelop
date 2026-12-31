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
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDConditionWithGroupActions (JObject)
  ((f_groupWithActionsList :initform nil)
   (f_actionForGroupsList :initform nil)))

(defvar GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :jnone)
(defun GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ()
  (when (eq GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS :jnone) (setf GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS (GDConditionWithGroupActions.jnew_0)))
  GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)
(defun (setf GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS) (value) (setf GDConditionWithGroupActions.jcell_NULL_GD_CONDITION_WITH_GROUP_ACTIONS value))

    
(defun GDConditionWithGroupActions.jnew_0 ()
  (let ((this (make-instance 'GDConditionWithGroupActions)))
    (GDConditionWithGroupActions.jinit_0 this)
    this))

(defun GDConditionWithGroupActions.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_groupWithActionsList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_actionForGroupsList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_append_1) (defgeneric jm_append_1 (this p1)))
(defmethod jm_append_1 ((this GDConditionWithGroupActions) _stringBuilder)
  (declare (ignorable this _stringBuilder))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (jm_append_1 _stringBuilder "GDConditionWithGroupActions: ")
        (setf _size (jm_size_0 (JR.lexicalField this 'f_groupWithActionsList)))
        (jm_appendint_1 _stringBuilder _size)
        (jm_append_1 _stringBuilder (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_append_1 _stringBuilder (JR.toString (jm_get_1 (JR.lexicalField this 'f_groupWithActionsList) _index))))
                (setf _index (JR.i32 (+ _index 1)))))))))


(JR.classPackage "GDConditionWithGroupActions" "org.allbinary.game.layer.special")

