/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.layer.form

// jclass GDFormInputProcessor extends Object
GDFormInputProcessor__sinit: i64 = 0;
GDFormInputProcessor__sv_instance: i64 = 0;
GDFormInputProcessor__sget_instance :: proc() -> i64 { GDFormInputProcessor__clinit(); return GDFormInputProcessor__sv_instance; }
GDFormInputProcessor__sset_instance :: proc(v: i64) -> i64 { GDFormInputProcessor__clinit(); GDFormInputProcessor__sv_instance = v; return v; }
GDFormInputProcessor__clinit :: proc() -> i64 {
    if GDFormInputProcessor__sinit != 0 { return 0; }
    GDFormInputProcessor__sinit = 1;
    Object__clinit();
    GDFormInputProcessor__sv_instance = GDFormInputProcessor__new_0();
    return 0;
}
GDFormInputProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDFormInputProcessor__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDFormInputProcessor__initFields(this);
}
GDFormInputProcessor__new_0 :: proc() -> i64 {
    GDFormInputProcessor__clinit();
    this := jnew(jcid_GDFormInputProcessor, jsize_GDFormInputProcessor);
    GDFormInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDFormInputProcessor__s_getInstance_0 :: proc() -> i64 {
    GDFormInputProcessor__clinit();
        { return GDFormInputProcessor__sget_instance(); }
    return 0;
}
GDFormInputProcessor__m_append_1 :: proc(this: i64, p_gdFormInput: i64) -> i64 {
    l_gdFormInput: i64 = p_gdFormInput;
    return 0;
}
GDFormInputProcessor__m_open_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDFormInputProcessor__m_close_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDFormInputProcessor__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}

