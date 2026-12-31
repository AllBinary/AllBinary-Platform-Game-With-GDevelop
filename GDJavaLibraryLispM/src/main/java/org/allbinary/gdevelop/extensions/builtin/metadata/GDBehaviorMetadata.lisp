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

(defclass GDBehaviorMetadata (JObject)
  ((f_commonSeps :initform nil)
   (f_parameterFactory :initform nil)
   (f_extensionNamespace :initform nil)
   (f_aname :initform nil)
   (f_fullname :initform nil)
   (f_defaultName :initform nil)
   (f_description :initform nil)
   (f_group :initform nil)
   (f_icon24x24 :initform nil)
   (f_className :initform nil)
   (f_behavior :initform nil)
   (f_behaviorsSharedData :initform nil)
   (f_conditionInstructionMetadataList :initform nil)
   (f_actionInstructionMetadataList :initform nil)
   (f_nameToConditionInstructionMetadataMap :initform nil)
   (f_nameToActionInstructionMetadataMap :initform nil)
   (f_nameToExpressionMetadataMap :initform nil)
   (f_nameToStrExpressionMetadataMap :initform nil)))

(defvar GDBehaviorMetadata.jcell_RETURN_ :jnone)
(defun GDBehaviorMetadata.jstatic_RETURN_ ()
  (when (eq GDBehaviorMetadata.jcell_RETURN_ :jnone) (setf GDBehaviorMetadata.jcell_RETURN_ "Return "))
  GDBehaviorMetadata.jcell_RETURN_)
(defun (setf GDBehaviorMetadata.jstatic_RETURN_) (value) (setf GDBehaviorMetadata.jcell_RETURN_ value))

(defvar GDBehaviorMetadata.jcell_COMPARE_ :jnone)
(defun GDBehaviorMetadata.jstatic_COMPARE_ ()
  (when (eq GDBehaviorMetadata.jcell_COMPARE_ :jnone) (setf GDBehaviorMetadata.jcell_COMPARE_ "Compare "))
  GDBehaviorMetadata.jcell_COMPARE_)
