/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.gd.layer.resources

// jclass AppShaderResources extends Object
// jfield AppShaderResources LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER VERTEX_ARRAY FRAGMENT_ARRAY
AppShaderResources__sinit: i64 = 0;
AppShaderResources__sv_instance: i64 = 0;
AppShaderResources__sget_instance :: proc() -> i64 { AppShaderResources__clinit(); return AppShaderResources__sv_instance; }
AppShaderResources__sset_instance :: proc(v: i64) -> i64 { AppShaderResources__clinit(); AppShaderResources__sv_instance = v; return v; }
AppShaderResources__clinit :: proc() -> i64 {
    if AppShaderResources__sinit != 0 { return 0; }
    AppShaderResources__sinit = 1;
    Object__clinit();
    AppShaderResources__sv_instance = AppShaderResources__new_0();
    return 0;
}
AppShaderResources__initFields :: proc(this: i64) -> i64 {
    AppShaderResources__uset_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER(this, jr_str("like2_fixed_pipeline_lighting_vertex_shader_glsl"));
    if jexc != 0 { return 0; }
    AppShaderResources__uset_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER(this, jr_str("like2_fixed_pipeline_lighting_fragment_shader_glsl"));
    if jexc != 0 { return 0; }
    AppShaderResources__uset_VERTEX_ARRAY(this, jr_arrayOf([]i64{AppShaderResources__uget_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER(this)}));
    if jexc != 0 { return 0; }
    AppShaderResources__uset_FRAGMENT_ARRAY(this, jr_arrayOf([]i64{AppShaderResources__uget_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER(this)}));
    if jexc != 0 { return 0; }
    return 0;
}
AppShaderResources__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return AppShaderResources__initFields(this);
}
AppShaderResources__new_0 :: proc() -> i64 {
    AppShaderResources__clinit();
    this := jnew(jcid_AppShaderResources, jsize_AppShaderResources);
    AppShaderResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
AppShaderResources__s_getInstance_0 :: proc() -> i64 {
    AppShaderResources__clinit();
        { return AppShaderResources__sget_instance(); }
    return 0;
}
AppShaderResources__m_getVertexShader_1 :: proc(this: i64, p_shaderIndex: i64) -> i64 {
    l_shaderIndex: i64 = p_shaderIndex;
        { return jr_aget(AppShaderResources__uget_VERTEX_ARRAY(this), l_shaderIndex); }
    return 0;
}
AppShaderResources__m_getFragmentShader_1 :: proc(this: i64, p_shaderIndex: i64) -> i64 {
    l_shaderIndex: i64 = p_shaderIndex;
        { return jr_aget(AppShaderResources__uget_FRAGMENT_ARRAY(this), l_shaderIndex); }
    return 0;
}

