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

(defclass GDInstructionMetadata (JObject)
  ((f_parameterFactory :initform nil)
   (f_commonSeps :initform nil)
   (f_stringUtil :initform nil)
   (f_name :initform nil)
   (f_fullname :initform nil)
   (f_description :initform nil)
   (f_sentence :initform nil)
   (f_group :initform nil)
   (f_icon :initform nil)
   (f_smallIcon :initform nil)
   (f_extensionNamespace :initform nil)
   (f_helpPath :initform nil)
   (f_canHaveSubInstructions :initform nil)
   (f_isPrivate :initform nil)
   (f_objectInstruction :initform nil)
   (f_behaviorInstruction :initform nil)
   (f_codeExtraInformation :initform nil)
   (f_parameterList :initform nil)
   (f_hidden :initform nil)
   (f_usageComplexity :initform 0)))

(defvar GDInstructionMetadata.jcell__PARAM :jnone)
(defun GDInstructionMetadata.jstatic__PARAM ()
  (when (eq GDInstructionMetadata.jcell__PARAM :jnone) (setf GDInstructionMetadata.jcell__PARAM "_PARAM"))
  GDInstructionMetadata.jcell__PARAM)
(defun (setf GDInstructionMetadata.jstatic__PARAM) (value) (setf GDInstructionMetadata.jcell__PARAM value))

(defvar GDInstructionMetadata.jcell__OF_PARAM0_ :jnone)
(defun GDInstructionMetadata.jstatic__OF_PARAM0_ ()
  (when (eq GDInstructionMetadata.jcell__OF_PARAM0_ :jnone) (setf GDInstructionMetadata.jcell__OF_PARAM0_ " of _PARAM0_ "))
  GDInstructionMetadata.jcell__OF_PARAM0_)
