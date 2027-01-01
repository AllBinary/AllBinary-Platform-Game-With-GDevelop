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
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDNodeUtil extends Object
// jfield GDNodeUtil NULL_GDNODE gdNodesList
// jref GDNodeUtil NULL_GDNODE gdNodesList
GDNodeUtil__sinit: i64 = 0;
GDNodeUtil__sv_instance: i64 = 0;
GDNodeUtil__sget_instance :: proc() -> i64 { if GDNodeUtil__sinit != 1 { GDNodeUtil__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDNodeUtil__sv_instance); }
GDNodeUtil__sset_instance :: proc(v: i64) -> i64 { if GDNodeUtil__sinit != 1 { GDNodeUtil__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDNodeUtil__sv_instance, v); return v; }
GDNodeUtil__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDNodeUtil__sv_instance, GDNodeUtil__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDNodeUtil__clinit :: proc() -> i64 {
    if GDNodeUtil__sinit != 0 { return jr_classInitAgain(GDNodeUtil__sinit, "org.allbinary.game.layout.GDNodeUtil"); }
    GDNodeUtil__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDNodeUtil__sinit = 2; return 0; }
    GDNodeUtil__sbody();
    if jexc != 0 { GDNodeUtil__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDNodeUtil__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDNodeUtil__uset_NULL_GDNODE(this, GDNode__new_1(Integer__sget_MIN_VALUE()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDNodeUtil__uset_gdNodesList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDNodeUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDNodeUtil__initFields(this);
}
GDNodeUtil__new_0 :: proc() -> i64 {
    if GDNodeUtil__sinit != 1 { GDNodeUtil__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDNodeUtil, jsize_GDNodeUtil);
    GDNodeUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDNodeUtil__s_getInstance_0 :: proc() -> i64 {
    if GDNodeUtil__sinit != 1 { GDNodeUtil__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDNodeUtil__sget_instance(), jfm); }
    return 0;
}
GDNodeUtil__m_getOrCreateInstance_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        for jr_tv(jt(jb(l_index > ji((jx(jm_size_0(GDNodeUtil__uget_gdNodesList(this))) or_break jbody) - 1))), jfm) {
            jm_add_1(GDNodeUtil__uget_gdNodesList(this), (jx(GDNodes__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDNodeUtil__uget_gdNodesList(this), l_index), jfm); }
    }
    return 0;
}

