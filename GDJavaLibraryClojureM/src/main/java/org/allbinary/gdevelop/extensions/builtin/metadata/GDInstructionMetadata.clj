;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDInstructionMetadata)

(JR/register 'GDInstructionMetadata nil '[])

(def jsv__PARAM (atom nil))
(def jsv__OF_PARAM0_ (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic__PARAM [] (JR/ensure-init jclinit-state jclinit) @jsv__PARAM)
(defn jstatic_set__PARAM [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv__PARAM v))
(defn jstatic__OF_PARAM0_ [] (JR/ensure-init jclinit-state jclinit) @jsv__OF_PARAM0_)
(defn jstatic_set__OF_PARAM0_ [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv__OF_PARAM0_ v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv__PARAM "_PARAM")
    (reset! jsv__OF_PARAM0_ " of _PARAM0_ ")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :parameterFactory nil)
  (JR/fdefault this :commonSeps nil)
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :name nil)
  (JR/fdefault this :fullname nil)
  (JR/fdefault this :description nil)
  (JR/fdefault this :sentence nil)
  (JR/fdefault this :group nil)
  (JR/fdefault this :icon nil)
  (JR/fdefault this :smallIcon nil)
  (JR/fdefault this :extensionNamespace nil)
  (JR/fdefault this :helpPath nil)
  (JR/fdefault this :canHaveSubInstructions false)
  (JR/fdefault this :isPrivate false)
  (JR/fdefault this :objectInstruction false)
  (JR/fdefault this :behaviorInstruction false)
  (JR/fdefault this :codeExtraInformation nil)
  (JR/fdefault this :parameterList nil)
  (JR/fdefault this :hidden false)
  (JR/fdefault this :usageComplexity 0)
    (JR/fset this :parameterFactory (JR/scall 'GDParameterFactory :jm_getInstance_0))
    (JR/fset this :commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :codeExtraInformation (GDExtraInformation/jnew_0))
    (JR/fset this :parameterList (BasicArrayListD/jnew_0))
    (JR/fset this :usageComplexity 5)
  this)

    
(defn jinit_8 [this p_extensionNamespace p_name p_fullname p_description p_sentence p_group p_icon p_smallIcon]
  (let [ l_extensionNamespace p_extensionNamespace l_name p_name l_fullname p_fullname l_description p_description l_sentence p_sentence l_group p_group l_icon p_icon l_smallIcon p_smallIcon]
    nil (jinitfields this)
        (JR/fset this :extensionNamespace l_extensionNamespace)
        (JR/fset this :name l_name)
        (JR/fset this :fullname l_fullname)
        (JR/fset this :description l_description)
        (JR/fset this :sentence l_sentence)
        (JR/fset this :group l_group)
        (JR/fset this :icon l_icon)
        (JR/fset this :smallIcon l_smallIcon)
        (JR/fset this :helpPath (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING))
        (JR/fset this :canHaveSubInstructions false)
        (JR/fset this :hidden false)
        (JR/fset this :isPrivate false)
        (JR/fset this :objectInstruction false)
        (JR/fset this :behaviorInstruction false))
  this)

(defn jnew_8 [p_extensionNamespace p_name p_fullname p_description p_sentence p_group p_icon p_smallIcon ]
  (let [o (JR/alloc 'GDInstructionMetadata)] (jinit_8 o p_extensionNamespace p_name p_fullname p_description p_sentence p_group p_icon p_smallIcon) o))

    
(defn jm_addParameter_4 [this p_type p_description p_optionalObjectType p_parameterIsOptional]
  (let [ l_type p_type l_description p_description l_optionalObjectType p_optionalObjectType l_parameterIsOptional p_parameterIsOptional l_supplementaryInformation (volatile! nil) l_parameterMetadata (volatile! nil)]
        (vreset! l_supplementaryInformation (if (or (JR/invoke (JR/fget this :parameterFactory) :jm_isObject_1 l_type) (JR/invoke (JR/fget this :parameterFactory) :jm_isBehavior_1 l_type)) (if (JR/invoke l_optionalObjectType :jm_isEmpty_0) (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING) (str (JR/s (JR/fget this :extensionNamespace)) (JR/s l_optionalObjectType))) l_optionalObjectType))
        (vreset! l_parameterMetadata (GDParameterMetadata/jnew_5 l_type @l_supplementaryInformation l_parameterIsOptional l_description false))
        (JR/invoke (JR/fget this :parameterList) :jm_add_1 @l_parameterMetadata)
        this))
(JR/signature 'GDInstructionMetadata :jm_addParameter_4 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z" 'jm_addParameter_4)

    
(defn jm_addCodeOnlyParameter_2 [this p_type p_supplementaryInformation]
  (let [ l_type p_type l_supplementaryInformation p_supplementaryInformation l_parameterMetadata (volatile! nil)]
        (vreset! l_parameterMetadata (GDParameterMetadata/jnew_5 l_type l_supplementaryInformation false (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING) false))
        (JR/invoke (JR/fget this :parameterList) :jm_add_1 @l_parameterMetadata)
        this))
(JR/signature 'GDInstructionMetadata :jm_addCodeOnlyParameter_2 "Ljava/lang/String;Ljava/lang/String;" 'jm_addCodeOnlyParameter_2)

    
(defn jm_useStandardRelationalOperatorParameters_1 [this p_type]
  (let [ l_type p_type l_operatorParamIndex (volatile! nil) l_valueParamIndex (volatile! nil) l_stringBuilder (volatile! nil)]
        (JR/invoke (JR/fget this :codeExtraInformation) :jm_setManipulatedType_1 l_type)
        (JR/invoke this :jm_addParameter_4 (JR/fget (JR/fget this :parameterFactory) :RELATIONAL_OPERATOR) "Sign of the test" (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING) false)
        (JR/invoke this :jm_addParameter_4 (if (JR/eq l_type (JR/fget (JR/fget this :parameterFactory) :NUMBER)) (JR/fget (JR/fget this :parameterFactory) :EXPRESSION) l_type) "Value to compare" (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING) false)
        (vreset! l_operatorParamIndex (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :parameterList) :jm_size_0) 2)))
        (vreset! l_valueParamIndex (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :parameterList) :jm_size_0) 1)))
        (if (or (JR/fget this :objectInstruction) (JR/fget this :behaviorInstruction))
            (do
            (vreset! l_stringBuilder (JR/jvm-new java.lang.StringBuilder))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget this :sentence))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__OF_PARAM0_))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_operatorParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :SPACE))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_valueParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/fset this :sentence (JR/to-string-of @l_stringBuilder)))
            (do
            (vreset! l_stringBuilder (JR/jvm-new java.lang.StringBuilder))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget this :sentence))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :SPACE))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_operatorParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :SPACE))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_valueParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/fset this :sentence (JR/to-string-of @l_stringBuilder))))
        this))
