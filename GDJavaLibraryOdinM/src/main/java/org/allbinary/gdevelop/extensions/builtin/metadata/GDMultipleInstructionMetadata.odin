/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata

// jclass GDMultipleInstructionMetadata extends Object
// jfield GDMultipleInstructionMetadata expression conditionInstructionMetadata actionInstructionMetadata
GDMultipleInstructionMetadata__sinit: i64 = 0;
GDMultipleInstructionMetadata__clinit :: proc() -> i64 {
    if GDMultipleInstructionMetadata__sinit != 0 { return 0; }
    GDMultipleInstructionMetadata__sinit = 1;
    Object__clinit();
    return 0;
}
GDMultipleInstructionMetadata__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDMultipleInstructionMetadata__init_3 :: proc(this: i64, p_expression: i64, p_conditionInstructionMetadata: i64, p_actionInstructionMetadata: i64) -> i64 {
    l_expression: i64 = p_expression;
    l_conditionInstructionMetadata: i64 = p_conditionInstructionMetadata;
    l_actionInstructionMetadata: i64 = p_actionInstructionMetadata;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDMultipleInstructionMetadata__initFields(this);
        GDMultipleInstructionMetadata__uset_expression(this, l_expression);
        GDMultipleInstructionMetadata__uset_conditionInstructionMetadata(this, l_conditionInstructionMetadata);
        GDMultipleInstructionMetadata__uset_actionInstructionMetadata(this, l_actionInstructionMetadata);
    return 0;
}
GDMultipleInstructionMetadata__new_3 :: proc(p_expression: i64, p_conditionInstructionMetadata: i64, p_actionInstructionMetadata: i64) -> i64 {
    GDMultipleInstructionMetadata__clinit();
    this := jnew(jcid_GDMultipleInstructionMetadata, jsize_GDMultipleInstructionMetadata);
    GDMultipleInstructionMetadata__init_3(this, p_expression, p_conditionInstructionMetadata, p_actionInstructionMetadata);
    if jexc != 0 { return 0; }
    return this;
}
GDMultipleInstructionMetadata__m_addParameter_4 :: proc(this: i64, p_type: i64, p_label: i64, p_optionalObjectType: i64, p_parameterIsOptional: i64) -> i64 {
    l_type: i64 = p_type;
    l_label: i64 = p_label;
    l_optionalObjectType: i64 = p_optionalObjectType;
    l_parameterIsOptional: i64 = p_parameterIsOptional;
        jm_addParameter_4(GDMultipleInstructionMetadata__uget_expression(this), l_type, l_label, l_optionalObjectType, l_parameterIsOptional);
        if jexc != 0 { return 0; }
        jm_addParameter_4(GDMultipleInstructionMetadata__uget_conditionInstructionMetadata(this), l_type, l_label, l_optionalObjectType, l_parameterIsOptional);
        if jexc != 0 { return 0; }
        jm_addParameter_4(GDMultipleInstructionMetadata__uget_actionInstructionMetadata(this), l_type, l_label, l_optionalObjectType, l_parameterIsOptional);
        if jexc != 0 { return 0; }
        { return this; }
    return 0;
}
GDMultipleInstructionMetadata__m_useStandardParameters_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        jm_useStandardRelationalOperatorParameters_1(GDMultipleInstructionMetadata__uget_conditionInstructionMetadata(this), l_type);
        if jexc != 0 { return 0; }
        jm_useStandardOperatorParameters_1(GDMultipleInstructionMetadata__uget_actionInstructionMetadata(this), l_type);
        if jexc != 0 { return 0; }
        { return this; }
    return 0;
}

