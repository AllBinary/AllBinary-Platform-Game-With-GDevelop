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

(defclass GDVariableNameUtil (JObject)
  ((f_NOT_FOUND :initform nil)))

(defvar GDVariableNameUtil.jcell_instance :jnone)
(defun GDVariableNameUtil.jstatic_instance ()
  (when (eq GDVariableNameUtil.jcell_instance :jnone) (setf GDVariableNameUtil.jcell_instance (GDVariableNameUtil.jnew_0)))
  GDVariableNameUtil.jcell_instance)
(defun (setf GDVariableNameUtil.jstatic_instance) (value) (setf GDVariableNameUtil.jcell_instance value))

    
(defun GDVariableNameUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDVariableNameUtil.jstatic_instance)))))

    
(defun GDVariableNameUtil.jnew_0 ()
  (let ((this (make-instance 'GDVariableNameUtil)))
    (GDVariableNameUtil.jinit_0 this)
    this))

(defun GDVariableNameUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_NOT_FOUND) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
  (let ()
    (block jreturn nil))
  this)

    
(JR.defmethod jm_convert_2 ((this GDVariableNameUtil) _old _value)
  (JR.overload (list
    (list (lambda ( _old _value) 
  (let ()
    (block jreturn
        (return-from jreturn (if (numberp _value) (jm_intValue_0 _value) _old))))) (list "I" "L:Any"))
    (list (lambda ( _old _value) 
  (let ()
    (block jreturn
        (return-from jreturn (if (numberp _value) (jm_longValue_0 _value) _old))))) (list "J" "L:Any"))
    (list (lambda ( _old _value) 
  (let ()
    (block jreturn
        (return-from jreturn (if (numberp _value) (jm_floatValue_0 _value) _old))))) (list "F" "L:Any"))
    (list (lambda ( _old _value) 
  (let ()
    (block jreturn
        (return-from jreturn (if (numberp _value) (jm_doubleValue_0 _value) _old))))) (list "D" "L:Any"))
    (list (lambda ( _old _value) 
  (let ()
    (block jreturn
        (return-from jreturn (if (typep _value 'boolean) (jm_booleanValue_0 _value) _old))))) (list "Z" "L:Any"))
    (list (lambda ( _old _value) 
  (let ()
    (block jreturn
        (return-from jreturn (JR.toString _value))))) (list "S" "L:Any"))) _old _value))

    
    
    
    
    
(unless (fboundp 'jm_arrayValue_2) (defgeneric jm_arrayValue_2 (this p1 p2)))
(defmethod jm_arrayValue_2 ((this GDVariableNameUtil) _current _value)
  (declare (ignorable this _current _value))
  (let ()
    (block jreturn
        (if (and (not (null _value)) (eq (JR.className _current) (JR.className _value)))
            (progn
            (return-from jreturn _value)))
        (return-from jreturn _current))))

    

(JR.classPackage "GDVariableNameUtil" "org.allbinary.game.canvas")

