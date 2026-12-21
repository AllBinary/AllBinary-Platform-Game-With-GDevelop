;; 
;; GDevelop to AllBinary Core 
;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;; reserved. This project is released under the MIT License.  
;; Generated Code Do Not Modify
;; package org.allbinary.gdevelop.extensions.builtin.metadata

(ns GDBehaviorMetadata)

(JR/register 'GDBehaviorMetadata nil '[])

(def jsv_RETURN_ (atom nil))
(def jsv_COMPARE_ (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_RETURN_ [] (JR/ensure-init jclinit-state jclinit) @jsv_RETURN_)
(defn jstatic_set_RETURN_ [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RETURN_ v))
(defn jstatic_COMPARE_ [] (JR/ensure-init jclinit-state jclinit) @jsv_COMPARE_)
(defn jstatic_set_COMPARE_ [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_COMPARE_ v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_RETURN_ "Return ")
    (reset! jsv_COMPARE_ "Compare ")
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :commonSeps nil)
  (JR/fdefault this :parameterFactory nil)
  (JR/fdefault this :extensionNamespace nil)
  (JR/fdefault this :aname nil)
  (JR/fdefault this :fullname nil)
  (JR/fdefault this :defaultName nil)
  (JR/fdefault this :description nil)
  (JR/fdefault this :group nil)
  (JR/fdefault this :icon24x24 nil)
  (JR/fdefault this :className nil)
  (JR/fdefault this :behavior nil)
  (JR/fdefault this :behaviorsSharedData nil)
  (JR/fdefault this :conditionInstructionMetadataList nil)
  (JR/fdefault this :actionInstructionMetadataList nil)
  (JR/fdefault this :nameToConditionInstructionMetadataMap nil)
  (JR/fdefault this :nameToActionInstructionMetadataMap nil)
  (JR/fdefault this :nameToExpressionMetadataMap nil)
  (JR/fdefault this :nameToStrExpressionMetadataMap nil)
    (JR/fset this :commonSeps (JR/scall 'CommonSeps :jm_getInstance_0))
    (JR/fset this :parameterFactory (JR/scall 'GDParameterFactory :jm_getInstance_0))
    (JR/fset this :conditionInstructionMetadataList (BasicArrayListD/jnew_0))
    (JR/fset this :actionInstructionMetadataList (BasicArrayListD/jnew_0))
    (JR/fset this :nameToConditionInstructionMetadataMap (ABHashMap/jnew_0))
    (JR/fset this :nameToActionInstructionMetadataMap (ABHashMap/jnew_0))
    (JR/fset this :nameToExpressionMetadataMap (ABHashMap/jnew_0))
    (JR/fset this :nameToStrExpressionMetadataMap (ABHashMap/jnew_0))
  this)

    
(defn jinit_10 [this p_extensionNamespace p_name p_fullname p_defaultName p_description p_group p_icon24x24 p_className p_behavior p_behaviorsSharedData]
  (let [ l_extensionNamespace p_extensionNamespace l_name p_name l_fullname p_fullname l_defaultName p_defaultName l_description p_description l_group p_group l_icon24x24 p_icon24x24 l_className p_className l_behavior p_behavior l_behaviorsSharedData p_behaviorsSharedData]
    nil (jinitfields this)
        (JR/fset this :extensionNamespace l_extensionNamespace)
        (JR/fset this :aname l_name)
        (JR/fset this :fullname l_fullname)
        (JR/fset this :defaultName l_defaultName)
        (JR/fset this :description l_description)
        (JR/fset this :group l_group)
        (JR/fset this :icon24x24 l_icon24x24)
        (JR/fset this :className l_className)
        (JR/fset this :behavior l_behavior)
        (JR/fset this :behaviorsSharedData l_behaviorsSharedData))
  this)

(defn jnew_10 [p_extensionNamespace p_name p_fullname p_defaultName p_description p_group p_icon24x24 p_className p_behavior p_behaviorsSharedData ]
  (let [o (JR/alloc 'GDBehaviorMetadata)] (jinit_10 o p_extensionNamespace p_name p_fullname p_defaultName p_description p_group p_icon24x24 p_className p_behavior p_behaviorsSharedData) o))

    
(defn jm_addCondition_7 [this p_name p_fullname p_description p_sentence p_group p_icon p_smallicon]
  (let [ l_name p_name l_fullname p_fullname l_description p_description l_sentence p_sentence l_group p_group l_icon p_icon l_smallicon p_smallicon l_nameWithNamespace (volatile! nil) l_instructionMetadata (volatile! nil)]
        (vreset! l_nameWithNamespace (if (JR/invoke (JR/fget this :extensionNamespace) :jm_isEmpty_0) l_name (str (JR/s (JR/fget this :extensionNamespace)) (JR/s l_name))))
        (vreset! l_instructionMetadata (GDInstructionMetadata/jnew_8 (JR/fget this :extensionNamespace) @l_nameWithNamespace l_fullname l_description l_sentence l_group l_icon l_smallicon))
        (JR/invoke (JR/fget this :conditionInstructionMetadataList) :jm_add_1 @l_instructionMetadata)
        @l_instructionMetadata))
(JR/signature 'GDBehaviorMetadata :jm_addCondition_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addCondition_7)

    
(defn jm_addAction_7 [this p_name p_fullname p_description p_sentence p_group p_icon p_smallicon]
  (let [ l_name p_name l_fullname p_fullname l_description p_description l_sentence p_sentence l_group p_group l_icon p_icon l_smallicon p_smallicon l_nameWithNamespace (volatile! nil) l_instructionMetadata (volatile! nil)]
        (vreset! l_nameWithNamespace (if (JR/invoke (JR/fget this :extensionNamespace) :jm_isEmpty_0) l_name (str (JR/s (JR/fget this :extensionNamespace)) (JR/s l_name))))
        (vreset! l_instructionMetadata (GDInstructionMetadata/jnew_8 (JR/fget this :extensionNamespace) @l_nameWithNamespace l_fullname l_description l_sentence l_group l_icon l_smallicon))
        (JR/invoke (JR/fget this :actionInstructionMetadataList) :jm_add_1 @l_instructionMetadata)
        @l_instructionMetadata))
(JR/signature 'GDBehaviorMetadata :jm_addAction_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addAction_7)

    
(defn jm_addScopedCondition_7 [this p_name p_fullname p_description p_sentence p_group p_icon p_smallicon]
  (let [ l_name p_name l_fullname p_fullname l_description p_description l_sentence p_sentence l_group p_group l_icon p_icon l_smallicon p_smallicon l_nameWithNamespace (volatile! nil) l_instructionMetadata (volatile! nil)]
        (vreset! l_nameWithNamespace (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/jvm-new java.lang.StringBuilder) :jm_append_1 (GDBehaviorMetadata/jm_getName_0 this)) :jm_append_1 (JR/fget (JR/scall 'GDPlatformExtension :jm_getInstance_0) :NAMESPACE_SEP)) :jm_append_1 l_name)))
        (vreset! l_instructionMetadata (GDInstructionMetadata/jnew_8 (JR/fget this :extensionNamespace) @l_nameWithNamespace l_fullname l_description l_sentence l_group l_icon l_smallicon))
        (JR/invoke (JR/fget this :nameToConditionInstructionMetadataMap) :jm_put_2 @l_nameWithNamespace @l_instructionMetadata)
        @l_instructionMetadata))
(JR/signature 'GDBehaviorMetadata :jm_addScopedCondition_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addScopedCondition_7)

    
(defn jm_addScopedAction_7 [this p_name p_fullname p_description p_sentence p_group p_icon p_smallicon]
  (let [ l_name p_name l_fullname p_fullname l_description p_description l_sentence p_sentence l_group p_group l_icon p_icon l_smallicon p_smallicon l_nameWithNamespace (volatile! nil) l_instructionMetadata (volatile! nil)]
        (vreset! l_nameWithNamespace (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/jvm-new java.lang.StringBuilder) :jm_append_1 (GDBehaviorMetadata/jm_getName_0 this)) :jm_append_1 (JR/fget (JR/scall 'GDPlatformExtension :jm_getInstance_0) :NAMESPACE_SEP)) :jm_append_1 l_name)))
        (vreset! l_instructionMetadata (GDInstructionMetadata/jnew_8 (JR/fget this :extensionNamespace) @l_nameWithNamespace l_fullname l_description l_sentence l_group l_icon l_smallicon))
        (JR/invoke (JR/fget this :nameToActionInstructionMetadataMap) :jm_put_2 @l_nameWithNamespace @l_instructionMetadata)
        @l_instructionMetadata))
(JR/signature 'GDBehaviorMetadata :jm_addScopedAction_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addScopedAction_7)

    
(defn jm_addExpression_5 [this p_name p_fullname p_description p_group p_smallicon]
  (let [ l_name p_name l_fullname p_fullname l_description p_description l_group p_group l_smallicon p_smallicon l_expressionMetadata (volatile! nil)]
        (vreset! l_expressionMetadata (GDExpressionMetadata/jnew_7 (JR/fget (JR/fget this :parameterFactory) :NUMBER) (JR/fget this :extensionNamespace) l_name l_fullname l_description l_group l_smallicon))
        (JR/invoke (JR/fget this :nameToExpressionMetadataMap) :jm_put_2 l_name @l_expressionMetadata)
        @l_expressionMetadata))
(JR/signature 'GDBehaviorMetadata :jm_addExpression_5 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addExpression_5)

    
(defn jm_addStrExpression_5 [this p_name p_fullname p_description p_group p_smallicon]
  (let [ l_name p_name l_fullname p_fullname l_description p_description l_group p_group l_smallicon p_smallicon l_expressionMetadata (volatile! nil)]
        (vreset! l_expressionMetadata (GDExpressionMetadata/jnew_7 (JR/fget (JR/fget this :parameterFactory) :STRING) (JR/fget this :extensionNamespace) l_name l_fullname l_description l_group l_smallicon))
        (JR/invoke (JR/fget this :nameToStrExpressionMetadataMap) :jm_put_2 l_name @l_expressionMetadata)
        @l_expressionMetadata))
(JR/signature 'GDBehaviorMetadata :jm_addStrExpression_5 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addStrExpression_5)

    
(defn jm_addExpressionAndConditionAndAction_7 [this p_type p_name p_fullname p_descriptionSubject p_sentenceName p_group p_icon]
  (let [ l_type p_type l_name p_name l_fullname p_fullname l_descriptionSubject p_descriptionSubject l_sentenceName p_sentenceName l_group p_group l_icon p_icon l_expression (volatile! nil) l_conditionInstructionMetadata (volatile! nil) l_actionInstructionMetadata (volatile! nil)]
        (vreset! l_expression (if (JR/eq l_type (JR/fget (JR/fget this :parameterFactory) :NUMBER)) (JR/invoke this :jm_addExpression_5 l_name l_fullname (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/jvm-new java.lang.StringBuilder) :jm_append_1 (GDBehaviorMetadata/jstatic_RETURN_)) :jm_append_1 l_descriptionSubject) :jm_append_1 (JR/fget (JR/fget this :commonSeps) :PERIOD))) l_group l_icon) (JR/invoke this :jm_addStrExpression_5 l_name l_fullname (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/jvm-new java.lang.StringBuilder) :jm_append_1 (GDBehaviorMetadata/jstatic_RETURN_)) :jm_append_1 l_descriptionSubject) :jm_append_1 (JR/fget (JR/fget this :commonSeps) :PERIOD))) l_group l_icon)))
        (vreset! l_conditionInstructionMetadata (JR/invoke this :jm_addScopedCondition_7 l_name l_fullname (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/jvm-new java.lang.StringBuilder) :jm_append_1 (GDBehaviorMetadata/jstatic_COMPARE_)) :jm_append_1 l_descriptionSubject) :jm_append_1 (JR/fget (JR/fget this :commonSeps) :PERIOD))) l_sentenceName l_group l_icon l_icon))
        (vreset! l_actionInstructionMetadata (JR/invoke this :jm_addScopedAction_7 (str (JR/s "Set") (JR/s l_name)) l_fullname (JR/to-string-of (JR/invoke (JR/invoke (JR/invoke (JR/jvm-new java.lang.StringBuilder) :jm_append_1 (GDBehaviorMetadata/jstatic_COMPARE_)) :jm_append_1 l_descriptionSubject) :jm_append_1 (JR/fget (JR/fget this :commonSeps) :PERIOD))) l_sentenceName l_group l_icon l_icon))
        (GDMultipleInstructionMetadata/jnew_3 @l_expression @l_conditionInstructionMetadata @l_actionInstructionMetadata)))
(JR/signature 'GDBehaviorMetadata :jm_addExpressionAndConditionAndAction_7 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_addExpressionAndConditionAndAction_7)

    
(defn jm_getName_0 [this]
  (let []
        (JR/fget (JR/fget this :behavior) :type)))



