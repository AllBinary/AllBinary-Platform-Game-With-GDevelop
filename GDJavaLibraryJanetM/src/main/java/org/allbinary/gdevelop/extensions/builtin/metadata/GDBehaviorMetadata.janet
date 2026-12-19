# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.metadata

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDPlatformExtension/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/extensions/GDPlatformExtension" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- ABHashMap/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/ABHashMap" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../../../java/lang/StringBuilder :as StringBuilder)
(defn- GDParameterFactory/jm_getInstance [& args] (JR/call jfile "./GDParameterFactory" "jm_getInstance" args))
(defn- GDInstructionMetadata/jnew_8 [& args] (JR/call jfile "./GDInstructionMetadata" "jnew_8" args))
(defn- GDExpressionMetadata/jnew_7 [& args] (JR/call jfile "./GDExpressionMetadata" "jnew_7" args))
(defn- GDMultipleInstructionMetadata/jnew_3 [& args] (JR/call jfile "./GDMultipleInstructionMetadata" "jnew_3" args))

# Java class GDBehaviorMetadata
(var jproto nil)
(var jcell_RETURN_ :jnone)
(var jstatic_RETURN_ nil)
(var jsetstatic_RETURN_ nil)
(var jcell_COMPARE_ :jnone)
(var jstatic_COMPARE_ nil)
(var jsetstatic_COMPARE_ nil)
(var jnew_10 nil)
(var jm_addCondition nil)
(var jm_addAction nil)
(var jm_addScopedCondition nil)
(var jm_addScopedAction nil)
(var jm_addExpression nil)
(var jm_addStrExpression nil)
(var jm_addExpressionAndConditionAndAction nil)
(var jm_getName nil)

(set jstatic_RETURN_ (fn jstatic_RETURN_ []
  (when (= jcell_RETURN_ :jnone) (set jcell_RETURN_ "Return "))
  jcell_RETURN_))
(set jsetstatic_RETURN_ (fn jsetstatic_RETURN_ [value] (set jcell_RETURN_ value)))

(set jstatic_COMPARE_ (fn jstatic_COMPARE_ []
  (when (= jcell_COMPARE_ :jnone) (set jcell_COMPARE_ "Compare "))
  jcell_COMPARE_))
