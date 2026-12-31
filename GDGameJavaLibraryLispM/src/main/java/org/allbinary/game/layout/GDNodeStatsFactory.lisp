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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDNodeStatsFactory (BaseGDNodeStats)
  ((f_callCountGDNodeStats :initform nil)
   (f_callStackGDNodeStats :initform nil)))

(defvar GDNodeStatsFactory.jcell_instance :jnone)
(defun GDNodeStatsFactory.jstatic_instance ()
  (when (eq GDNodeStatsFactory.jcell_instance :jnone) (setf GDNodeStatsFactory.jcell_instance (BaseGDNodeStats.jnew_0)))
  GDNodeStatsFactory.jcell_instance)
(defun (setf GDNodeStatsFactory.jstatic_instance) (value) (setf GDNodeStatsFactory.jcell_instance value))

(defun GDNodeStatsFactory.jnew_0 ()
  (let ((this (make-instance 'GDNodeStatsFactory)))
    (GDNodeStatsFactory.jinit_0 this)
    this))

(defun GDNodeStatsFactory.jinit_0 (this)
  (JR.superInit "BaseGDNodeStats" 0 this)
    (setf (slot-value this 'f_callCountGDNodeStats) (CallCountGDNodeStats.jnew_0))
    (setf (slot-value this 'f_callStackGDNodeStats) (CallStackGDNodeStats.jnew_0))
  this)

    
(defun GDNodeStatsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDNodeStatsFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDNodeStatsFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_reset_0 (JR.lexicalField this 'f_callCountGDNodeStats))
        (jm_reset_0 (JR.lexicalField this 'f_callStackGDNodeStats)))))

    
(unless (fboundp 'jm_push_2) (defgeneric jm_push_2 (this p1 p2)))
(defmethod jm_push_2 ((this GDNodeStatsFactory) _index _name)
  (declare (ignorable this _index _name))
  (let ()
    (block jreturn
        (jm_push_2 (JR.lexicalField this 'f_callCountGDNodeStats) _index _name)
        (jm_push_2 (JR.lexicalField this 'f_callStackGDNodeStats) _index _name))))

    
(unless (fboundp 'jm_log_2) (defgeneric jm_log_2 (this p1 p2)))
(defmethod jm_log_2 ((this GDNodeStatsFactory) _stringBuilder _anyType)
  (declare (ignorable this _stringBuilder _anyType))
  (when (and _stringBuilder (next-method-p) (find-class 'StringMaker nil) (not (typep _stringBuilder 'StringMaker))) (return-from jm_log_2 (call-next-method)))
  (let ()
    (block jreturn
        (jm_log_1 (JR.lexicalField this 'f_callCountGDNodeStats) _stringBuilder)
        (jm_log_2 (JR.lexicalField this 'f_callStackGDNodeStats) _stringBuilder _anyType))))
(JR.inheritStatics "GDNodeStatsFactory" "BaseGDNodeStats")


(JR.classPackage "GDNodeStatsFactory" "org.allbinary.game.layout")

