;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions.builtin.metadata

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDParameterMetadata (JObject)
  ((f_type :initform nil)
   (f_supplementaryInformation :initform nil)
   (f_optional :initform nil)
   (f_description :initform nil)
   (f_codeOnly :initform nil)
   (f_longDescription :initform nil)
   (f_defaultValue :initform nil)
   (f_name :initform nil)))

    
(defun GDParameterMetadata.jnew_5 (_type _supplementaryInformation _optional _description _codeOnly)
  (declare (ignorable _type _supplementaryInformation _optional _description _codeOnly))
  (let ((this (make-instance 'GDParameterMetadata)))
    (GDParameterMetadata.jinit_5 this _type _supplementaryInformation _optional _description _codeOnly)
    this))

(defun GDParameterMetadata.jinit_5 (this _type _supplementaryInformation _optional _description _codeOnly)
  (declare (ignorable this _type _supplementaryInformation _optional _description _codeOnly))
    
    
    
    
    
    (setf (slot-value this 'f_longDescription) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_defaultValue) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_type) _type)
        (setf (JR.lexicalField this 'f_supplementaryInformation) _supplementaryInformation)
        (setf (JR.lexicalField this 'f_optional) _optional)
        (setf (JR.lexicalField this 'f_description) _description)
        (setf (JR.lexicalField this 'f_codeOnly) _codeOnly)))
  this)

    
(unless (fboundp 'jm_setLongDescription_1) (defgeneric jm_setLongDescription_1 (this p1)))
(defmethod jm_setLongDescription_1 ((this GDParameterMetadata) _longDescription)
  (declare (ignorable this _longDescription))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_longDescription) _longDescription)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_setDefaultValue_1) (defgeneric jm_setDefaultValue_1 (this p1)))
(defmethod jm_setDefaultValue_1 ((this GDParameterMetadata) _defaultValue)
  (declare (ignorable this _defaultValue))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_defaultValue) _defaultValue)
        (return-from jreturn this))))


(JR.classPackage "GDParameterMetadata" "org.allbinary.gdevelop.extensions.builtin.metadata")

