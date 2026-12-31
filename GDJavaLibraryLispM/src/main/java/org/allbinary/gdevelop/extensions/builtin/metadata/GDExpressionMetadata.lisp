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

(defclass GDExpressionMetadata (JObject)
  ((f_stringUtil :initform nil)
   (f_parameterFactory :initform nil)
   (f_returnType :initform nil)
   (f_fullname :initform nil)
   (f_description :initform nil)
   (f_group :initform nil)
   (f_smallIconFilename :initform nil)
   (f_extensionNamespace :initform nil)
   (f_isPrivate :initform nil)
   (f_parameterMetadataList :initform nil)
   (f_shown :initform nil)
   (f_helpPath :initform nil)))

    
(defun GDExpressionMetadata.jnew_7 (_returnType _extensionNamespace _name _fullname _description _group _smallicon)
  (declare (ignorable _returnType _extensionNamespace _name _fullname _description _group _smallicon))
  (let ((this (make-instance 'GDExpressionMetadata)))
    (GDExpressionMetadata.jinit_7 this _returnType _extensionNamespace _name _fullname _description _group _smallicon)
    this))

(defun GDExpressionMetadata.jinit_7 (this _returnType _extensionNamespace _name _fullname _description _group _smallicon)
  (declare (ignorable this _returnType _extensionNamespace _name _fullname _description _group _smallicon))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_parameterFactory) (GDParameterFactory.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_parameterMetadataList) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_helpPath) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_returnType) _returnType)
        (setf (JR.lexicalField this 'f_extensionNamespace) _extensionNamespace)
        (setf (JR.lexicalField this 'f_fullname) _fullname)
        (setf (JR.lexicalField this 'f_description) _description)
        (setf (JR.lexicalField this 'f_group) _group)
        (setf (JR.lexicalField this 'f_shown) t)
        (setf (JR.lexicalField this 'f_smallIconFilename) _smallicon)
        (setf (JR.lexicalField this 'f_isPrivate) nil)))
  this)

    
(unless (fboundp 'jm_addParameter_4) (defgeneric jm_addParameter_4 (this p1 p2 p3 p4)))
(defmethod jm_addParameter_4 ((this GDExpressionMetadata) _type _description _optionalObjectType _parameterIsOptional)
  (declare (ignorable this _type _description _optionalObjectType _parameterIsOptional))
  (let (_supplementaryInformation _parameterMetadata)
  (declare (ignorable _supplementaryInformation _parameterMetadata))
    (block jreturn
        (setf _supplementaryInformation (if (or (jm_isObject_1 (JR.lexicalField this 'f_parameterFactory) _type) (jm_isBehavior_1 (JR.lexicalField this 'f_parameterFactory) _type)) (if (= (length _optionalObjectType) 0) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) (JR.concat (JR.lexicalField this 'f_extensionNamespace) _optionalObjectType)) _optionalObjectType))
        (setf _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation _parameterIsOptional _description nil))
        (jm_add_1 (JR.lexicalField this 'f_parameterMetadataList) _parameterMetadata)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_addCodeOnlyParameter_2) (defgeneric jm_addCodeOnlyParameter_2 (this p1 p2)))
(defmethod jm_addCodeOnlyParameter_2 ((this GDExpressionMetadata) _type _supplementaryInformation)
  (declare (ignorable this _type _supplementaryInformation))
  (let (_parameterMetadata)
  (declare (ignorable _parameterMetadata))
    (block jreturn
        (setf _parameterMetadata (GDParameterMetadata.jnew_5 _type _supplementaryInformation nil (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) t))
        (jm_add_1 (JR.lexicalField this 'f_parameterMetadataList) _parameterMetadata)
        (return-from jreturn this))))

    
(unless (fboundp 'jm_setHidden_0) (defgeneric jm_setHidden_0 (this)))
(defmethod jm_setHidden_0 ((this GDExpressionMetadata))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_shown) nil)
        (return-from jreturn this))))


(JR.classPackage "GDExpressionMetadata" "org.allbinary.gdevelop.extensions.builtin.metadata")