(defun (setf GDInstructionMetadata.jstatic__OF_PARAM0_) (value) (setf GDInstructionMetadata.jcell__OF_PARAM0_ value))

    
(defun GDInstructionMetadata.jnew_8 (_extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon)
  (declare (ignorable _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon))
  (let ((this (make-instance 'GDInstructionMetadata)))
    (GDInstructionMetadata.jinit_8 this _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon)
    this))

(defun GDInstructionMetadata.jinit_8 (this _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon)
  (declare (ignorable this _extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon))
    (setf (slot-value this 'f_parameterFactory) (GDParameterFactory.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_codeExtraInformation) (GDExtraInformation.jnew_0))
    (setf (slot-value this 'f_parameterList) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_usageComplexity) 5)
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_extensionNamespace) _extensionNamespace)
        (setf (JR.lexicalField this 'f_name) _name)
        (setf (JR.lexicalField this 'f_fullname) _fullname)
        (setf (JR.lexicalField this 'f_description) _description)
        (setf (JR.lexicalField this 'f_sentence) _sentence)
        (setf (JR.lexicalField this 'f_group) _group)
        (setf (JR.lexicalField this 'f_icon) _icon)
        (setf (JR.lexicalField this 'f_smallIcon) _smallIcon)
        (setf (JR.lexicalField this 'f_helpPath) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_canHaveSubInstructions) nil)
        (setf (JR.lexicalField this 'f_hidden) nil)
        (setf (JR.lexicalField this 'f_isPrivate) nil)
        (setf (JR.lexicalField this 'f_objectInstruction) nil)
        (setf (JR.lexicalField this 'f_behaviorInstruction) nil)))
  this)

    
(unless (fboundp 'jm_addParameter_4) (defgeneric jm_addParameter_4 (this p1 p2 p3 p4)))
(defmethod jm_addParameter_4 ((this GDInstructionMetadata) _type _description _optionalObjectType _parameterIsOptional)
  (declare (ignorable this _type _description _optionalObjectType _parameterIsOptional))
  (let (_supplementaryInformation _parameterMetadata)
  (declare (ignorable _supplementaryInformation _parameterMetadata))
    (block jreturn
        (setf _supplementaryInformation (if (or (jm_isObject_1 (JR.lexicalField this 'f_parameterFactory) _type) (jm_isBehavior_1 (JR.lexicalField this 'f_parameterFactory) _type)) (if (= (length _optionalObjectType) 0) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) (JR.concat (JR.lexicalField this 'f_extensionNamespace) _optionalObjectType)) _optionalObjectType))
        (setf _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation _parameterIsOptional _description nil))
        (jm_add_1 (JR.lexicalField this 'f_parameterList) _parameterMetadata)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_addCodeOnlyParameter_2) (defgeneric jm_addCodeOnlyParameter_2 (this p1 p2)))
(defmethod jm_addCodeOnlyParameter_2 ((this GDInstructionMetadata) _type _supplementaryInformation)
  (declare (ignorable this _type _supplementaryInformation))
  (let (_parameterMetadata)
  (declare (ignorable _parameterMetadata))
    (block jreturn
        (setf _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation nil (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) nil))
        (jm_add_1 (JR.lexicalField this 'f_parameterList) _parameterMetadata)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_useStandardRelationalOperatorParameters_1) (defgeneric jm_useStandardRelationalOperatorParameters_1 (this p1)))
(defmethod jm_useStandardRelationalOperatorParameters_1 ((this GDInstructionMetadata) _type)
  (declare (ignorable this _type))
  (let (_operatorParamIndex _valueParamIndex _stringBuilder)
  (declare (ignorable _operatorParamIndex _valueParamIndex _stringBuilder))
    (block jreturn
        (jm_setManipulatedType_1 (JR.lexicalField this 'f_codeExtraInformation) _type)
        (jm_addParameter_4 this (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_RELATIONAL_OPERATOR) "Sign of the test" (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING) nil)
        (jm_addParameter_4 this (if (eq _type (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_NUMBER)) (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_EXPRESSION) _type) "Value to compare" (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING) nil)
        (setf _operatorParamIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_parameterList)) 2)))
        (setf _valueParamIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_parameterList)) 1)))
        (if (or (JR.lexicalField this 'f_objectInstruction) (JR.lexicalField this 'f_behaviorInstruction))
            (progn
            (setf _stringBuilder (StringBuilder.jnew_0))
            (jm_append_1 _stringBuilder (JR.lexicalField this 'f_sentence))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__OF_PARAM0_))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _operatorParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _valueParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (setf (JR.lexicalField this 'f_sentence) (jm_toString_0 _stringBuilder)))
            (progn
            (setf _stringBuilder (StringBuilder.jnew_0))
            (jm_append_1 _stringBuilder (JR.lexicalField this 'f_sentence))
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _operatorParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _valueParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (setf (JR.lexicalField this 'f_sentence) (jm_toString_0 _stringBuilder))))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_setParameterLongDescription_1) (defgeneric jm_setParameterLongDescription_1 (this p1)))
(defmethod jm_setParameterLongDescription_1 ((this GDInstructionMetadata) _longDescription)
  (declare (ignorable this _longDescription))
  (let (_gdParameterMetadata)
  (declare (ignorable _gdParameterMetadata))
    (block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_parameterList)) 0)
            (progn
            (setf _gdParameterMetadata (jm_get_1 (JR.lexicalField this 'f_parameterList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_parameterList)) 1))))
            (jm_setLongDescription_1 _gdParameterMetadata _longDescription)))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_setDefaultValue_1) (defgeneric jm_setDefaultValue_1 (this p1)))
(defmethod jm_setDefaultValue_1 ((this GDInstructionMetadata) _defaultValue)
  (declare (ignorable this _defaultValue))
  (let (_gdParameterMetadata)
  (declare (ignorable _gdParameterMetadata))
    (block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_parameterList)) 0)
            (progn
            (setf _gdParameterMetadata (jm_get_1 (JR.lexicalField this 'f_parameterList) (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_parameterList)) 1))))
            (jm_setDefaultValue_1 _gdParameterMetadata _defaultValue)))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_setHidden_0) (defgeneric jm_setHidden_0 (this)))
(defmethod jm_setHidden_0 ((this GDInstructionMetadata))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_hidden) t)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_useStandardOperatorParameters_1) (defgeneric jm_useStandardOperatorParameters_1 (this p1)))
(defmethod jm_useStandardOperatorParameters_1 ((this GDInstructionMetadata) _type)
  (declare (ignorable this _type))
  (let (_operatorParamIndex _valueParamIndex _stringBuilder)
  (declare (ignorable _operatorParamIndex _valueParamIndex _stringBuilder))
    (block jreturn
        (jm_setManipulatedType_1 (JR.lexicalField this 'f_codeExtraInformation) _type)
        (jm_addParameter_4 this (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_OPERATOR) "Modification's sign" (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING) nil)
        (jm_addParameter_4 this (if (eq _type (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_NUMBER)) (slot-value (JR.lexicalField this 'f_parameterFactory) 'f_EXPRESSION) _type) "Value" (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING) nil)
        (setf _operatorParamIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_parameterList)) 2)))
        (setf _valueParamIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_parameterList)) 1)))
        (if (or (JR.lexicalField this 'f_objectInstruction) (JR.lexicalField this 'f_behaviorInstruction))
            (progn
            (setf _stringBuilder (StringBuilder.jnew_0))
            (jm_append_1 _stringBuilder "Change ")
            (jm_append_1 _stringBuilder (JR.lexicalField this 'f_sentence))
            (jm_append_1 _stringBuilder " of _PARAM0_: ")
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _operatorParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _valueParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (setf (JR.lexicalField this 'f_sentence) (jm_toString_0 _stringBuilder)))
            (progn
            (setf _stringBuilder (StringBuilder.jnew_0))
            (jm_append_1 _stringBuilder "Change ")
            (jm_append_1 _stringBuilder (JR.lexicalField this 'f_sentence))
            (jm_append_1 _stringBuilder ": ")
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _operatorParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 _stringBuilder (GDInstructionMetadata.jstatic__PARAM))
            (jm_append_1 _stringBuilder _valueParamIndex)
            (jm_append_1 _stringBuilder (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE))
            (setf (JR.lexicalField this 'f_sentence) (jm_toString_0 _stringBuilder))))
        (return-from jreturn this))))

    
(unless (fboundp 'jm_markAsSimple_0) (defgeneric jm_markAsSimple_0 (this)))
(defmethod jm_markAsSimple_0 ((this GDInstructionMetadata))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_usageComplexity) 2)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_markAsAdvanced_0) (defgeneric jm_markAsAdvanced_0 (this)))
(defmethod jm_markAsAdvanced_0 ((this GDInstructionMetadata))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_usageComplexity) 7)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_markAsComplex_0) (defgeneric jm_markAsComplex_0 (this)))
(defmethod jm_markAsComplex_0 ((this GDInstructionMetadata))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_usageComplexity) 9)
        (return-from jreturn this))))


(JR.classPackage "GDInstructionMetadata" "org.allbinary.gdevelop.extensions.builtin.metadata")

