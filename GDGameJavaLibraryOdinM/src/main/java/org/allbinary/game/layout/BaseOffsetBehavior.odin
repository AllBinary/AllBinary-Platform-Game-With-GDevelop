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

// jclass BaseOffsetBehavior extends Object
BaseOffsetBehavior__sinit: i64 = 0;
BaseOffsetBehavior__sv_instance: i64 = 0;
BaseOffsetBehavior__sget_instance :: proc() -> i64 { if BaseOffsetBehavior__sinit != 1 { BaseOffsetBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(BaseOffsetBehavior__sv_instance); }
BaseOffsetBehavior__sset_instance :: proc(v: i64) -> i64 { if BaseOffsetBehavior__sinit != 1 { BaseOffsetBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&BaseOffsetBehavior__sv_instance, v); return v; }
BaseOffsetBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&BaseOffsetBehavior__sv_instance, BaseOffsetBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
BaseOffsetBehavior__clinit :: proc() -> i64 {
    if BaseOffsetBehavior__sinit != 0 { return jr_classInitAgain(BaseOffsetBehavior__sinit, "org.allbinary.game.layout.BaseOffsetBehavior"); }
    BaseOffsetBehavior__sinit = 1;
    Object__clinit();
    if jexc != 0 { BaseOffsetBehavior__sinit = 2; return 0; }
    BaseOffsetBehavior__sbody();
    if jexc != 0 { BaseOffsetBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
BaseOffsetBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
BaseOffsetBehavior__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return BaseOffsetBehavior__initFields(this);
}
BaseOffsetBehavior__new_0 :: proc() -> i64 {
    if BaseOffsetBehavior__sinit != 1 { BaseOffsetBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_BaseOffsetBehavior, jsize_BaseOffsetBehavior);
    BaseOffsetBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
BaseOffsetBehavior__s_getInstance_0 :: proc() -> i64 {
    if BaseOffsetBehavior__sinit != 1 { BaseOffsetBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(BaseOffsetBehavior__sget_instance(), jfm); }
    return 0;
}
BaseOffsetBehavior__m_PointX_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return 0; }
    return 0;
}
BaseOffsetBehavior__m_PointY_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return 0; }
    return 0;
}

