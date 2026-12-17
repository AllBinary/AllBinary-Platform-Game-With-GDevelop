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

// jclass GDParameterMetadata extends Object
// jfield GDParameterMetadata type supplementaryInformation optional description codeOnly longDescription defaultValue name
GDParameterMetadata__sinit: i64 = 0;
GDParameterMetadata__clinit :: proc() -> i64 {
    if GDParameterMetadata__sinit != 0 { return 0; }
    GDParameterMetadata__sinit = 1;
    Object__clinit();
    return 0;
}
GDParameterMetadata__initFields :: proc(this: i64) -> i64 {
    GDParameterMetadata__uset_longDescription(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDParameterMetadata__uset_defaultValue(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDParameterMetadata__uset_name(this, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDParameterMetadata__init_5 :: proc(this: i64, p_type: i64, p_supplementaryInformation: i64, p_optional: i64, p_description: i64, p_codeOnly: i64) -> i64 {
    l_type: i64 = p_type;
    l_supplementaryInformation: i64 = p_supplementaryInformation;
    l_optional: i64 = p_optional;
    l_description: i64 = p_description;
    l_codeOnly: i64 = p_codeOnly;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDParameterMetadata__initFields(this);
        GDParameterMetadata__uset_type(this, l_type);
        GDParameterMetadata__uset_supplementaryInformation(this, l_supplementaryInformation);
        GDParameterMetadata__uset_optional(this, l_optional);
        GDParameterMetadata__uset_description(this, l_description);
        GDParameterMetadata__uset_codeOnly(this, l_codeOnly);
    return 0;
}
GDParameterMetadata__new_5 :: proc(p_type: i64, p_supplementaryInformation: i64, p_optional: i64, p_description: i64, p_codeOnly: i64) -> i64 {
    GDParameterMetadata__clinit();
    this := jnew(jcid_GDParameterMetadata, jsize_GDParameterMetadata);
    GDParameterMetadata__init_5(this, p_type, p_supplementaryInformation, p_optional, p_description, p_codeOnly);
    if jexc != 0 { return 0; }
    return this;
}
GDParameterMetadata__m_setLongDescription_1 :: proc(this: i64, p_longDescription: i64) -> i64 {
    l_longDescription: i64 = p_longDescription;
        GDParameterMetadata__uset_longDescription(this, l_longDescription);
        { return this; }
    return 0;
}
GDParameterMetadata__m_setDefaultValue_1 :: proc(this: i64, p_defaultValue: i64) -> i64 {
    l_defaultValue: i64 = p_defaultValue;
        GDParameterMetadata__uset_defaultValue(this, l_defaultValue);
        { return this; }
    return 0;
}

