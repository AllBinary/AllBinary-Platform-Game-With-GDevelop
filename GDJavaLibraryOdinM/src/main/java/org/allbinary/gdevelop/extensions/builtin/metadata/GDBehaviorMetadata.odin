/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata
// jimport org.allbinary.gdevelop.extensions.GDPlatformExtension
// jimport org.allbinary.gdevelop.project.GDProjectBehavior
// jimport org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.util.ABHashMap
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDBehaviorMetadata extends Object
// jfield GDBehaviorMetadata commonSeps parameterFactory extensionNamespace aname fullname defaultName description group icon24x24 className behavior behaviorsSharedData conditionInstructionMetadataList actionInstructionMetadataList nameToConditionInstructionMetadataMap nameToActionInstructionMetadataMap nameToExpressionMetadataMap nameToStrExpressionMetadataMap
GDBehaviorMetadata__sinit: i64 = 0;
GDBehaviorMetadata__sv_RETURN_: i64 = 0;
GDBehaviorMetadata__sget_RETURN_ :: proc() -> i64 { GDBehaviorMetadata__clinit(); return GDBehaviorMetadata__sv_RETURN_; }
GDBehaviorMetadata__sset_RETURN_ :: proc(v: i64) -> i64 { GDBehaviorMetadata__clinit(); GDBehaviorMetadata__sv_RETURN_ = v; return v; }
GDBehaviorMetadata__sv_COMPARE_: i64 = 0;
GDBehaviorMetadata__sget_COMPARE_ :: proc() -> i64 { GDBehaviorMetadata__clinit(); return GDBehaviorMetadata__sv_COMPARE_; }
GDBehaviorMetadata__sset_COMPARE_ :: proc(v: i64) -> i64 { GDBehaviorMetadata__clinit(); GDBehaviorMetadata__sv_COMPARE_ = v; return v; }
GDBehaviorMetadata__clinit :: proc() -> i64 {
    if GDBehaviorMetadata__sinit != 0 { return 0; }
    GDBehaviorMetadata__sinit = 1;
    Object__clinit();
    GDBehaviorMetadata__sv_RETURN_ = jr_str("Return ");
    GDBehaviorMetadata__sv_COMPARE_ = jr_str("Compare ");
    return 0;
}
GDBehaviorMetadata__initFields :: proc(this: i64) -> i64 {
    GDBehaviorMetadata__uset_commonSeps(this, CommonSeps__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_parameterFactory(this, GDParameterFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_conditionInstructionMetadataList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_actionInstructionMetadataList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_nameToConditionInstructionMetadataMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_nameToActionInstructionMetadataMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_nameToExpressionMetadataMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__uset_nameToStrExpressionMetadataMap(this, ABHashMap__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDBehaviorMetadata__init_10 :: proc(this: i64, p_extensionNamespace: i64, p_name: i64, p_fullname: i64, p_defaultName: i64, p_description: i64, p_group: i64, p_icon24x24: i64, p_className: i64, p_behavior: i64, p_behaviorsSharedData: i64) -> i64 {
    l_extensionNamespace: i64 = p_extensionNamespace;
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_defaultName: i64 = p_defaultName;
    l_description: i64 = p_description;
    l_group: i64 = p_group;
    l_icon24x24: i64 = p_icon24x24;
    l_className: i64 = p_className;
    l_behavior: i64 = p_behavior;
    l_behaviorsSharedData: i64 = p_behaviorsSharedData;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDBehaviorMetadata__initFields(this);
        GDBehaviorMetadata__uset_extensionNamespace(this, l_extensionNamespace);
        GDBehaviorMetadata__uset_aname(this, l_name);
        GDBehaviorMetadata__uset_fullname(this, l_fullname);
        GDBehaviorMetadata__uset_defaultName(this, l_defaultName);
        GDBehaviorMetadata__uset_description(this, l_description);
        GDBehaviorMetadata__uset_group(this, l_group);
        GDBehaviorMetadata__uset_icon24x24(this, l_icon24x24);
        GDBehaviorMetadata__uset_className(this, l_className);
        GDBehaviorMetadata__uset_behavior(this, l_behavior);
        GDBehaviorMetadata__uset_behaviorsSharedData(this, l_behaviorsSharedData);
    return 0;
}
GDBehaviorMetadata__new_10 :: proc(p_extensionNamespace: i64, p_name: i64, p_fullname: i64, p_defaultName: i64, p_description: i64, p_group: i64, p_icon24x24: i64, p_className: i64, p_behavior: i64, p_behaviorsSharedData: i64) -> i64 {
    GDBehaviorMetadata__clinit();
    this := jnew(jcid_GDBehaviorMetadata, jsize_GDBehaviorMetadata);
    GDBehaviorMetadata__init_10(this, p_extensionNamespace, p_name, p_fullname, p_defaultName, p_description, p_group, p_icon24x24, p_className, p_behavior, p_behaviorsSharedData);
    if jexc != 0 { return 0; }
    return this;
}
GDBehaviorMetadata__m_addCondition_7 :: proc(this: i64, p_name: i64, p_fullname: i64, p_description: i64, p_sentence: i64, p_group: i64, p_icon: i64, p_smallicon: i64) -> i64 {
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_sentence: i64 = p_sentence;
    l_group: i64 = p_group;
    l_icon: i64 = p_icon;
    l_smallicon: i64 = p_smallicon;
        l_nameWithNamespace: i64 = (l_name if jt(jm_isEmpty_0(GDBehaviorMetadata__uget_extensionNamespace(this))) else jr_concat(GDBehaviorMetadata__uget_extensionNamespace(this), l_name));
        if jexc != 0 { return 0; }
        l_instructionMetadata: i64 = GDInstructionMetadata__new_8(GDBehaviorMetadata__uget_extensionNamespace(this), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon);
        if jexc != 0 { return 0; }
        jm_add_1(GDBehaviorMetadata__uget_conditionInstructionMetadataList(this), l_instructionMetadata);
        if jexc != 0 { return 0; }
        { return l_instructionMetadata; }
    return 0;
}
GDBehaviorMetadata__m_addAction_7 :: proc(this: i64, p_name: i64, p_fullname: i64, p_description: i64, p_sentence: i64, p_group: i64, p_icon: i64, p_smallicon: i64) -> i64 {
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_sentence: i64 = p_sentence;
    l_group: i64 = p_group;
    l_icon: i64 = p_icon;
    l_smallicon: i64 = p_smallicon;
        l_nameWithNamespace: i64 = (l_name if jt(jm_isEmpty_0(GDBehaviorMetadata__uget_extensionNamespace(this))) else jr_concat(GDBehaviorMetadata__uget_extensionNamespace(this), l_name));
        if jexc != 0 { return 0; }
        l_instructionMetadata: i64 = GDInstructionMetadata__new_8(GDBehaviorMetadata__uget_extensionNamespace(this), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon);
        if jexc != 0 { return 0; }
        jm_add_1(GDBehaviorMetadata__uget_actionInstructionMetadataList(this), l_instructionMetadata);
        if jexc != 0 { return 0; }
        { return l_instructionMetadata; }
    return 0;
}
GDBehaviorMetadata__m_addScopedCondition_7 :: proc(this: i64, p_name: i64, p_fullname: i64, p_description: i64, p_sentence: i64, p_group: i64, p_icon: i64, p_smallicon: i64) -> i64 {
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_sentence: i64 = p_sentence;
    l_group: i64 = p_group;
    l_icon: i64 = p_icon;
    l_smallicon: i64 = p_smallicon;
        l_nameWithNamespace: i64 = jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringBuilder__new_0(), jm_getName_0(this)), jgetf_NAMESPACE_SEP(GDPlatformExtension__s_getInstance_0())), l_name));
        if jexc != 0 { return 0; }
        l_instructionMetadata: i64 = GDInstructionMetadata__new_8(GDBehaviorMetadata__uget_extensionNamespace(this), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon);
        if jexc != 0 { return 0; }
        jm_put_2(GDBehaviorMetadata__uget_nameToConditionInstructionMetadataMap(this), l_nameWithNamespace, l_instructionMetadata);
        if jexc != 0 { return 0; }
        { return l_instructionMetadata; }
    return 0;
}
GDBehaviorMetadata__m_addScopedAction_7 :: proc(this: i64, p_name: i64, p_fullname: i64, p_description: i64, p_sentence: i64, p_group: i64, p_icon: i64, p_smallicon: i64) -> i64 {
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_sentence: i64 = p_sentence;
    l_group: i64 = p_group;
    l_icon: i64 = p_icon;
    l_smallicon: i64 = p_smallicon;
        l_nameWithNamespace: i64 = jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringBuilder__new_0(), jm_getName_0(this)), jgetf_NAMESPACE_SEP(GDPlatformExtension__s_getInstance_0())), l_name));
        if jexc != 0 { return 0; }
        l_instructionMetadata: i64 = GDInstructionMetadata__new_8(GDBehaviorMetadata__uget_extensionNamespace(this), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon);
        if jexc != 0 { return 0; }
        jm_put_2(GDBehaviorMetadata__uget_nameToActionInstructionMetadataMap(this), l_nameWithNamespace, l_instructionMetadata);
        if jexc != 0 { return 0; }
        { return l_instructionMetadata; }
    return 0;
}
GDBehaviorMetadata__m_addExpression_5 :: proc(this: i64, p_name: i64, p_fullname: i64, p_description: i64, p_group: i64, p_smallicon: i64) -> i64 {
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_group: i64 = p_group;
    l_smallicon: i64 = p_smallicon;
        l_expressionMetadata: i64 = GDExpressionMetadata__new_7(jgetf_NUMBER(GDBehaviorMetadata__uget_parameterFactory(this)), GDBehaviorMetadata__uget_extensionNamespace(this), l_name, l_fullname, l_description, l_group, l_smallicon);
        if jexc != 0 { return 0; }
        jm_put_2(GDBehaviorMetadata__uget_nameToExpressionMetadataMap(this), l_name, l_expressionMetadata);
        if jexc != 0 { return 0; }
        { return l_expressionMetadata; }
    return 0;
}
GDBehaviorMetadata__m_addStrExpression_5 :: proc(this: i64, p_name: i64, p_fullname: i64, p_description: i64, p_group: i64, p_smallicon: i64) -> i64 {
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_group: i64 = p_group;
    l_smallicon: i64 = p_smallicon;
        l_expressionMetadata: i64 = GDExpressionMetadata__new_7(jgetf_STRING(GDBehaviorMetadata__uget_parameterFactory(this)), GDBehaviorMetadata__uget_extensionNamespace(this), l_name, l_fullname, l_description, l_group, l_smallicon);
        if jexc != 0 { return 0; }
        jm_put_2(GDBehaviorMetadata__uget_nameToStrExpressionMetadataMap(this), l_name, l_expressionMetadata);
        if jexc != 0 { return 0; }
        { return l_expressionMetadata; }
    return 0;
}
GDBehaviorMetadata__m_addExpressionAndConditionAndAction_7 :: proc(this: i64, p_type: i64, p_name: i64, p_fullname: i64, p_descriptionSubject: i64, p_sentenceName: i64, p_group: i64, p_icon: i64) -> i64 {
    l_type: i64 = p_type;
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_descriptionSubject: i64 = p_descriptionSubject;
    l_sentenceName: i64 = p_sentenceName;
    l_group: i64 = p_group;
    l_icon: i64 = p_icon;
        l_expression: i64 = (jm_addExpression_5(this, l_name, l_fullname, jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringBuilder__new_0(), GDBehaviorMetadata__sget_RETURN_()), l_descriptionSubject), jgetf_PERIOD(GDBehaviorMetadata__uget_commonSeps(this)))), l_group, l_icon) if jt((jb(l_type == jgetf_NUMBER(GDBehaviorMetadata__uget_parameterFactory(this))))) else jm_addStrExpression_5(this, l_name, l_fullname, jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringBuilder__new_0(), GDBehaviorMetadata__sget_RETURN_()), l_descriptionSubject), jgetf_PERIOD(GDBehaviorMetadata__uget_commonSeps(this)))), l_group, l_icon));
        if jexc != 0 { return 0; }
        l_conditionInstructionMetadata: i64 = jm_addScopedCondition_7(this, l_name, l_fullname, jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringBuilder__new_0(), GDBehaviorMetadata__sget_COMPARE_()), l_descriptionSubject), jgetf_PERIOD(GDBehaviorMetadata__uget_commonSeps(this)))), l_sentenceName, l_group, l_icon, l_icon);
        if jexc != 0 { return 0; }
        l_actionInstructionMetadata: i64 = jm_addScopedAction_7(this, jr_concat(jr_str("Set"), l_name), l_fullname, jm_toString_0(jm_append_1(jm_append_1(jm_append_1(StringBuilder__new_0(), GDBehaviorMetadata__sget_COMPARE_()), l_descriptionSubject), jgetf_PERIOD(GDBehaviorMetadata__uget_commonSeps(this)))), l_sentenceName, l_group, l_icon, l_icon);
        if jexc != 0 { return 0; }
        { return GDMultipleInstructionMetadata__new_3(l_expression, l_conditionInstructionMetadata, l_actionInstructionMetadata); }
    return 0;
}
GDBehaviorMetadata__m_getName_0 :: proc(this: i64) -> i64 {
        { return jgetf_type(GDBehaviorMetadata__uget_behavior(this)); }
    return 0;
}