(JR/signature 'GDInstructionMetadata :jm_useStandardRelationalOperatorParameters_1 "Ljava/lang/String;" 'jm_useStandardRelationalOperatorParameters_1)

    
(defn jm_setParameterLongDescription_1 [this p_longDescription]
  (let [ l_longDescription p_longDescription l_gdParameterMetadata (volatile! nil)]
        (if (> (JR/invoke (JR/fget this :parameterList) :jm_size_0) 0)
            (do
            (vreset! l_gdParameterMetadata (JR/invoke (JR/fget this :parameterList) :jm_get_1 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :parameterList) :jm_size_0) 1))))
            (JR/invoke @l_gdParameterMetadata :jm_setLongDescription_1 l_longDescription)))
        this))
(JR/signature 'GDInstructionMetadata :jm_setParameterLongDescription_1 "Ljava/lang/String;" 'jm_setParameterLongDescription_1)

    
(defn jm_setDefaultValue_1 [this p_defaultValue]
  (let [ l_defaultValue p_defaultValue l_gdParameterMetadata (volatile! nil)]
        (if (> (JR/invoke (JR/fget this :parameterList) :jm_size_0) 0)
            (do
            (vreset! l_gdParameterMetadata (JR/invoke (JR/fget this :parameterList) :jm_get_1 (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :parameterList) :jm_size_0) 1))))
            (JR/invoke @l_gdParameterMetadata :jm_setDefaultValue_1 l_defaultValue)))
        this))
(JR/signature 'GDInstructionMetadata :jm_setDefaultValue_1 "Ljava/lang/String;" 'jm_setDefaultValue_1)

    
(defn jm_setHidden_0 [this]
  (let []
        (JR/fset this :hidden true)
        this))

    
(defn jm_useStandardOperatorParameters_1 [this p_type]
  (let [ l_type p_type l_operatorParamIndex (volatile! nil) l_valueParamIndex (volatile! nil) l_stringBuilder (volatile! nil)]
        (JR/invoke (JR/fget this :codeExtraInformation) :jm_setManipulatedType_1 l_type)
        (JR/invoke this :jm_addParameter_4 (JR/fget (JR/fget this :parameterFactory) :OPERATOR) "Modification's sign" (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING) false)
        (JR/invoke this :jm_addParameter_4 (if (JR/eq l_type (JR/fget (JR/fget this :parameterFactory) :NUMBER)) (JR/fget (JR/fget this :parameterFactory) :EXPRESSION) l_type) "Value" (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :NULL_STRING) false)
        (vreset! l_operatorParamIndex (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :parameterList) :jm_size_0) 2)))
        (vreset! l_valueParamIndex (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :parameterList) :jm_size_0) 1)))
        (if (or (JR/fget this :objectInstruction) (JR/fget this :behaviorInstruction))
            (do
            (vreset! l_stringBuilder (JR/jvm-new java.lang.StringBuilder))
            (JR/invoke @l_stringBuilder :jm_append_1 "Change ")
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget this :sentence))
            (JR/invoke @l_stringBuilder :jm_append_1 " of _PARAM0_: ")
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_operatorParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :SPACE))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_valueParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/fset this :sentence (JR/to-string-of @l_stringBuilder)))
            (do
            (vreset! l_stringBuilder (JR/jvm-new java.lang.StringBuilder))
            (JR/invoke @l_stringBuilder :jm_append_1 "Change ")
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget this :sentence))
            (JR/invoke @l_stringBuilder :jm_append_1 ": ")
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_operatorParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :SPACE))
            (JR/invoke @l_stringBuilder :jm_append_1 (GDInstructionMetadata/jstatic__PARAM))
            (JR/invoke @l_stringBuilder :jm_append_1 @l_valueParamIndex)
            (JR/invoke @l_stringBuilder :jm_append_1 (JR/fget (JR/fget this :commonSeps) :UNDERSCORE))
            (JR/fset this :sentence (JR/to-string-of @l_stringBuilder))))
        this))
(JR/signature 'GDInstructionMetadata :jm_useStandardOperatorParameters_1 "Ljava/lang/String;" 'jm_useStandardOperatorParameters_1)

    
(defn jm_markAsSimple_0 [this]
  (let []
        (JR/fset this :usageComplexity 2)
        this))

    
(defn jm_markAsAdvanced_0 [this]
  (let []
        (JR/fset this :usageComplexity 7)
        this))

    
(defn jm_markAsComplex_0 [this]
  (let []
        (JR/fset this :usageComplexity 9)
        this))



