# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../../../java/lang/StringBuilder :as StringBuilder)
(defn- GDParameterFactory/jm_getInstance [& args] (JR/call jfile "./GDParameterFactory" "jm_getInstance" args))
(defn- GDExtraInformation/jnew_0 [& args] (JR/call jfile "./GDExtraInformation" "jnew_0" args))
(defn- GDParameterMetadata/jnew_5 [& args] (JR/call jfile "./GDParameterMetadata" "jnew_5" args))

# Java class GDInstructionMetadata
(var jproto nil)
(var jcell__PARAM :jnone)
(var jstatic__PARAM nil)
(var jsetstatic__PARAM nil)
(var jcell__OF_PARAM0_ :jnone)
(var jstatic__OF_PARAM0_ nil)
(var jsetstatic__OF_PARAM0_ nil)
(var jnew_8 nil)
(var jm_addParameter nil)
(var jm_addCodeOnlyParameter nil)
(var jm_useStandardRelationalOperatorParameters nil)
(var jm_setParameterLongDescription nil)
(var jm_setDefaultValue nil)
(var jm_setHidden nil)
(var jm_useStandardOperatorParameters nil)
(var jm_markAsSimple nil)
(var jm_markAsAdvanced nil)
(var jm_markAsComplex nil)

(set jstatic__PARAM (fn jstatic__PARAM []
  (when (= jcell__PARAM :jnone) (set jcell__PARAM "_PARAM"))
  jcell__PARAM))
(set jsetstatic__PARAM (fn jsetstatic__PARAM [value] (set jcell__PARAM value)))

(set jstatic__OF_PARAM0_ (fn jstatic__OF_PARAM0_ []
  (when (= jcell__OF_PARAM0_ :jnone) (set jcell__OF_PARAM0_ " of _PARAM0_ "))
  jcell__OF_PARAM0_))
