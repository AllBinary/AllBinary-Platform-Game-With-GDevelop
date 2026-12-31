;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.game.configuration.persistance

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDStructure (JObject)
  ((f_Size :initform 0)))

(defvar GDStructure.jcell_instance :jnone)
(defun GDStructure.jstatic_instance ()
  (when (eq GDStructure.jcell_instance :jnone) (setf GDStructure.jcell_instance (GDStructure.jnew_0)))
  GDStructure.jcell_instance)
(defun (setf GDStructure.jstatic_instance) (value) (setf GDStructure.jcell_instance value))

(defun GDStructure.jnew_0 ()
  (let ((this (make-instance 'GDStructure)))
    (GDStructure.jinit_0 this)
    this))

(defun GDStructure.jinit_0 (this)
    (setf (slot-value this 'f_Size) (JR.i32 (- 1)))
  this)

    
(defun GDStructure.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDStructure.jstatic_instance)))))

    
(unless (fboundp 'jm_getJSONType_0) (defgeneric jm_getJSONType_0 (this)))
(defmethod jm_getJSONType_0 ((this GDStructure))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_toJSONAsString_0) (defgeneric jm_toJSONAsString_0 (this)))
(defmethod jm_toJSONAsString_0 ((this GDStructure))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GDStructure" "org.allbinary.game.configuration.persistance")

