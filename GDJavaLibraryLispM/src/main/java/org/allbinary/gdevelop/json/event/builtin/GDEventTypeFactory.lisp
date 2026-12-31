;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json.event.builtin

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDEventTypeFactory (JObject)
  ((f_COMMENT :initform nil)
   (f_FOR_EACH :initform nil)
   (f_FOR_EACH_CHILD :initform nil)
   (f_GROUP :initform nil)
   (f_LINK :initform nil)
   (f_REPEAT :initform nil)
   (f_STANDARD :initform nil)
   (f_WHILE :initform nil)))

(defvar GDEventTypeFactory.jcell_instance :jnone)
(defun GDEventTypeFactory.jstatic_instance ()
  (when (eq GDEventTypeFactory.jcell_instance :jnone) (setf GDEventTypeFactory.jcell_instance (GDEventTypeFactory.jnew_0)))
  GDEventTypeFactory.jcell_instance)
(defun (setf GDEventTypeFactory.jstatic_instance) (value) (setf GDEventTypeFactory.jcell_instance value))

(defun GDEventTypeFactory.jnew_0 ()
  (let ((this (make-instance 'GDEventTypeFactory)))
    (GDEventTypeFactory.jinit_0 this)
    this))

(defun GDEventTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_COMMENT) "BuiltinCommonInstructions::Comment")
    (setf (slot-value this 'f_FOR_EACH) "BuiltinCommonInstructions::ForEach")
    (setf (slot-value this 'f_FOR_EACH_CHILD) "BuiltinCommonInstructions::ForEachChild")
    (setf (slot-value this 'f_GROUP) "BuiltinCommonInstructions::Group")
    (setf (slot-value this 'f_LINK) "BuiltinCommonInstructions::Link")
    (setf (slot-value this 'f_REPEAT) "BuiltinCommonInstructions::Repeat")
    (setf (slot-value this 'f_STANDARD) "BuiltinCommonInstructions::Standard")
    (setf (slot-value this 'f_WHILE) "BuiltinCommonInstructions::While")
  this)

    
(defun GDEventTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDEventTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GDEventTypeFactory) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (if (eq (JR.compareTo _type (JR.lexicalField this 'f_COMMENT)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_COMMENT)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_FOR_EACH)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_FOR_EACH)))
            (if (or (equal (JR.lexicalField this 'f_FOR_EACH_CHILD) _type) (equal "BuiltinCommonInstructions::ForEachChildVariable" _type))
            (progn
            (return-from jreturn (JR.lexicalField this 'f_FOR_EACH_CHILD)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_GROUP)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_GROUP)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_LINK)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_LINK)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_REPEAT)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_REPEAT)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_STANDARD)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_STANDARD)))
            (if (eq (JR.compareTo _type (JR.lexicalField this 'f_WHILE)) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_WHILE)))))))))))
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))))


(JR.classPackage "GDEventTypeFactory" "org.allbinary.gdevelop.json.event.builtin")

