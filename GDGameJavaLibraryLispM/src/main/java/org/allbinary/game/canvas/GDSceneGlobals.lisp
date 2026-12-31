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
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSceneGlobals (JObject)
  ((f_instructions :initform nil)
   (f_anyKeyProcessorArray :initform nil)
   (f_inputProcessorArray :initform nil)
   (f_unmappedInputProcessorArray :initform nil)))

; Public field names match the named children in a GDevelop coordinate array. 
(defclass GDSceneGlobals_VariablePoint (JObject)
  ((f_X :initform 0.0d0)
   (f_Y :initform 0.0d0)))

        
(defun GDSceneGlobals_VariablePoint.jnew_2 (_x _y)
  (declare (ignorable _x _y))
  (let ((this (make-instance 'GDSceneGlobals_VariablePoint)))
    (JR.rememberOuter this)
    (GDSceneGlobals_VariablePoint.jinit_2 this _x _y)
    this))

(defun GDSceneGlobals_VariablePoint.jinit_2 (this _x _y)
  (declare (ignorable this _x _y))
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_X) _x)
            (setf (JR.lexicalField this 'f_Y) _y)))
  this)


(defvar GDSceneGlobals.jcell_ACTIVE :jnone)
(defun GDSceneGlobals.jstatic_ACTIVE ()
  (when (eq GDSceneGlobals.jcell_ACTIVE :jnone) (setf GDSceneGlobals.jcell_ACTIVE (ThreadLocal.jnew_0)))
  GDSceneGlobals.jcell_ACTIVE)
(defun (setf GDSceneGlobals.jstatic_ACTIVE) (value) (setf GDSceneGlobals.jcell_ACTIVE value))

(defun GDSceneGlobals.jnew_0 ()
  (let ((this (make-instance 'GDSceneGlobals)))
    (GDSceneGlobals.jinit_0 this)
    this))

(defun GDSceneGlobals.jinit_0 (this)
    (setf (slot-value this 'f_instructions) (GDInstructionState.jnew_0))
    (setf (slot-value this 'f_anyKeyProcessorArray) (JR.newArray nil 1))
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_unmappedInputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
  this)

    
(defun GDSceneGlobals.jm_hasCurrent_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (not (null (jm_get_0 (GDSceneGlobals.jstatic_ACTIVE))))))))

    
(unless (fboundp 'jm_deactivate_0) (defgeneric jm_deactivate_0 (this)))
(defmethod jm_deactivate_0 ((this GDSceneGlobals))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (eq (jm_get_0 (GDSceneGlobals.jstatic_ACTIVE)) this)
            (progn
            (jm_remove_0 (GDSceneGlobals.jstatic_ACTIVE)))))))

    
(defun GDSceneGlobals.jm_current_0 ()
  (let (_globals)
  (declare (ignorable _globals))
    (block jreturn
        (setf _globals (jm_get_0 (GDSceneGlobals.jstatic_ACTIVE)))
        (if (null _globals)
            (progn
            (JR.throw (JR.newException "IllegalStateException" "No active GDevelop scene"))))
        (return-from jreturn _globals))))

    
(unless (fboundp 'jm_activate_0) (defgeneric jm_activate_0 (this)))
(defmethod jm_activate_0 ((this GDSceneGlobals))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_set_1 (GDSceneGlobals.jstatic_ACTIVE) this))))


(JR.classPackage "GDSceneGlobals" "org.allbinary.game.canvas")

