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
GDNodeUtil__sinit: i64 = 0;
GDNodeUtil__sv_instance: i64 = 0;
GDNodeUtil__sget_instance :: proc() -> i64 { GDNodeUtil__clinit(); return GDNodeUtil__sv_instance; }
GDNodeUtil__sset_instance :: proc(v: i64) -> i64 { GDNodeUtil__clinit(); GDNodeUtil__sv_instance = v; return v; }
GDNodeUtil__clinit :: proc() -> i64 {
    if GDNodeUtil__sinit != 0 { return 0; }
    GDNodeUtil__sinit = 1;
    Object__clinit();
    GDNodeUtil__sv_instance = GDNodeUtil__new_0();
    return 0;
}
GDNodeUtil__initFields :: proc(this: i64) -> i64 {
    GDNodeUtil__uset_NULL_GDNODE(this, GDNode__new_1(Integer__sget_MIN_VALUE()));
    if jexc != 0 { return 0; }
    GDNodeUtil__uset_gdNodesList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDNodeUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDNodeUtil__initFields(this);
}
GDNodeUtil__new_0 :: proc() -> i64 {
    GDNodeUtil__clinit();
    this := jnew(jcid_GDNodeUtil, jsize_GDNodeUtil);
    GDNodeUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDNodeUtil__s_getInstance_0 :: proc() -> i64 {
    GDNodeUtil__clinit();
        { return GDNodeUtil__sget_instance(); }
    return 0;
}
GDNodeUtil__m_getOrCreateInstance_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
        for jt(jb(l_index > ji(jm_size_0(GDNodeUtil__uget_gdNodesList(this)) - 1))) {
            jm_add_1(GDNodeUtil__uget_gdNodesList(this), GDNodes__new_0());
            if jexc != 0 { break; }
        }
        if jexc != 0 { return 0; }
        { return jm_get_1(GDNodeUtil__uget_gdNodesList(this), l_index); }
    return 0;
}

