/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDInstructionMetadata extends Object
// jfield GDInstructionMetadata parameterFactory commonSeps stringUtil name fullname description sentence group icon smallIcon extensionNamespace helpPath canHaveSubInstructions isPrivate objectInstruction behaviorInstruction codeExtraInformation parameterList hidden usageComplexity
GDInstructionMetadata__sinit: i64 = 0;
GDInstructionMetadata__sv__PARAM: i64 = 0;
GDInstructionMetadata__sget__PARAM :: proc() -> i64 { GDInstructionMetadata__clinit(); return GDInstructionMetadata__sv__PARAM; }
GDInstructionMetadata__sset__PARAM :: proc(v: i64) -> i64 { GDInstructionMetadata__clinit(); GDInstructionMetadata__sv__PARAM = v; return v; }
GDInstructionMetadata__sv__OF_PARAM0_: i64 = 0;
GDInstructionMetadata__sget__OF_PARAM0_ :: proc() -> i64 { GDInstructionMetadata__clinit(); return GDInstructionMetadata__sv__OF_PARAM0_; }
GDInstructionMetadata__sset__OF_PARAM0_ :: proc(v: i64) -> i64 { GDInstructionMetadata__clinit(); GDInstructionMetadata__sv__OF_PARAM0_ = v; return v; }
GDInstructionMetadata__clinit :: proc() -> i64 {
    if GDInstructionMetadata__sinit != 0 { return 0; }
    GDInstructionMetadata__sinit = 1;
    Object__clinit();
    GDInstructionMetadata__sv__PARAM = jr_str("_PARAM");
    GDInstructionMetadata__sv__OF_PARAM0_ = jr_str(" of _PARAM0_ ");
    return 0;
}
GDInstructionMetadata__initFields :: proc(this: i64) -> i64 {
    GDInstructionMetadata__uset_parameterFactory(this, GDParameterFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDInstructionMetadata__uset_commonSeps(this, CommonSeps__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDInstructionMetadata__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDInstructionMetadata__uset_codeExtraInformation(this, GDExtraInformation__new_0());
    if jexc != 0 { return 0; }
    GDInstructionMetadata__uset_parameterList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDInstructionMetadata__uset_usageComplexity(this, 5);
    if jexc != 0 { return 0; }
    return 0;
}
GDInstructionMetadata__init_8 :: proc(this: i64, p_extensionNamespace: i64, p_name: i64, p_fullname: i64, p_description: i64, p_sentence: i64, p_group: i64, p_icon: i64, p_smallIcon: i64) -> i64 {
    l_extensionNamespace: i64 = p_extensionNamespace;
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_sentence: i64 = p_sentence;
    l_group: i64 = p_group;
    l_icon: i64 = p_icon;
    l_smallIcon: i64 = p_smallIcon;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDInstructionMetadata__initFields(this);
        GDInstructionMetadata__uset_extensionNamespace(this, l_extensionNamespace);
        GDInstructionMetadata__uset_name(this, l_name);
        GDInstructionMetadata__uset_fullname(this, l_fullname);
        GDInstructionMetadata__uset_description(this, l_description);
        GDInstructionMetadata__uset_sentence(this, l_sentence);
        GDInstructionMetadata__uset_group(this, l_group);
        GDInstructionMetadata__uset_icon(this, l_icon);
        GDInstructionMetadata__uset_smallIcon(this, l_smallIcon);
        GDInstructionMetadata__uset_helpPath(this, jgetf_EMPTY_STRING(GDInstructionMetadata__uget_stringUtil(this)));
        GDInstructionMetadata__uset_canHaveSubInstructions(this, 0);
        GDInstructionMetadata__uset_hidden(this, 0);
        GDInstructionMetadata__uset_isPrivate(this, 0);
        GDInstructionMetadata__uset_objectInstruction(this, 0);
        GDInstructionMetadata__uset_behaviorInstruction(this, 0);
    return 0;
}
GDInstructionMetadata__new_8 :: proc(p_extensionNamespace: i64, p_name: i64, p_fullname: i64, p_description: i64, p_sentence: i64, p_group: i64, p_icon: i64, p_smallIcon: i64) -> i64 {
    GDInstructionMetadata__clinit();
    this := jnew(jcid_GDInstructionMetadata, jsize_GDInstructionMetadata);
    GDInstructionMetadata__init_8(this, p_extensionNamespace, p_name, p_fullname, p_description, p_sentence, p_group, p_icon, p_smallIcon);
    if jexc != 0 { return 0; }
    return this;
}
GDInstructionMetadata__m_addParameter_4 :: proc(this: i64, p_type: i64, p_description: i64, p_optionalObjectType: i64, p_parameterIsOptional: i64) -> i64 {
    l_type: i64 = p_type;
    l_description: i64 = p_description;
    l_optionalObjectType: i64 = p_optionalObjectType;
    l_parameterIsOptional: i64 = p_parameterIsOptional;
        l_supplementaryInformation: i64 = (((jgetf_EMPTY_STRING(GDInstructionMetadata__uget_stringUtil(this)) if jt(jm_isEmpty_0(l_optionalObjectType)) else jr_concat(GDInstructionMetadata__uget_extensionNamespace(this), l_optionalObjectType))) if jt((jb(jt(jm_isObject_1(GDInstructionMetadata__uget_parameterFactory(this), l_type)) || jt(jm_isBehavior_1(GDInstructionMetadata__uget_parameterFactory(this), l_type))))) else l_optionalObjectType);
        if jexc != 0 { return 0; }
        l_parameterMetadata: i64 = GDParameterMetadata__new_5(l_type, l_supplementaryInformation, l_parameterIsOptional, l_description, 0);
        if jexc != 0 { return 0; }
        jm_add_1(GDInstructionMetadata__uget_parameterList(this), l_parameterMetadata);
        if jexc != 0 { return 0; }
        { return this; }
    return 0;
}
GDInstructionMetadata__m_addCodeOnlyParameter_2 :: proc(this: i64, p_type: i64, p_supplementaryInformation: i64) -> i64 {
    l_type: i64 = p_type;
    l_supplementaryInformation: i64 = p_supplementaryInformation;
        l_parameterMetadata: i64 = GDParameterMetadata__new_5(l_type, l_supplementaryInformation, 0, jgetf_EMPTY_STRING(GDInstructionMetadata__uget_stringUtil(this)), 0);
        if jexc != 0 { return 0; }
        jm_add_1(GDInstructionMetadata__uget_parameterList(this), l_parameterMetadata);
        if jexc != 0 { return 0; }
        { return this; }
    return 0;
}
GDInstructionMetadata__m_useStandardRelationalOperatorParameters_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        jm_setManipulatedType_1(GDInstructionMetadata__uget_codeExtraInformation(this), l_type);
        if jexc != 0 { return 0; }
        jm_addParameter_4(this, jgetf_RELATIONAL_OPERATOR(GDInstructionMetadata__uget_parameterFactory(this)), jr_str("Sign of the test"), jgetf_NULL_STRING(StringUtil__s_getInstance_0()), 0);
        if jexc != 0 { return 0; }
        jm_addParameter_4(this, (jgetf_EXPRESSION(GDInstructionMetadata__uget_parameterFactory(this)) if jt(jb(l_type == jgetf_NUMBER(GDInstructionMetadata__uget_parameterFactory(this)))) else l_type), jr_str("Value to compare"), jgetf_NULL_STRING(StringUtil__s_getInstance_0()), 0);
        if jexc != 0 { return 0; }
        l_operatorParamIndex: i64 = ji(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) - 2);
        if jexc != 0 { return 0; }
        l_valueParamIndex: i64 = ji(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) - 1);
        if jexc != 0 { return 0; }
        if jt(jb(jt(GDInstructionMetadata__uget_objectInstruction(this)) || jt(GDInstructionMetadata__uget_behaviorInstruction(this)))) {
            l_stringBuilder: i64 = StringBuilder__new_0();
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__uget_sentence(this));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__OF_PARAM0_());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_operatorParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_SPACE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_valueParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            GDInstructionMetadata__uset_sentence(this, jm_toString_0(l_stringBuilder));
            if jexc != 0 { return 0; }
        } else {
            l_stringBuilder: i64 = StringBuilder__new_0();
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__uget_sentence(this));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_SPACE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_operatorParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_SPACE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_valueParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            GDInstructionMetadata__uset_sentence(this, jm_toString_0(l_stringBuilder));
            if jexc != 0 { return 0; }
        }
        { return this; }
    return 0;
}
GDInstructionMetadata__m_setParameterLongDescription_1 :: proc(this: i64, p_longDescription: i64) -> i64 {
    l_longDescription: i64 = p_longDescription;
        if jt(jb(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) > 0)) {
            l_gdParameterMetadata: i64 = jm_get_1(GDInstructionMetadata__uget_parameterList(this), ji(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) - 1));
            if jexc != 0 { return 0; }
            jm_setLongDescription_1(l_gdParameterMetadata, l_longDescription);
            if jexc != 0 { return 0; }
        }
        { return this; }
    return 0;
}
GDInstructionMetadata__m_setDefaultValue_1 :: proc(this: i64, p_defaultValue: i64) -> i64 {
    l_defaultValue: i64 = p_defaultValue;
        if jt(jb(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) > 0)) {
            l_gdParameterMetadata: i64 = jm_get_1(GDInstructionMetadata__uget_parameterList(this), ji(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) - 1));
            if jexc != 0 { return 0; }
            jm_setDefaultValue_1(l_gdParameterMetadata, l_defaultValue);
            if jexc != 0 { return 0; }
        }
        { return this; }
    return 0;
}
GDInstructionMetadata__m_setHidden_0 :: proc(this: i64) -> i64 {
        GDInstructionMetadata__uset_hidden(this, 1);
        { return this; }
    return 0;
}
GDInstructionMetadata__m_useStandardOperatorParameters_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        jm_setManipulatedType_1(GDInstructionMetadata__uget_codeExtraInformation(this), l_type);
        if jexc != 0 { return 0; }
        jm_addParameter_4(this, jgetf_OPERATOR(GDInstructionMetadata__uget_parameterFactory(this)), jr_str("Modification's sign"), jgetf_NULL_STRING(StringUtil__s_getInstance_0()), 0);
        if jexc != 0 { return 0; }
        jm_addParameter_4(this, (jgetf_EXPRESSION(GDInstructionMetadata__uget_parameterFactory(this)) if jt(jb(l_type == jgetf_NUMBER(GDInstructionMetadata__uget_parameterFactory(this)))) else l_type), jr_str("Value"), jgetf_NULL_STRING(StringUtil__s_getInstance_0()), 0);
        if jexc != 0 { return 0; }
        l_operatorParamIndex: i64 = ji(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) - 2);
        if jexc != 0 { return 0; }
        l_valueParamIndex: i64 = ji(jm_size_0(GDInstructionMetadata__uget_parameterList(this)) - 1);
        if jexc != 0 { return 0; }
        if jt(jb(jt(GDInstructionMetadata__uget_objectInstruction(this)) || jt(GDInstructionMetadata__uget_behaviorInstruction(this)))) {
            l_stringBuilder: i64 = StringBuilder__new_0();
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_str("Change "));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__uget_sentence(this));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_str(" of _PARAM0_: "));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_operatorParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_SPACE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_valueParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            GDInstructionMetadata__uset_sentence(this, jm_toString_0(l_stringBuilder));
            if jexc != 0 { return 0; }
        } else {
            l_stringBuilder: i64 = StringBuilder__new_0();
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_str("Change "));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__uget_sentence(this));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_str(": "));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_operatorParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_SPACE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, GDInstructionMetadata__sget__PARAM());
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jr_strOfLong(l_valueParamIndex));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuilder, jgetf_UNDERSCORE(GDInstructionMetadata__uget_commonSeps(this)));
            if jexc != 0 { return 0; }
            GDInstructionMetadata__uset_sentence(this, jm_toString_0(l_stringBuilder));
            if jexc != 0 { return 0; }
        }
        { return this; }
    return 0;
}
GDInstructionMetadata__m_markAsSimple_0 :: proc(this: i64) -> i64 {
        GDInstructionMetadata__uset_usageComplexity(this, 2);
        { return this; }
    return 0;
}
GDInstructionMetadata__m_markAsAdvanced_0 :: proc(this: i64) -> i64 {
        GDInstructionMetadata__uset_usageComplexity(this, 7);
        { return this; }
    return 0;
}
GDInstructionMetadata__m_markAsComplex_0 :: proc(this: i64) -> i64 {
        GDInstructionMetadata__uset_usageComplexity(this, 9);
        { return this; }
    return 0;
}