(set jsetstatic_COMPARE_ (fn jsetstatic_COMPARE_ [value] (set jcell_COMPARE_ value)))

    
(set jnew_10 (fn jnew_10 [_extensionNamespace _name _fullname _defaultName _description _group _icon24x24 _className _behavior _behaviorsSharedData]
    (var this (JR/constructorTable @{:jclass "GDBehaviorMetadata" :jname "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata" :f_commonSeps nil :f_parameterFactory nil :f_extensionNamespace nil :f_aname nil :f_fullname nil :f_defaultName nil :f_description nil :f_group nil :f_icon24x24 nil :f_className nil :f_behavior nil :f_behaviorsSharedData nil :f_conditionInstructionMetadataList nil :f_actionInstructionMetadataList nil :f_nameToConditionInstructionMetadataMap nil :f_nameToActionInstructionMetadataMap nil :f_nameToExpressionMetadataMap nil :f_nameToStrExpressionMetadataMap nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_parameterFactory (GDParameterFactory/jm_getInstance))
    
    
    
    
    
    
    
    
    
    
    (put this :f_conditionInstructionMetadataList (BasicArrayListD/jnew_0))
    (put this :f_actionInstructionMetadataList (BasicArrayListD/jnew_0))
    (put this :f_nameToConditionInstructionMetadataMap (ABHashMap/jnew_0))
    (put this :f_nameToActionInstructionMetadataMap (ABHashMap/jnew_0))
    (put this :f_nameToExpressionMetadataMap (ABHashMap/jnew_0))
    (put this :f_nameToStrExpressionMetadataMap (ABHashMap/jnew_0))
        (set (this :f_extensionNamespace) _extensionNamespace)
        (set (this :f_aname) _name)
        (set (this :f_fullname) _fullname)
        (set (this :f_defaultName) _defaultName)
        (set (this :f_description) _description)
        (set (this :f_group) _group)
        (set (this :f_icon24x24) _icon24x24)
        (set (this :f_className) _className)
        (set (this :f_behavior) _behavior)
        (set (this :f_behaviorsSharedData) _behaviorsSharedData)
    this))
    
(set jm_addCondition (fn jm_addCondition [this _name _fullname _description _sentence _group _icon _smallicon]
        (var _nameWithNamespace (if (= (this :f_extensionNamespace) "") _name (string (this :f_extensionNamespace) _name)))
        (var _instructionMetadata (GDInstructionMetadata/jnew_8 (this :f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR/invoke (this :f_conditionInstructionMetadataList) :jm_add _instructionMetadata)
        _instructionMetadata))
    
(set jm_addAction (fn jm_addAction [this _name _fullname _description _sentence _group _icon _smallicon]
        (var _nameWithNamespace (if (= (this :f_extensionNamespace) "") _name (string (this :f_extensionNamespace) _name)))
        (var _instructionMetadata (GDInstructionMetadata/jnew_8 (this :f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR/invoke (this :f_actionInstructionMetadataList) :jm_add _instructionMetadata)
        _instructionMetadata))
    
(set jm_addScopedCondition (fn jm_addScopedCondition [this _name _fullname _description _sentence _group _icon _smallicon]
        (var _nameWithNamespace (JR/toString (JR/invoke (JR/invoke (JR/invoke (StringBuilder/jnew_0) :jm_append (JR/invoke this :jm_getName)) :jm_append ((GDPlatformExtension/jm_getInstance) :f_NAMESPACE_SEP)) :jm_append _name)))
        (var _instructionMetadata (GDInstructionMetadata/jnew_8 (this :f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR/invoke (this :f_nameToConditionInstructionMetadataMap) :jm_put _nameWithNamespace _instructionMetadata)
        _instructionMetadata))
    
(set jm_addScopedAction (fn jm_addScopedAction [this _name _fullname _description _sentence _group _icon _smallicon]
        (var _nameWithNamespace (JR/toString (JR/invoke (JR/invoke (JR/invoke (StringBuilder/jnew_0) :jm_append (JR/invoke this :jm_getName)) :jm_append ((GDPlatformExtension/jm_getInstance) :f_NAMESPACE_SEP)) :jm_append _name)))
        (var _instructionMetadata (GDInstructionMetadata/jnew_8 (this :f_extensionNamespace) _nameWithNamespace _fullname _description _sentence _group _icon _smallicon))
        (JR/invoke (this :f_nameToActionInstructionMetadataMap) :jm_put _nameWithNamespace _instructionMetadata)
        _instructionMetadata))
    
(set jm_addExpression (fn jm_addExpression [this _name _fullname _description _group _smallicon]
        (var _expressionMetadata (GDExpressionMetadata/jnew_7 ((this :f_parameterFactory) :f_NUMBER) (this :f_extensionNamespace) _name _fullname _description _group _smallicon))
        (JR/invoke (this :f_nameToExpressionMetadataMap) :jm_put _name _expressionMetadata)
        _expressionMetadata))
    
(set jm_addStrExpression (fn jm_addStrExpression [this _name _fullname _description _group _smallicon]
        (var _expressionMetadata (GDExpressionMetadata/jnew_7 ((this :f_parameterFactory) :f_STRING) (this :f_extensionNamespace) _name _fullname _description _group _smallicon))
        (JR/invoke (this :f_nameToStrExpressionMetadataMap) :jm_put _name _expressionMetadata)
        _expressionMetadata))
    
(set jm_addExpressionAndConditionAndAction (fn jm_addExpressionAndConditionAndAction [this _type _name _fullname _descriptionSubject _sentenceName _group _icon]
        (var _expression (if (= _type ((this :f_parameterFactory) :f_NUMBER)) (JR/invoke this :jm_addExpression _name _fullname (JR/toString (JR/invoke (JR/invoke (JR/invoke (StringBuilder/jnew_0) :jm_append (jstatic_RETURN_)) :jm_append _descriptionSubject) :jm_append ((this :f_commonSeps) :f_PERIOD))) _group _icon) (JR/invoke this :jm_addStrExpression _name _fullname (JR/toString (JR/invoke (JR/invoke (JR/invoke (StringBuilder/jnew_0) :jm_append (jstatic_RETURN_)) :jm_append _descriptionSubject) :jm_append ((this :f_commonSeps) :f_PERIOD))) _group _icon)))
        (var _conditionInstructionMetadata (JR/invoke this :jm_addScopedCondition _name _fullname (JR/toString (JR/invoke (JR/invoke (JR/invoke (StringBuilder/jnew_0) :jm_append (jstatic_COMPARE_)) :jm_append _descriptionSubject) :jm_append ((this :f_commonSeps) :f_PERIOD))) _sentenceName _group _icon _icon))
        (var _actionInstructionMetadata (JR/invoke this :jm_addScopedAction (string "Set" _name) _fullname (JR/toString (JR/invoke (JR/invoke (JR/invoke (StringBuilder/jnew_0) :jm_append (jstatic_COMPARE_)) :jm_append _descriptionSubject) :jm_append ((this :f_commonSeps) :f_PERIOD))) _sentenceName _group _icon _icon))
        (GDMultipleInstructionMetadata/jnew_3 _expression _conditionInstructionMetadata _actionInstructionMetadata)))
    
(set jm_getName (fn jm_getName [this]
        ((this :f_behavior) :f_type)))

(set jproto @{:java-type "GDBehaviorMetadata" :java-interfaces [] :jm_addCondition jm_addCondition :types_jm_addCondition_7 ["Any" "String" "String" "String" "String" "String" "String" "String" ]  :jm_addCondition_7 jm_addCondition :jm_addAction jm_addAction :types_jm_addAction_7 ["Any" "String" "String" "String" "String" "String" "String" "String" ]  :jm_addAction_7 jm_addAction :jm_addScopedCondition jm_addScopedCondition :types_jm_addScopedCondition_7 ["Any" "String" "String" "String" "String" "String" "String" "String" ]  :jm_addScopedCondition_7 jm_addScopedCondition :jm_addScopedAction jm_addScopedAction :types_jm_addScopedAction_7 ["Any" "String" "String" "String" "String" "String" "String" "String" ]  :jm_addScopedAction_7 jm_addScopedAction :jm_addExpression jm_addExpression :types_jm_addExpression_5 ["Any" "String" "String" "String" "String" "String" ]  :jm_addExpression_5 jm_addExpression :jm_addStrExpression jm_addStrExpression :types_jm_addStrExpression_5 ["Any" "String" "String" "String" "String" "String" ]  :jm_addStrExpression_5 jm_addStrExpression :jm_addExpressionAndConditionAndAction jm_addExpressionAndConditionAndAction :types_jm_addExpressionAndConditionAndAction_7 ["Any" "String" "String" "String" "String" "String" "String" "String" ]  :jm_addExpressionAndConditionAndAction_7 jm_addExpressionAndConditionAndAction :jm_getName jm_getName :jm_getName_0 jm_getName})


