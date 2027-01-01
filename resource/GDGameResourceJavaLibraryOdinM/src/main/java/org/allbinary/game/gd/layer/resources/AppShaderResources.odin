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
// jref AppShaderResources LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER VERTEX_ARRAY FRAGMENT_ARRAY
AppShaderResources__sinit: i64 = 0;
AppShaderResources__sv_instance: i64 = 0;
AppShaderResources__sget_instance :: proc() -> i64 { if AppShaderResources__sinit != 1 { AppShaderResources__clinit(); if jexc != 0 { return 0; } } return jr_hold(AppShaderResources__sv_instance); }
AppShaderResources__sset_instance :: proc(v: i64) -> i64 { if AppShaderResources__sinit != 1 { AppShaderResources__clinit(); if jexc != 0 { return 0; } } jr_sset(&AppShaderResources__sv_instance, v); return v; }
AppShaderResources__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&AppShaderResources__sv_instance, AppShaderResources__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
AppShaderResources__clinit :: proc() -> i64 {
    if AppShaderResources__sinit != 0 { return jr_classInitAgain(AppShaderResources__sinit, "org.allbinary.game.gd.layer.resources.AppShaderResources"); }
    AppShaderResources__sinit = 1;
    Object__clinit();
    if jexc != 0 { AppShaderResources__sinit = 2; return 0; }
    AppShaderResources__sbody();
    if jexc != 0 { AppShaderResources__sinit = 2; jr_classInitFailed(); }
    return 0;
}
AppShaderResources__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    AppShaderResources__uset_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER(this, jr_str("like2_fixed_pipeline_lighting_vertex_shader_glsl"));
    jr_tpop(jfm);
    AppShaderResources__uset_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER(this, jr_str("like2_fixed_pipeline_lighting_fragment_shader_glsl"));
    jr_tpop(jfm);
    AppShaderResources__uset_VERTEX_ARRAY(this, jr_arrayOfR([]i64{AppShaderResources__uget_LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER(this)}));
    jr_tpop(jfm);
    AppShaderResources__uset_FRAGMENT_ARRAY(this, jr_arrayOfR([]i64{AppShaderResources__uget_LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER(this)}));
    jr_tpop(jfm);
    return 0;
}
AppShaderResources__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return AppShaderResources__initFields(this);
}
AppShaderResources__new_0 :: proc() -> i64 {
    if AppShaderResources__sinit != 1 { AppShaderResources__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_AppShaderResources, jsize_AppShaderResources);
    AppShaderResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
AppShaderResources__s_getInstance_0 :: proc() -> i64 {
    if AppShaderResources__sinit != 1 { AppShaderResources__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(AppShaderResources__sget_instance(), jfm); }
    return 0;
}
AppShaderResources__m_getVertexShader_1 :: proc(this: i64, p_shaderIndex: i64) -> i64 {
    l_shaderIndex: i64 = p_shaderIndex;
    jfm := jr_enter();
        { return jr_ret(jr_aget(AppShaderResources__uget_VERTEX_ARRAY(this), l_shaderIndex), jfm); }
    return 0;
}
AppShaderResources__m_getFragmentShader_1 :: proc(this: i64, p_shaderIndex: i64) -> i64 {
    l_shaderIndex: i64 = p_shaderIndex;
    jfm := jr_enter();
        { return jr_ret(jr_aget(AppShaderResources__uget_FRAGMENT_ARRAY(this), l_shaderIndex), jfm); }
    return 0;
}

