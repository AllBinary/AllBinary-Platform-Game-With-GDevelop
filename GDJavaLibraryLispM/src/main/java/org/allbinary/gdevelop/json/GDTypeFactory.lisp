;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.json

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDTypeFactory (JObject)
  ((f_STRING :initform nil)
   (f_NUMBER :initform nil)
   (f_BOOLEAN :initform nil)
   (f_STRUCTURE :initform nil)
   (f_ARRAY :initform nil)))

(defvar GDTypeFactory.jcell_instance :jnone)
(defun GDTypeFactory.jstatic_instance ()
  (when (eq GDTypeFactory.jcell_instance :jnone) (setf GDTypeFactory.jcell_instance (GDTypeFactory.jnew_0)))
  GDTypeFactory.jcell_instance)
(defun (setf GDTypeFactory.jstatic_instance) (value) (setf GDTypeFactory.jcell_instance value))

(defun GDTypeFactory.jnew_0 ()
  (let ((this (make-instance 'GDTypeFactory)))
    (GDTypeFactory.jinit_0 this)
    this))

(defun GDTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_STRING) "String")
    (setf (slot-value this 'f_NUMBER) "Number")
    (setf (slot-value this 'f_BOOLEAN) "Boolean")
    (setf (slot-value this 'f_STRUCTURE) "Structure")
    (setf (slot-value this 'f_ARRAY) "Array")
  this)

    
(defun GDTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GDTypeFactory) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (if (eq (JR.compareTo (JR.lexicalField this 'f_STRING) _type) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_STRING)))
            (if (eq (JR.compareTo (JR.lexicalField this 'f_NUMBER) _type) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_NUMBER)))
            (if (eq (JR.compareTo (JR.lexicalField this 'f_BOOLEAN) _type) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_BOOLEAN)))
            (if (eq (JR.compareTo (JR.lexicalField this 'f_STRUCTURE) _type) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_STRUCTURE)))
            (if (eq (JR.compareTo (JR.lexicalField this 'f_ARRAY) _type) 0)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_ARRAY))))))))
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))))

    
(unless (fboundp 'jm_isPrimitive_1) (defgeneric jm_isPrimitive_1 (this p1)))
(defmethod jm_isPrimitive_1 ((this GDTypeFactory) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_STRING) _type)
            (progn
            (return-from jreturn t))
            (if (eq (JR.lexicalField this 'f_NUMBER) _type)
            (progn
            (return-from jreturn t))
            (if (eq (JR.lexicalField this 'f_BOOLEAN) _type)
            (progn
            (return-from jreturn t)))))
        (return-from jreturn nil))))


(JR.classPackage "GDTypeFactory" "org.allbinary.gdevelop.json")

