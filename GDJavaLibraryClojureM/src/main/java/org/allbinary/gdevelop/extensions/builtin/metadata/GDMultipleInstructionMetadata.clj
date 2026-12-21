;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDMultipleInstructionMetadata)

(JR/register 'GDMultipleInstructionMetadata nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :expression nil)
  (JR/fdefault this :conditionInstructionMetadata nil)
  (JR/fdefault this :actionInstructionMetadata nil)
  this)

    
(defn jinit_3 [this p_expression p_conditionInstructionMetadata p_actionInstructionMetadata]
  (let [ l_expression p_expression l_conditionInstructionMetadata p_conditionInstructionMetadata l_actionInstructionMetadata p_actionInstructionMetadata]
    nil (jinitfields this)
        (JR/fset this :expression l_expression)
        (JR/fset this :conditionInstructionMetadata l_conditionInstructionMetadata)
        (JR/fset this :actionInstructionMetadata l_actionInstructionMetadata))
  this)

(defn jnew_3 [p_expression p_conditionInstructionMetadata p_actionInstructionMetadata ]
  (let [o (JR/alloc 'GDMultipleInstructionMetadata)] (jinit_3 o p_expression p_conditionInstructionMetadata p_actionInstructionMetadata) o))

    
(defn jm_addParameter_4 [this p_type p_label p_optionalObjectType p_parameterIsOptional]
  (let [ l_type p_type l_label p_label l_optionalObjectType p_optionalObjectType l_parameterIsOptional p_parameterIsOptional]
        (JR/invoke (JR/fget this :expression) :jm_addParameter_4 l_type l_label l_optionalObjectType l_parameterIsOptional)
        (JR/invoke (JR/fget this :conditionInstructionMetadata) :jm_addParameter_4 l_type l_label l_optionalObjectType l_parameterIsOptional)
        (JR/invoke (JR/fget this :actionInstructionMetadata) :jm_addParameter_4 l_type l_label l_optionalObjectType l_parameterIsOptional)
        this))
(JR/signature 'GDMultipleInstructionMetadata :jm_addParameter_4 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z" 'jm_addParameter_4)

    
(defn jm_useStandardParameters_1 [this p_type]
  (let [ l_type p_type]
        (JR/invoke (JR/fget this :conditionInstructionMetadata) :jm_useStandardRelationalOperatorParameters_1 l_type)
        (JR/invoke (JR/fget this :actionInstructionMetadata) :jm_useStandardOperatorParameters_1 l_type)
        this))
(JR/signature 'GDMultipleInstructionMetadata :jm_useStandardParameters_1 "Ljava/lang/String;" 'jm_useStandardParameters_1)



