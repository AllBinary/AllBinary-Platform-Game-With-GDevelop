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
GDStructure__sget_instance :: proc() -> i64 { if GDStructure__sinit != 1 { GDStructure__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDStructure__sv_instance); }
GDStructure__sset_instance :: proc(v: i64) -> i64 { if GDStructure__sinit != 1 { GDStructure__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDStructure__sv_instance, v); return v; }
GDStructure__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDStructure__sv_instance, GDStructure__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDStructure__clinit :: proc() -> i64 {
    if GDStructure__sinit != 0 { return jr_classInitAgain(GDStructure__sinit, "org.allbinary.game.configuration.persistance.GDStructure"); }
    GDStructure__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDStructure__sinit = 2; return 0; }
    GDStructure__sbody();
    if jexc != 0 { GDStructure__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDStructure__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDStructure__uset_Size(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDStructure__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDStructure__initFields(this);
}
GDStructure__new_0 :: proc() -> i64 {
    if GDStructure__sinit != 1 { GDStructure__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDStructure, jsize_GDStructure);
    GDStructure__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDStructure__s_getInstance_0 :: proc() -> i64 {
    if GDStructure__sinit != 1 { GDStructure__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDStructure__sget_instance(), jfm); }
    return 0;
}
GDStructure__m_getJSONType_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDStructure__m_toJSONAsString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

