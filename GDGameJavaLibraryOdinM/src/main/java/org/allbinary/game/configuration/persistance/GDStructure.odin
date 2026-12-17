/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// jpackage org.allbinary.game.configuration.persistance

// jclass GDStructure extends Object
// jfield GDStructure Size
GDStructure__sinit: i64 = 0;
GDStructure__sv_instance: i64 = 0;
GDStructure__sget_instance :: proc() -> i64 { GDStructure__clinit(); return GDStructure__sv_instance; }
GDStructure__sset_instance :: proc(v: i64) -> i64 { GDStructure__clinit(); GDStructure__sv_instance = v; return v; }
GDStructure__clinit :: proc() -> i64 {
    if GDStructure__sinit != 0 { return 0; }
    GDStructure__sinit = 1;
    Object__clinit();
    GDStructure__sv_instance = GDStructure__new_0();
    return 0;
}
GDStructure__initFields :: proc(this: i64) -> i64 {
    GDStructure__uset_Size(this, (-1));
    if jexc != 0 { return 0; }
    return 0;
}
GDStructure__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDStructure__initFields(this);
}
GDStructure__new_0 :: proc() -> i64 {
    GDStructure__clinit();
    this := jnew(jcid_GDStructure, jsize_GDStructure);
    GDStructure__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDStructure__s_getInstance_0 :: proc() -> i64 {
    GDStructure__clinit();
        { return GDStructure__sget_instance(); }
    return 0;
}
GDStructure__m_getJSONType_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDStructure__m_toJSONAsString_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}