(defun (setf GDBehaviorMetadata.jstatic_COMPARE_) (value) (setf GDBehaviorMetadata.jcell_COMPARE_ value))

    
(defun GDBehaviorMetadata.jnew_10 (_extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData)
  (declare (ignorable _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData))
  (let ((this (make-instance 'GDBehaviorMetadata)))
    (GDBehaviorMetadata.jinit_10 this _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData)
    this))

(defun GDBehaviorMetadata.jinit_10 (this _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData)
  (declare (ignorable this _extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_parameterFactory) (GDParameterFactory.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_conditionInstructionMetadataList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_actionInstructionMetadataList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_nameToConditionInstructionMetadataMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_nameToActionInstructionMetadataMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_nameToExpressionMetadataMap) (ABHashMap.jnew_0))
    (setf (slot-value this 'f_nameToStrExpressionMetadataMap) (ABHashMap.jnew_0))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_extensionNamespace) _extensionNamespace)
        (setf (JR.lexicalField this 'f_aname) _name)
        (setf (JR.lexicalField this 'f_fullname) _fullname)
        (setf (JR.lexicalField this 'f_defaultName) _defaultName)
        (setf (JR.lexicalField this 'f_description) _description)
        (setf (JR.lexicalField this 'f_group) _group)
        (setf (JR.lexicalField this 'f_icon24x24) _icon24x24)
        (setf (JR.lexicalField this 'f_className) _className)
        (setf (JR.lexicalField this 'f_behavior) _behavior)
        (setf (JR.lexicalField this 'f_behaviorsSharedData) _behaviorsSharedData)))
  this)

    
(unless (fboundp 'jm_addCondition_7) (defgeneric jm_addCondition_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_addCondition_7 ((this GDBehaviorMetadata) _name _fullname _description _sentence _group _icon _smallicon)
  (declare (ignorable this _name _fullname _description _sentence _group _icon _smallicon))
  (let (_nameWithNamespace _instructionMetadata)
  (declare (ignorable _nameWithNamespace _instructionMetadata))
    (block jreturn
        (setf _nameWithNamespace (if (= (length (JR.lexicalField this 'f_extensionNamespace)) 0) _name (JR.concat (JR.lexicalField this 'f_extensionNamespace) _name)))
        (setf _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.lexicalField this 'f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (jm_add_1 (JR.lexicalField this 'f_conditionInstructionMetadataList) _instructionMetadata)
        (return-from jreturn _instructionMetadata))))

    
(unless (fboundp 'jm_addAction_7) (defgeneric jm_addAction_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_addAction_7 ((this GDBehaviorMetadata) _name _fullname _description _sentence _group _icon _smallicon)
  (declare (ignorable this _name _fullname _description _sentence _group _icon _smallicon))
  (let (_nameWithNamespace _instructionMetadata)
  (declare (ignorable _nameWithNamespace _instructionMetadata))
    (block jreturn
        (setf _nameWithNamespace (if (= (length (JR.lexicalField this 'f_extensionNamespace)) 0) _name (JR.concat (JR.lexicalField this 'f_extensionNamespace) _name)))
        (setf _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.lexicalField this 'f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (jm_add_1 (JR.lexicalField this 'f_actionInstructionMetadataList) _instructionMetadata)
        (return-from jreturn _instructionMetadata))))

    
(unless (fboundp 'jm_addScopedCondition_7) (defgeneric jm_addScopedCondition_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_addScopedCondition_7 ((this GDBehaviorMetadata) _name _fullname _description _sentence _group _icon _smallicon)
  (declare (ignorable this _name _fullname _description _sentence _group _icon _smallicon))
  (let (_nameWithNamespace _instructionMetadata)
  (declare (ignorable _nameWithNamespace _instructionMetadata))
    (block jreturn
        (setf _nameWithNamespace (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (jm_getName_0 this)) (slot-value (GDPlatformExtension.jm_getInstance_0) 'f_NAMESPACE_SEP)) _name)))
        (setf _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.lexicalField this 'f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (jm_put_2 (JR.lexicalField this 'f_nameToConditionInstructionMetadataMap) _nameWithNamespace _instructionMetadata)
        (return-from jreturn _instructionMetadata))))

    
(unless (fboundp 'jm_addScopedAction_7) (defgeneric jm_addScopedAction_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_addScopedAction_7 ((this GDBehaviorMetadata) _name _fullname _description _sentence _group _icon _smallicon)
  (declare (ignorable this _name _fullname _description _sentence _group _icon _smallicon))
  (let (_nameWithNamespace _instructionMetadata)
  (declare (ignorable _nameWithNamespace _instructionMetadata))
    (block jreturn
        (setf _nameWithNamespace (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (jm_getName_0 this)) (slot-value (GDPlatformExtension.jm_getInstance_0) 'f_NAMESPACE_SEP)) _name)))
        (setf _instructionMetadata (GDInstructionMetadata.jnew_8 (JR.lexicalField this 'f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (jm_put_2 (JR.lexicalField this 'f_nameToActionInstructionMetadataMap) _nameWithNamespace _instructionMetadata)
        (return-from jreturn _instructionMetadata))))

    
(unless (fboundp 'jm_addExpression_5) (defgeneric jm_addExpression_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_addExpression_5 ((this GDBehaviorMetadata) _name _fullname _description _group _smallicon)
  (declare (ignorable this _name _fullname _description _group _smallicon))
  (let (_expressionMetadata)
  (declare (ignorable _expressionMetadata))
    (block jreturn
        (setf _expressionMetadata (GDExpressionMetadata.jnew_7 (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_NUMBER) (JR.lexicalField this 'f_extensionNamespace) _name _fullname _description _group _smallicon))
        (jm_put_2 (JR.lexicalField this 'f_nameToExpressionMetadataMap) _name _expressionMetadata)
        (return-from jreturn _expressionMetadata))))

    
(unless (fboundp 'jm_addStrExpression_5) (defgeneric jm_addStrExpression_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_addStrExpression_5 ((this GDBehaviorMetadata) _name _fullname _description _group _smallicon)
  (declare (ignorable this _name _fullname _description _group _smallicon))
  (let (_expressionMetadata)
  (declare (ignorable _expressionMetadata))
    (block jreturn
        (setf _expressionMetadata (GDExpressionMetadata.jnew_7 (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_STRING) (JR.lexicalField this 'f_extensionNamespace) _name _fullname _description _group _smallicon))
        (jm_put_2 (JR.lexicalField this 'f_nameToStrExpressionMetadataMap) _name _expressionMetadata)
        (return-from jreturn _expressionMetadata))))

    
(unless (fboundp 'jm_addExpressionAndConditionAndAction_7) (defgeneric jm_addExpressionAndConditionAndAction_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_addExpressionAndConditionAndAction_7 ((this GDBehaviorMetadata) _type _name _fullname _descriptionSubject _sentenceName _group _icon)
  (declare (ignorable this _type _name _fullname _descriptionSubject _sentenceName _group _icon))
  (let (_expression _conditionInstructionMetadata _actionInstructionMetadata)
  (declare (ignorable _expression _conditionInstructionMetadata _actionInstructionMetadata))
    (block jreturn
        (setf _expression (if (eq _type (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_NUMBER)) (jm_addExpression_5 this _name _fullname (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (GDBehaviorMetadata.jstatic_RETURN_)) _descriptionSubject) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_PERIOD))) _group _icon) (jm_addStrExpression_5 this _name _fullname (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (GDBehaviorMetadata.jstatic_RETURN_)) _descriptionSubject) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_PERIOD))) _group _icon)))
        (setf _conditionInstructionMetadata (jm_addScopedCondition_7 this _name _fullname (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (GDBehaviorMetadata.jstatic_COMPARE_)) _descriptionSubject) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_PERIOD))) _sentenceName _group _icon _icon))
        (setf _actionInstructionMetadata (jm_addScopedAction_7 this (JR.concat "Set" _name) _fullname (JR.toString (jm_append_1 (jm_append_1 (jm_append_1 (StringBuilder.jnew_0) (GDBehaviorMetadata.jstatic_COMPARE_)) _descriptionSubject) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_PERIOD))) _sentenceName _group _icon _icon))
        (return-from jreturn (GDMultipleInstructionMetadata.jnew_3 _expression _conditionInstructionMetadata _actionInstructionMetadata)))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this GDBehaviorMetadata))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (JR.lexicalField this 'f_behavior) 'f_type)))))


(JR.classPackage "GDBehaviorMetadata" "org.allbinary.gdevelop.extensions.builtin.metadata")

