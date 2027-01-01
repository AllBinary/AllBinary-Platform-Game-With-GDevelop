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
// jpackage org.allbinary.game.layout

// jclass OffsetBehavior extends BaseOffsetBehavior
OffsetBehavior__sinit: i64 = 0;
OffsetBehavior__sv_instance: i64 = 0;
OffsetBehavior__sget_instance :: proc() -> i64 { if OffsetBehavior__sinit != 1 { OffsetBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(OffsetBehavior__sv_instance); }
OffsetBehavior__sset_instance :: proc(v: i64) -> i64 { if OffsetBehavior__sinit != 1 { OffsetBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&OffsetBehavior__sv_instance, v); return v; }
OffsetBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&OffsetBehavior__sv_instance, OffsetBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
OffsetBehavior__clinit :: proc() -> i64 {
    if OffsetBehavior__sinit != 0 { return jr_classInitAgain(OffsetBehavior__sinit, "org.allbinary.game.layout.OffsetBehavior"); }
    OffsetBehavior__sinit = 1;
    BaseOffsetBehavior__clinit();
    if jexc != 0 { OffsetBehavior__sinit = 2; return 0; }
    OffsetBehavior__sbody();
    if jexc != 0 { OffsetBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
OffsetBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
OffsetBehavior__init_0 :: proc(this: i64) -> i64 {
    BaseOffsetBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return OffsetBehavior__initFields(this);
}
OffsetBehavior__new_0 :: proc() -> i64 {
    if OffsetBehavior__sinit != 1 { OffsetBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_OffsetBehavior, jsize_OffsetBehavior);
    OffsetBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
OffsetBehavior__s_getInstance_0 :: proc() -> i64 {
    if OffsetBehavior__sinit != 1 { OffsetBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(OffsetBehavior__sget_instance(), jfm); }
    return 0;
}
OffsetBehavior__m_PointX_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
OffsetBehavior__m_PointY_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}

