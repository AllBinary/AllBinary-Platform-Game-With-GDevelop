/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDExpressionMetadata extends Object
// jfield GDExpressionMetadata stringUtil parameterFactory returnType fullname description group smallIconFilename extensionNamespace isPrivate parameterMetadataList shown helpPath
GDExpressionMetadata__sinit: i64 = 0;
GDExpressionMetadata__clinit :: proc() -> i64 {
    if GDExpressionMetadata__sinit != 0 { return 0; }
    GDExpressionMetadata__sinit = 1;
    Object__clinit();
    return 0;
}
GDExpressionMetadata__initFields :: proc(this: i64) -> i64 {
    GDExpressionMetadata__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExpressionMetadata__uset_parameterFactory(this, GDParameterFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExpressionMetadata__uset_parameterMetadataList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDExpressionMetadata__uset_helpPath(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDExpressionMetadata__init_7 :: proc(this: i64, p_returnType: i64, p_extensionNamespace: i64, p_name: i64, p_fullname: i64, p_description: i64, p_group: i64, p_smallicon: i64) -> i64 {
    l_returnType: i64 = p_returnType;
    l_extensionNamespace: i64 = p_extensionNamespace;
    l_name: i64 = p_name;
    l_fullname: i64 = p_fullname;
    l_description: i64 = p_description;
    l_group: i64 = p_group;
    l_smallicon: i64 = p_smallicon;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDExpressionMetadata__initFields(this);
        GDExpressionMetadata__uset_returnType(this, l_returnType);
        GDExpressionMetadata__uset_extensionNamespace(this, l_extensionNamespace);
        GDExpressionMetadata__uset_fullname(this, l_fullname);
        GDExpressionMetadata__uset_description(this, l_description);
        GDExpressionMetadata__uset_group(this, l_group);
        GDExpressionMetadata__uset_shown(this, 1);
        GDExpressionMetadata__uset_smallIconFilename(this, l_smallicon);
        GDExpressionMetadata__uset_isPrivate(this, 0);
    return 0;
}
GDExpressionMetadata__new_7 :: proc(p_returnType: i64, p_extensionNamespace: i64, p_name: i64, p_fullname: i64, p_description: i64, p_group: i64, p_smallicon: i64) -> i64 {
    GDExpressionMetadata__clinit();
    this := jnew(jcid_GDExpressionMetadata, jsize_GDExpressionMetadata);
    GDExpressionMetadata__init_7(this, p_returnType, p_extensionNamespace, p_name, p_fullname, p_description, p_group, p_smallicon);
    if jexc != 0 { return 0; }
    return this;
}
GDExpressionMetadata__m_addParameter_4 :: proc(this: i64, p_type: i64, p_description: i64, p_optionalObjectType: i64, p_parameterIsOptional: i64) -> i64 {
    l_type: i64 = p_type;
    l_description: i64 = p_description;
    l_optionalObjectType: i64 = p_optionalObjectType;
    l_parameterIsOptional: i64 = p_parameterIsOptional;
        l_supplementaryInformation: i64 = (((jgetf_EMPTY_STRING(GDExpressionMetadata__uget_stringUtil(this)) if jt(jm_isEmpty_0(l_optionalObjectType)) else jr_concat(GDExpressionMetadata__uget_extensionNamespace(this), l_optionalObjectType))) if jt((jb(jt(jm_isObject_1(GDExpressionMetadata__uget_parameterFactory(this), l_type)) || jt(jm_isBehavior_1(GDExpressionMetadata__uget_parameterFactory(this), l_type))))) else l_optionalObjectType);
        if jexc != 0 { return 0; }
        l_parameterMetadata: i64 = GDParameterMetadata__new_5(l_type, l_supplementaryInformation, l_parameterIsOptional, l_description, 0);
        if jexc != 0 { return 0; }
        jm_add_1(GDExpressionMetadata__uget_parameterMetadataList(this), l_parameterMetadata);
        if jexc != 0 { return 0; }
        { return this; }
    return 0;
}
GDExpressionMetadata__m_addCodeOnlyParameter_2 :: proc(this: i64, p_type: i64, p_supplementaryInformation: i64) -> i64 {
    l_type: i64 = p_type;
    l_supplementaryInformation: i64 = p_supplementaryInformation;
        l_parameterMetadata: i64 = GDParameterMetadata__new_5(l_type, l_supplementaryInformation, 0, jgetf_EMPTY_STRING(GDExpressionMetadata__uget_stringUtil(this)), 1);
        if jexc != 0 { return 0; }
        jm_add_1(GDExpressionMetadata__uget_parameterMetadataList(this), l_parameterMetadata);
        if jexc != 0 { return 0; }
        { return this; }
    return 0;
}
GDExpressionMetadata__m_setHidden_0 :: proc(this: i64) -> i64 {
        GDExpressionMetadata__uset_shown(this, 0);
        { return this; }
    return 0;
}

