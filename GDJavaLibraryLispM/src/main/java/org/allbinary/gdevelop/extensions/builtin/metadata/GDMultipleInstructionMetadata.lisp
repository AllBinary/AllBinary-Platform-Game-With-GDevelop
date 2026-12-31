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

(defclass GDMultipleInstructionMetadata (JObject)
  ((f_expression :initform nil)
   (f_conditionInstructionMetadata :initform nil)
   (f_actionInstructionMetadata :initform nil)))

    
(defun GDMultipleInstructionMetadata.jnew_3 (_expression _conditionInstructionMetadata _actionInstructionMetadata)
  (declare (ignorable _expression _conditionInstructionMetadata _actionInstructionMetadata))
  (let ((this (make-instance 'GDMultipleInstructionMetadata)))
    (GDMultipleInstructionMetadata.jinit_3 this _expression _conditionInstructionMetadata _actionInstructionMetadata)
    this))

(defun GDMultipleInstructionMetadata.jinit_3 (this _expression _conditionInstructionMetadata _actionInstructionMetadata)
  (declare (ignorable this _expression _conditionInstructionMetadata _actionInstructionMetadata))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_expression) _expression)
        (setf (JR.lexicalField this 'f_conditionInstructionMetadata) _conditionInstructionMetadata)
        (setf (JR.lexicalField this 'f_actionInstructionMetadata) _actionInstructionMetadata)))
  this)

    
(unless (fboundp 'jm_addParameter_4) (defgeneric jm_addParameter_4 (this p1 p2 p3 p4)))
(defmethod jm_addParameter_4 ((this GDMultipleInstructionMetadata) _type _label _optionalObjectType _parameterIsOptional)
  (declare (ignorable this _type _label _optionalObjectType _parameterIsOptional))
  (let ()
    (block jreturn
        (jm_addParameter_4 (JR.lexicalField this 'f_expression) _type _label _optionalObjectType _parameterIsOptional)
        (jm_addParameter_4 (JR.lexicalField this 'f_conditionInstructionMetadata) _type _label _optionalObjectType _parameterIsOptional)
        (jm_addParameter_4 (JR.lexicalField this 'f_actionInstructionMetadata) _type _label _optionalObjectType _parameterIsOptional)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_useStandardParameters_1) (defgeneric jm_useStandardParameters_1 (this p1)))
(defmethod jm_useStandardParameters_1 ((this GDMultipleInstructionMetadata) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (jm_useStandardRelationalOperatorParameters_1 (JR.lexicalField this 'f_conditionInstructionMetadata) _type)
        (jm_useStandardOperatorParameters_1 (JR.lexicalField this 'f_actionInstructionMetadata) _type)
        (return-from jreturn this))))


(JR.classPackage "GDMultipleInstructionMetadata" "org.allbinary.gdevelop.extensions.builtin.metadata")