(set jsetstatic__OF_PARAM0_ (fn jsetstatic__OF_PARAM0_ [value] (set jcell__OF_PARAM0_ value)))

    
(set jnew_8 (fn jnew_8 [_extensionNamespace _name _fullname _description _sentence _group _icon _smallIcon]
    (var this (JR/constructorTable @{:jclass "GDInstructionMetadata" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata" :f_parameterFactory nil :f_commonSeps nil :f_stringUtil nil :f_name nil :f_fullname nil :f_description nil :f_sentence nil :f_group nil :f_icon nil :f_smallIcon nil :f_extensionNamespace nil :f_helpPath nil :f_canHaveSubInstructions false :f_isPrivate false :f_objectInstruction false :f_behaviorInstruction false :f_codeExtraInformation nil :f_parameterList nil :f_hidden false :f_usageComplexity 0} jproto))
    (put this :f_parameterFactory (GDParameterFactory/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_codeExtraInformation (GDExtraInformation/jnew_0))
    (put this :f_parameterList (BasicArrayListD/jnew_0))
    
    (put this :f_usageComplexity 5)
        (set (this :f_extensionNamespace) _extensionNamespace)
        (set (this :f_name) _name)
        (set (this :f_fullname) _fullname)
        (set (this :f_description) _description)
        (set (this :f_sentence) _sentence)
        (set (this :f_group) _group)
        (set (this :f_icon) _icon)
        (set (this :f_smallIcon) _smallIcon)
        (set (this :f_helpPath) ((this :f_stringUtil) :f_EMPTY_STRING))
        (set (this :f_canHaveSubInstructions) false)
        (set (this :f_hidden) false)
        (set (this :f_isPrivate) false)
        (set (this :f_objectInstruction) false)
        (set (this :f_behaviorInstruction) false)
    this))
    
(set jm_addParameter (fn jm_addParameter [this _type _description _optionalObjectType _parameterIsOptional]
        (var _supplementaryInformation (if (or (JR/invoke (this :f_parameterFactory) :jm_isObject _type) (JR/invoke (this :f_parameterFactory) :jm_isBehavior _type)) (if (= _optionalObjectType "") ((this :f_stringUtil) :f_EMPTY_STRING) (string (this :f_extensionNamespace) _optionalObjectType)) _optionalObjectType))
        (var _parameterMetadata (GDParameterMetadata/jnew_5 _type _supplementaryInformation _parameterIsOptional _description false))
        (JR/invoke (this :f_parameterList) :jm_add _parameterMetadata)
        this))
    
(set jm_addCodeOnlyParameter (fn jm_addCodeOnlyParameter [this _type _supplementaryInformation]
        (var _parameterMetadata (GDParameterMetadata/jnew_5 _type _supplementaryInformation false ((this :f_stringUtil) :f_EMPTY_STRING) false))
        (JR/invoke (this :f_parameterList) :jm_add _parameterMetadata)
        this))
    
(set jm_useStandardRelationalOperatorParameters (fn jm_useStandardRelationalOperatorParameters [this _type]
        (JR/invoke (this :f_codeExtraInformation) :jm_setManipulatedType _type)
        (JR/invoke this :jm_addParameter ((this :f_parameterFactory) :f_RELATIONAL_OPERATOR) "Sign of the test" ((StringUtil/jm_getInstance) :f_NULL_STRING) false)
        (JR/invoke this :jm_addParameter (if (= _type ((this :f_parameterFactory) :f_NUMBER)) ((this :f_parameterFactory) :f_EXPRESSION) _type) "Value to compare" ((StringUtil/jm_getInstance) :f_NULL_STRING) false)
        (var _operatorParamIndex (JR/i32 (- (JR/invoke (this :f_parameterList) :jm_size) 2)))
        (var _valueParamIndex (JR/i32 (- (JR/invoke (this :f_parameterList) :jm_size) 1)))
        (if (or (this :f_objectInstruction) (this :f_behaviorInstruction))
            (do
            (var _stringBuilder (StringBuilder/jnew_0))
            (JR/invoke _stringBuilder :jm_append (this :f_sentence))
            (JR/invoke _stringBuilder :jm_append (jstatic__OF_PARAM0_))
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _operatorParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_SPACE))
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _valueParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (set (this :f_sentence) (JR/invoke _stringBuilder :jm_toString)))
            (do
            (var _stringBuilder (StringBuilder/jnew_0))
            (JR/invoke _stringBuilder :jm_append (this :f_sentence))
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_SPACE))
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _operatorParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_SPACE))
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _valueParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (set (this :f_sentence) (JR/invoke _stringBuilder :jm_toString))))
        this))
    
(set jm_setParameterLongDescription (fn jm_setParameterLongDescription [this _longDescription]
        (if (> (JR/invoke (this :f_parameterList) :jm_size) 0)
            (do
            (var _gdParameterMetadata (JR/invoke (this :f_parameterList) :jm_get (JR/i32 (- (JR/invoke (this :f_parameterList) :jm_size) 1))))
            (JR/invoke _gdParameterMetadata :jm_setLongDescription _longDescription)))
        this))
    
(set jm_setDefaultValue (fn jm_setDefaultValue [this _defaultValue]
        (if (> (JR/invoke (this :f_parameterList) :jm_size) 0)
            (do
            (var _gdParameterMetadata (JR/invoke (this :f_parameterList) :jm_get (JR/i32 (- (JR/invoke (this :f_parameterList) :jm_size) 1))))
            (JR/invoke _gdParameterMetadata :jm_setDefaultValue _defaultValue)))
        this))
    
(set jm_setHidden (fn jm_setHidden [this]
        (set (this :f_hidden) true)
        this))
    
