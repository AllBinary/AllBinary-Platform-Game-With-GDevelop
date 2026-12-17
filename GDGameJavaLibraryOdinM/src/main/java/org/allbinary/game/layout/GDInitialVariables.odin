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
// jpackage org.allbinary.game.layout

// jclass GDInitialVariables extends Object
GDInitialVariables__sinit: i64 = 0;
GDInitialVariables__sv_instance: i64 = 0;
GDInitialVariables__sget_instance :: proc() -> i64 { GDInitialVariables__clinit(); return GDInitialVariables__sv_instance; }
GDInitialVariables__sset_instance :: proc(v: i64) -> i64 { GDInitialVariables__clinit(); GDInitialVariables__sv_instance = v; return v; }
GDInitialVariables__clinit :: proc() -> i64 {
    if GDInitialVariables__sinit != 0 { return 0; }
    GDInitialVariables__sinit = 1;
    Object__clinit();
    GDInitialVariables__sv_instance = GDInitialVariables__new_0();
    return 0;
}
GDInitialVariables__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDInitialVariables__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDInitialVariables__initFields(this);
}
GDInitialVariables__new_0 :: proc() -> i64 {
    GDInitialVariables__clinit();
    this := jnew(jcid_GDInitialVariables, jsize_GDInitialVariables);
    GDInitialVariables__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDInitialVariables__s_getInstance_0 :: proc() -> i64 {
    GDInitialVariables__clinit();
        { return GDInitialVariables__sget_instance(); }
    return 0;
}
GDInitialVariables__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}

