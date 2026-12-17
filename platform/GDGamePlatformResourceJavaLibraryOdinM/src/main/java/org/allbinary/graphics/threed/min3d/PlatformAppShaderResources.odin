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
// jpackage org.allbinary.graphics.threed.min3d

// jclass PlatformAppShaderResources extends Object
PlatformAppShaderResources__sinit: i64 = 0;
PlatformAppShaderResources__sv_instance: i64 = 0;
PlatformAppShaderResources__sget_instance :: proc() -> i64 { PlatformAppShaderResources__clinit(); return PlatformAppShaderResources__sv_instance; }
PlatformAppShaderResources__sset_instance :: proc(v: i64) -> i64 { PlatformAppShaderResources__clinit(); PlatformAppShaderResources__sv_instance = v; return v; }
PlatformAppShaderResources__clinit :: proc() -> i64 {
    if PlatformAppShaderResources__sinit != 0 { return 0; }
    PlatformAppShaderResources__sinit = 1;
    Object__clinit();
    PlatformAppShaderResources__sv_instance = PlatformAppShaderResources__new_0();
    return 0;
}
PlatformAppShaderResources__initFields :: proc(this: i64) -> i64 {
    return 0;
}
PlatformAppShaderResources__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return PlatformAppShaderResources__initFields(this);
}
PlatformAppShaderResources__new_0 :: proc() -> i64 {
    PlatformAppShaderResources__clinit();
    this := jnew(jcid_PlatformAppShaderResources, jsize_PlatformAppShaderResources);
    PlatformAppShaderResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
PlatformAppShaderResources__s_getInstance_0 :: proc() -> i64 {
    PlatformAppShaderResources__clinit();
        { return PlatformAppShaderResources__sget_instance(); }
    return 0;
}
PlatformAppShaderResources__m_add_0 :: proc(this: i64) -> i64 {
    return 0;
}