(set jm_useStandardOperatorParameters (fn jm_useStandardOperatorParameters [this _type]
        (JR/invoke (this :f_codeExtraInformation) :jm_setManipulatedType _type)
        (JR/invoke this :jm_addParameter ((this :f_parameterFactory) :f_OPERATOR) "Modification's sign" ((StringUtil/jm_getInstance) :f_NULL_STRING) false)
        (JR/invoke this :jm_addParameter (if (= _type ((this :f_parameterFactory) :f_NUMBER)) ((this :f_parameterFactory) :f_EXPRESSION) _type) "Value" ((StringUtil/jm_getInstance) :f_NULL_STRING) false)
        (var _operatorParamIndex (JR/i32 (- (JR/invoke (this :f_parameterList) :jm_size) 2)))
        (var _valueParamIndex (JR/i32 (- (JR/invoke (this :f_parameterList) :jm_size) 1)))
        (if (or (this :f_objectInstruction) (this :f_behaviorInstruction))
            (do
            (var _stringBuilder (StringBuilder/jnew_0))
            (JR/invoke _stringBuilder :jm_append "Change ")
            (JR/invoke _stringBuilder :jm_append (this :f_sentence))
            (JR/invoke _stringBuilder :jm_append " of _PARAM0_: ")
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _operatorParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_SPACE))
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _valueParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (set (this :f_sentence) (JR/invoke _stringBuilder :jm_toString)))
            (do
            (var _stringBuilder (StringBuilder/jnew_0))
            (JR/invoke _stringBuilder :jm_append "Change ")
            (JR/invoke _stringBuilder :jm_append (this :f_sentence))
            (JR/invoke _stringBuilder :jm_append ": ")
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _operatorParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_SPACE))
            (JR/invoke _stringBuilder :jm_append (jstatic__PARAM))
            (JR/invoke _stringBuilder :jm_append _valueParamIndex)
            (JR/invoke _stringBuilder :jm_append ((this :f_commonSeps) :f_UNDERSCORE))
            (set (this :f_sentence) (JR/invoke _stringBuilder :jm_toString))))
        this))
    
(set jm_markAsSimple (fn jm_markAsSimple [this]
        (set (this :f_usageComplexity) 2)
        this))
    
(set jm_markAsAdvanced (fn jm_markAsAdvanced [this]
        (set (this :f_usageComplexity) 7)
        this))
    
(set jm_markAsComplex (fn jm_markAsComplex [this]
        (set (this :f_usageComplexity) 9)
        this))

(set jproto @{:java-type "GDInstructionMetadata" :java-interfaces [] :jm_addParameter jm_addParameter :types_jm_addParameter_4 ["Any" "String" "String" "String" "BOOLEAN" ]  :jm_addParameter_4 jm_addParameter :jm_addCodeOnlyParameter jm_addCodeOnlyParameter :types_jm_addCodeOnlyParameter_2 ["Any" "String" "String" ]  :jm_addCodeOnlyParameter_2 jm_addCodeOnlyParameter :jm_useStandardRelationalOperatorParameters jm_useStandardRelationalOperatorParameters :types_jm_useStandardRelationalOperatorParameters_1 ["Any" "String" ]  :jm_useStandardRelationalOperatorParameters_1 jm_useStandardRelationalOperatorParameters :jm_setParameterLongDescription jm_setParameterLongDescription :types_jm_setParameterLongDescription_1 ["Any" "String" ]  :jm_setParameterLongDescription_1 jm_setParameterLongDescription :jm_setDefaultValue jm_setDefaultValue :types_jm_setDefaultValue_1 ["Any" "String" ]  :jm_setDefaultValue_1 jm_setDefaultValue :jm_setHidden jm_setHidden :jm_setHidden_0 jm_setHidden :jm_useStandardOperatorParameters jm_useStandardOperatorParameters :types_jm_useStandardOperatorParameters_1 ["Any" "String" ]  :jm_useStandardOperatorParameters_1 jm_useStandardOperatorParameters :jm_markAsSimple jm_markAsSimple :jm_markAsSimple_0 jm_markAsSimple :jm_markAsAdvanced jm_markAsAdvanced :jm_markAsAdvanced_0 jm_markAsAdvanced :jm_markAsComplex jm_markAsComplex :jm_markAsComplex_0 jm_markAsComplex})


